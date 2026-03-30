const path = require('path');
const fs = require('fs');
const Order = require('../../models/Transaction/OrderModel');
const User = require('../../models/User/UserModel');


 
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

module.exports = {
    index,
    adminIndex,
    updateStatus,
    loadImage
};