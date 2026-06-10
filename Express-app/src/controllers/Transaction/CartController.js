const Cart = require('../../models/Transaction/CartModel');
const Product = require('../../models/Product/ProductModel');
const User = require('../../models/User/UserModel');


const getCart = async (req, res) => {
    try {
        const userData = await User.getDetailUuidData(req.user_uuid);
        
        if (!userData) {
            return res.status(401).json({ message: 'User not found' });
        }

        const rawData = await Cart.getCartData(userData.user_id);
        const data = Cart.convertCartData(rawData);

        return res.status(200).json({ data });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const insertCart = async (req, res) => {
    try {
        const { product_uuid, qty, attributes } = req.body;

        if (!product_uuid || !qty) {
            return res.status(400).json({ 
                messages: { product_uuid: 'Product UUID and Qty are required' } 
            });
        }

        const productData = await Product.getDetailUuidData(product_uuid);
        if (!productData) {
            return res.status(404).json({ message: 'Product not found' });
        }

        if (parseInt(qty) > parseInt(productData.product_quantity)) {
            return res.status(400).json({ 
                messages: { qty: 'Quantity exceeds available stock' } 
            });
        }

        const userData = await User.getDetailUuidData(req.user_uuid);
        if (!userData) {
            return res.status(401).json({ message: 'User tidak ditemukan' });
        }

        let parsedAttributes = null;
        if (attributes) {
            try {
                parsedAttributes = typeof attributes === 'string' ? JSON.parse(attributes) : attributes;
            } catch {
                parsedAttributes = null;
            }
        }

        await Cart.insertData(
            userData.user_id,
            productData.product_id,
            parseInt(qty),
            parsedAttributes
        );

        return res.status(201).json({
            message: 'Product added to cart successfully'
        });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const updateQty = async (req, res) => {
    try {
        const { uuid } = req.params; 
        const { qty } = req.body;

        if (qty === undefined) {
            return res.status(400).json({ message: 'Quantity is required' });
        }

        const cart = await Cart.getCartWithStock(uuid);

        if (!cart) {
            return res.status(404).json({ message: 'Cart Data Not Found' });
        }

        let quantity = parseInt(qty);

        if (quantity > cart.stock) {
            return res.status(400).json({ message: `${cart.stock} stock left` });
        }

        if (quantity < 1) {
            quantity = 1;
        }

        await Cart.update(
            { qty: quantity },
            { where: { cart_id: cart.cart_id } }
        );

        return res.status(200).json({
            message: 'Quantity berhasil diubah'
        });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

const deleteCart = async (req, res) => {
    try {
        const { uuid } = req.params;

        const cartData = await Cart.getDetailUuidData(uuid);
        
        if (!cartData) {
            return res.status(404).json({ message: 'Product not found in cart' });
        }

        await Cart.deleteData(cartData.cart_id);

        return res.status(200).json({
            message: 'Cart deleted successfully'
        });
    } catch (error) {
        return res.status(500).json({ message: error.message });
    }
};

module.exports = {
    getCart,
    insertCart,
    updateQty,
    deleteCart
};