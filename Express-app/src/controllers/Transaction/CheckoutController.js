const { v4: uuidv4 } = require('uuid');
const crypto = require('crypto');
const midtransClient = require('midtrans-client');
const sequelize = require('../../config/database');

const User = require('../../models/User/UserModel');
const Address = require('../../models/User/AddressModel');
const Cart = require('../../models/Transaction/CartModel');
const Order = require('../../models/Transaction/OrderModel');
const OrderDetail = require('../../models/Transaction/OrderDetailModel');
const PaymentVerification = require('../../models/Transaction/PaymentVerificationModel');
const Product = require('../../models/Product/ProductModel');
const { generateAndSendInvoice } = require('../Notification/MailController');

// Helper: map Midtrans status to order status
const mapMidtransStatus = (transactionStatus, fraudStatus) => {
    if (transactionStatus === 'capture') {
        return fraudStatus === 'accept' ? 'paid' : 'pending';
    }
    if (transactionStatus === 'settlement') return 'paid';
    if (['cancel', 'deny', 'expire'].includes(transactionStatus)) return 'cancelled';
    if (transactionStatus === 'pending') return 'pending';
    if (['refund', 'chargeback'].includes(transactionStatus)) return 'refunded';
    return 'unknown';
};

// --- CHECKOUT PROCESS (Protected — requires auth) ---
const processCheckout = async (req, res) => {
    try {
        const uuidFromToken = req.user_uuid || req.user?.id || req.user?.uuid;
        const userData = await User.getDetailUuidData(uuidFromToken);

        if (!userData) {
            return res.status(404).json({ message: 'User not found' });
        }

        const { province, city, district, addressDetail, totalAmount } = req.body;

        const errorMessages = {};
        if (!province) errorMessages.province = 'Province is required';
        if (!city) errorMessages.city = 'City is required';
        if (!district) errorMessages.district = 'District is required';
        if (!addressDetail) errorMessages.addressDetail = 'Address detail is required';
        if (!totalAmount) errorMessages.totalAmount = 'Total amount is required';

        if (Object.keys(errorMessages).length > 0) {
            return res.status(400).json({ messages: errorMessages });
        }

        const cartData = await Cart.getCartData(userData.user_id);
        if (!cartData || cartData.length === 0) {
            return res.status(404).json({ message: 'Cart is empty' });
        }

        let orderUuid = '';
        let orderId = 0;

        await sequelize.transaction(async (t) => {
            const addressInsert = await Address.create({
                address_uuid: uuidv4(),
                user_id: userData.user_id,
                province, city, district,
                address_detail: addressDetail
            }, { transaction: t });

            orderUuid = uuidv4();

            const orderInsert = await Order.create({
                order_uuid: orderUuid,
                user_id: userData.user_id,
                address_id: addressInsert.address_id,
                total_amount: parseInt(totalAmount),
                order_status: 'pending'
            }, { transaction: t });

            orderId = orderInsert.order_id;

            const productIds = cartData.map(item => item.product_id);
            const cartIds = cartData.map(item => item.cart_id);

            const lockedProducts = await Product.findAll({
                where: { product_id: productIds },
                lock: t.LOCK.UPDATE,
                transaction: t
            });

            const productMap = {};
            lockedProducts.forEach(p => { productMap[p.product_id] = p; });

            const lowStock = cartData.find(item => {
                const locked = productMap[item.product_id];
                return !locked || parseInt(locked.product_quantity) < parseInt(item.qty);
            });

            if (lowStock) {
                const locked = productMap[lowStock.product_id];
                throw new Error(
                    `Stock for product '${locked?.product_title || 'unknown'}' is not enough (available: ${locked?.product_quantity || 0})`
                );
            }

            const insertDetailData = cartData.map(item => {
                const locked = productMap[item.product_id];
                return {
                    order_detail_uuid: uuidv4(),
                    order_id: orderId,
                    product_id: item.product_id,
                    qty: item.qty,
                    unit_price: locked.product_price,
                    order_detail_attributes: item.cart_attributes || null
                };
            });

            await OrderDetail.bulkCreate(insertDetailData, { transaction: t });

            // Update stok produk secara aman (1 query, pakai replacements)
            const stockCases = cartData.map((item, idx) =>
                `WHEN product_id = :id${idx} THEN product_quantity - :qty${idx}`
            ).join(' ');
            const replacements = {};
            cartData.forEach((item, idx) => {
                replacements[`id${idx}`] = item.product_id;
                replacements[`qty${idx}`] = item.qty;
            });
            replacements.productIds = cartData.map(item => item.product_id);

            await sequelize.query(
                `UPDATE products SET product_quantity = CASE ${stockCases} END WHERE product_id IN (:productIds)`,
                { replacements, transaction: t }
            );

            await Cart.destroy({ where: { cart_id: cartIds }, transaction: t });

            await PaymentVerification.create({
                verification_uuid: uuidv4(),
                order_id: orderId,
                payment_proof: '',
                payment_status: 'pending'
            }, { transaction: t });
        });

        // MIDTRANS SNAP
        const snap = new midtransClient.Snap({
            isProduction: process.env.MIDTRANS_IS_PRODUCTION === 'true',
            serverKey: process.env.MIDTRANS_SERVER_KEY,
            clientKey: process.env.MIDTRANS_CLIENT_KEY
        });

        const parameter = {
            transaction_details: {
                order_id: orderUuid,
                gross_amount: parseInt(totalAmount)
            },
            customer_details: {
                first_name: userData.user_name || 'Customer',
                email: userData.user_email,
                phone: userData.user_phonenumber
            },
            item_details: cartData.map(item => {
                const price = Math.round(item.Product?.product_price || 0);
                const qty = parseInt(item.qty) || 1;
                return {
                    id: String(item.product_id),
                    price,
                    quantity: qty,
                    name: (item.Product?.product_title || 'Product').substring(0, 50),
                    category: item.Product?.category?.product_category_name || ''
                };
            })
        };

        console.log('Midtrans parameter:', JSON.stringify(parameter, null, 2));

        let snapToken;
        try {
            const snapResponse = await snap.createTransaction(parameter);
            snapToken = snapResponse.token;
            console.log(`Midtrans Snap token generated for order ${orderUuid}`);
        } catch (midtransError) {
            console.error('Midtrans API Error:', midtransError.message);
            return res.status(201).json({
                message: 'Order created but payment gateway unavailable. Please try again later.',
                orderId: orderUuid,
                snapToken: null
            });
        }

        // Email TIDAK dikirim di sini — dikirim di webhook saat status jadi 'paid'

        return res.status(201).json({
            message: 'Checkout successfully completed',
            snapToken,
            orderId: orderUuid
        });

    } catch (error) {
        console.error('Checkout Error:', error.message);
        return res.status(500).json({ message: error.message });
    }
};

