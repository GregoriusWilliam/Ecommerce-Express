const path = require('path');
const fs = require('fs');
const { v4: uuidv4 } = require('uuid');
const sequelize = require('../../config/database'); 

const User = require('../../models/User/UserModel');
const Address = require('../../models/User/AddressModel');
const Cart = require('../../models/Transaction/CartModel');
const Order = require('../../models/Transaction/OrderModel');
const OrderDetail = require('../../models/Transaction/OrderDetailModel');
const PaymentVerification = require('../../models/Transaction/PaymentVerificationModel');
const Product = require('../../models/Product/ProductModel');

const uploadDir = path.join(__dirname, '../../../uploads/payment/');

const processCheckout = async (req, res) => {
    let newFileName = '';
    
    try {
        // --- 1. VALIDASI USER ---
        const uuidFromToken = req.user_uuid || req.user?.id || req.user?.uuid;
        const userData = await User.getDetailUuidData(uuidFromToken);
        
        if (!userData) {
            return res.status(404).json({ message: 'User not found' });
        }

        const { province, city, district, addressDetail, totalAmount } = req.body;
        
        // --- 2. SET UP VALIDATION FORMAT SEPERTI PHP ---
        let validationFlag = false;
        let errorMessages = {};

        if (!province) { validationFlag = true; errorMessages.province = 'Province is required'; }
        if (!city) { validationFlag = true; errorMessages.city = 'City is required'; }
        if (!district) { validationFlag = true; errorMessages.district = 'District is required'; }
        if (!addressDetail) { validationFlag = true; errorMessages.addressDetail = 'Address detail is required'; }
        if (!totalAmount) { validationFlag = true; errorMessages.totalAmount = 'Total amount is required'; }

        // --- 3. PROSES UPLOAD FILE ---
        if (!fs.existsSync(uploadDir)) {
            fs.mkdirSync(uploadDir, { recursive: true });
        }

        const paymentFile = req.files && req.files.length > 0 ? req.files[0] : null;

        if (paymentFile) {
            // Mimic move() di PHP dengan menulis buffer ke disk
            const ext = path.extname(paymentFile.originalname) || '.jpg';
            newFileName = `${uuidv4()}${ext}`;
            const filePath = path.join(uploadDir, newFileName);
            fs.writeFileSync(filePath, paymentFile.buffer); 
        } else {
            validationFlag = true;
            if (!errorMessages.paymentProof) {
                errorMessages.paymentProof = 'Payment proof image is required';
            }
        }

        // --- 4. RETURN ERROR JIKA VALIDASI GAGAL ---
        if (validationFlag) {
            if (newFileName) {
                const filePath = path.join(uploadDir, newFileName);
                if (fs.existsSync(filePath)) fs.unlinkSync(filePath);
            }
            // Kirim pesan error yang formatnya dikenali Vue frontend kamu
            return res.status(400).json({ messages: errorMessages });
        }

        // --- 5. CEK DATA KERANJANG ---
        const cartData = await Cart.getCartData(userData.user_id);
        if (!cartData || cartData.length === 0) {
            if (newFileName) {
                const filePath = path.join(uploadDir, newFileName);
                if (fs.existsSync(filePath)) fs.unlinkSync(filePath);
            }
            return res.status(404).json({ message: 'Cart is empty' });
        }

        // --- 6. DATABASE TRANSACTION (Sama seperti $db->transBegin()) ---
        // Catatan: Jika ada 'throw new Error' di blok ini, Sequelize otomatis Rollback.
        await sequelize.transaction(async (t) => {

            // Insert Address
            const addressInsert = await Address.create({
                address_uuid: uuidv4(),
                user_id: userData.user_id,
                province: province,
                city: city,
                district: district,
                address_detail: addressDetail
            }, { transaction: t });
            
            const addressId = addressInsert.address_id; // Sama seperti getInsertID()

            // Insert Order
            const orderInsert = await Order.create({
                order_uuid: uuidv4(),
                user_id: userData.user_id,
                address_id: addressId,
                total_amount: parseInt(totalAmount),
                order_status: 'pending'
            }, { transaction: t });
            
            const orderId = orderInsert.order_id; // Sama seperti getInsertID()

            const insertDetailData = [];
            
            // Loop data keranjang
            for (const item of cartData) {
                // cartData sudah di-join dengan product (dari fungsi getCartData)
                const cartRecord = item;
                const productRecord = item.Product; 

                if (!cartRecord) {
                    throw new Error('Cart data not found');
                }

                if (parseInt(productRecord.product_quantity) < parseInt(cartRecord.qty)) {
                    throw new Error(`Stock product '${productRecord.product_title}' is not enough`);
                }

                insertDetailData.push({
                    order_detail_uuid: uuidv4(),
                    order_id: orderId,
                    product_id: cartRecord.product_id,
                    qty: cartRecord.qty,
                    unit_price: productRecord.product_price
                });

                // Reduce Stock
                await Product.decrement('product_quantity', {
                    by: cartRecord.qty,
                    where: { product_id: cartRecord.product_id },
                    transaction: t
                });

                // Clear cart item
                await Cart.destroy({
                    where: { cart_id: cartRecord.cart_id },
                    transaction: t
                });
            }

            // Insert Batch Detail
            await OrderDetail.bulkCreate(insertDetailData, { transaction: t });

            // Insert Payment
            await PaymentVerification.create({
                verification_uuid: uuidv4(),
                order_id: orderId,
                payment_proof: newFileName,
                payment_status: 'pending'
            }, { transaction: t });

        }); // $db->transCommit() otomatis terjadi di sini jika tidak ada error

        return res.status(201).json({
            message: 'Checkout successfully completed'
        });

    } catch (error) {
        // $db->transRollback() otomatis terjadi oleh Sequelize. 
        // Kita cukup hapus file gambarnya.
        if (newFileName) {
            const filePath = path.join(uploadDir, newFileName);
            if (fs.existsSync(filePath)) {
                fs.unlinkSync(filePath);
            }
        }
        
        console.error("Checkout Error:", error);
        return res.status(500).json({ message: error.message });
    }
};

module.exports = { processCheckout };