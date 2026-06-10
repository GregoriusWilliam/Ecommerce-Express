const path = require('path');
const fs = require('fs');
const midtransClient = require('midtrans-client');
const Order = require('../../models/Transaction/OrderModel');
const User = require('../../models/User/UserModel');
const PaymentVerification = require('../../models/Transaction/PaymentVerificationModel');
const { generateAndSendInvoice } = require('../Notification/MailController');

const index = async (req, res) => {
    try {
        const userData = await User.getDetailUuidData(req.user_uuid);
        if (!userData) return res.status(404).json({ message: 'User not found' });

        const rawData = await Order.getHistoryData(userData.user_id);
        const data = await Order.convertHistoryData(rawData);

        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const adminIndex = async (req, res) => {
    try {
        const rawData = await Order.getAllOrderData();
        const data = await Order.convertOrderData(rawData);

        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const updateStatus = async (req, res) => {
    try {
        const { id, status } = req.body;

        if (!id || !status) {
            return res.status(400).json({ message: 'ID and Status are required' });
        }

        const updated = await Order.updateStatusByUuid(id, status);

        if (updated[0] > 0) {
            return res.status(200).json({ message: 'Order status updated successfully' });
        }

        return res.status(400).json({ message: 'Failed to update status or order not found' });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const loadImage = async (req, res) => {
    try {
        const { uuid } = req.params;

        const orderData = await Order.getDetailWithProof(uuid);

        if (!orderData) {
            return res.status(404).json({ message: 'Order not found' });
        }

        if (!orderData.payment_proof) {
            return res.status(404).json({ message: 'Payment proof not found' });
        }

        const filePath = path.join(__dirname, '../../../uploads/payment/', orderData.payment_proof);

        if (!fs.existsSync(filePath)) {
            return res.status(404).json({ message: 'Physical file not found' });
        }

        const ext = path.extname(filePath).toLowerCase();
        const mimeTypes = {
            '.jpg': 'image/jpeg',
            '.jpeg': 'image/jpeg',
            '.png': 'image/png',
            '.gif': 'image/gif'
        };

        const contentType = mimeTypes[ext] || 'application/octet-stream';

        res.setHeader('Content-Type', contentType);
        res.setHeader('Content-Disposition', `inline; filename="${orderData.payment_proof}"`);
        return res.sendFile(filePath);

    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const deleteOrder = async (req, res) => {
    try {
        const { uuid } = req.params;
        const deleted = await Order.deleteByUuid(uuid);
        if (!deleted) return res.status(404).json({ message: 'Order not found' });
        return res.status(200).json({ message: 'Order deleted successfully' });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const getProductRankings = async (req, res) => {
    try {
        const limit = parseInt(req.query.limit) || 10;
        const data = await Order.getProductRankings(limit);
        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const getMonthlyRevenueTrends = async (req, res) => {
    try {
        const months = parseInt(req.query.months) || 12;
        const data = await Order.getMonthlyRevenueTrends(months);
        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const getMonthlyAccumulation = async (req, res) => {
    try {
        const months = parseInt(req.query.months) || 12;
        const data = await Order.getMonthlyAccumulation(months);
        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const checkPaymentStatus = async (req, res) => {
    try {
        const { order_uuid } = req.params;
        if (!order_uuid) {
            return res.status(400).json({ message: 'order_uuid required' });
        }

        // Include User untuk keperluan kirim email
        const order = await Order.findOne({
            where: { order_uuid },
            include: [
                { model: PaymentVerification, as: 'Payment', required: false },
                { model: User, as: 'User', required: false }
            ]
        });

        if (!order) {
            return res.status(404).json({ message: 'Order not found' });
        }

        const core = new midtransClient.CoreApi({
            isProduction: process.env.MIDTRANS_IS_PRODUCTION === 'true',
            serverKey: process.env.MIDTRANS_SERVER_KEY
        });

        let transactionStatus;
        try {
            transactionStatus = await core.transaction.status(order_uuid);
        } catch (midtransError) {
            return res.status(200).json({
                order_status: order.order_status,
                midtrans_status: 'not_found'
            });
        }

        const midtransStatus = transactionStatus.transaction_status;
        const fraudStatus = transactionStatus.fraud_status;
        const mappedStatus = mapMidtransStatus(midtransStatus, fraudStatus);

        // Update order jika status berubah
        if (order.order_status !== mappedStatus) {
            await Order.updateStatusByUuid(order_uuid, mappedStatus);

            if (order.Payment) {
                await PaymentVerification.update(
                    { payment_status: mappedStatus === 'paid' ? 'paid' : mappedStatus === 'cancelled' ? 'failed' : 'pending' },
                    { where: { order_id: order.order_id } }
                );
            }

            // Kirim invoice hanya saat status jadi 'paid'
            if (mappedStatus === 'paid' && order.User) {
                await generateAndSendInvoice({
                    order_uuid: order.order_uuid,
                    total_amount: order.total_amount
                }, order.User);
            }

            console.log(`Payment check: Order ${order_uuid} → ${mappedStatus}`);
        }

        return res.status(200).json({
            order_status: mappedStatus,
            midtrans_status: midtransStatus
        });

    } catch (error) {
        console.error('Check payment status error:', error.message);
        return res.status(500).json({ message: error.message });
    }
};

// Helper: Map Midtrans status ke status order
const mapMidtransStatus = (transactionStatus, fraudStatus) => {
    if (transactionStatus === 'capture') return fraudStatus === 'accept' ? 'paid' : 'pending';
    if (transactionStatus === 'settlement') return 'paid';
    if (['cancel', 'deny', 'expire'].includes(transactionStatus)) return 'cancelled';
    if (transactionStatus === 'pending') return 'pending';
    if (['refund', 'chargeback'].includes(transactionStatus)) return 'refunded';
    return 'unknown';
};

module.exports = {
    index,
    adminIndex,
    updateStatus,
    loadImage,
    deleteOrder,
    getProductRankings,
    getMonthlyRevenueTrends,
    getMonthlyAccumulation,
    checkPaymentStatus
};