// --- MIDTRANS WEBHOOK (PUBLIC — tanpa auth) ---
const paymentNotification = async (req, res) => {
    try {
        console.log('Webhook masuk:', req.body);
        const { order_id, transaction_status, fraud_status, signature_key, status_code, gross_amount } = req.body;

        if (!order_id || !signature_key) {
            console.warn('Payload tidak valid:', req.body);
            return res.status(400).json({ message: 'Invalid notification payload' });
        }

        // 1. SIGNATURE VERIFICATION
        const serverKey = process.env.MIDTRANS_SERVER_KEY;
        const signatureString = `${order_id}${status_code}${gross_amount}${serverKey}`;
        const expectedSignature = crypto.createHash('sha512').update(signatureString).digest('hex');

        if (signature_key !== expectedSignature) {
            console.error('Webhook: Invalid signature from', req.ip);
            return res.status(403).json({ message: 'Invalid signature' });
        }

        // 2. CARI ORDER
        const order = await Order.findOne({
            where: { order_uuid: order_id },
            include: [
                { model: PaymentVerification, as: 'Payment', required: false },
                { model: User, as: 'User', required: false }
            ]
        });

        if (!order) {
            console.warn(`Webhook: Order ${order_id} not found`);
            return res.status(404).json({ message: 'Order not found' });
        }

        // 3. MAP STATUS
        const newStatus = mapMidtransStatus(transaction_status, fraud_status);
        console.log('Status Midtrans:', transaction_status, '| Fraud:', fraud_status, '| Status baru:', newStatus);

        // 4. UPDATE ORDER (idempotent)
        if (order.order_status !== newStatus) {
            const updateResult = await Order.updateStatusByUuid(order_id, newStatus);
            console.log(`Webhook: Order ${order_id} status changed to ${newStatus}, updateResult:`, updateResult);

            // 5. KIRIM INVOICE hanya saat status jadi 'paid'
            if (newStatus === 'paid' && order.User) {
                await generateAndSendInvoice({
                    order_uuid: order.order_uuid,
                    total_amount: order.total_amount
                }, order.User);
            }
        } else {
            console.log(`Webhook: Order ${order_id} status sudah ${newStatus}, tidak diupdate.`);
        }

        // 6. UPDATE PAYMENT VERIFICATION
        if (order.Payment) {
            const paymentStatus = newStatus === 'paid' ? 'paid' : newStatus === 'cancelled' ? 'failed' : 'pending';
            const paymentUpdate = await PaymentVerification.update(
                { payment_status: paymentStatus },
                { where: { order_id: order.order_id } }
            );
            console.log('PaymentVerification update:', paymentUpdate);
        }

        // 7. RESPON 200
        return res.status(200).json({ message: 'OK' });

    } catch (error) {
        console.error('Webhook Error:', error.message, error);
        return res.status(500).json({ message: 'Webhook processing failed' });
    }
};

module.exports = { processCheckout, paymentNotification };