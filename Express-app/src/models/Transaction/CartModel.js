const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')
const Product = require('../Product/ProductModel')
const Cart = sequelize.define('Cart', {
  cart_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  cart_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  user_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  product_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  qty: {
    type: DataTypes.INTEGER,
    allowNull: false,
  },
  cart_attributes: {
    type: DataTypes.JSONB,
    allowNull: true,
    defaultValue: null,
  },
}, {
  tableName: 'carts',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
})

Cart.belongsTo(Product, { foreignKey: 'product_id', as: 'Product' })
Cart.getCartData = async (userId) => {
  return await Cart.findAll({
    where: { user_id: userId },
    include: [{ model: Product, as: 'Product' }]
  })
}

Cart.convertCartData = (data) => {
  return data.map(item => ({
    cart_id: item.cart_uuid,
    product_id: item.Product?.product_uuid,
    title: item.Product?.product_title,
    price: item.Product?.product_price,
    quantity: parseInt(item.qty, 10),
    stock: parseInt(item.Product?.product_quantity, 10),
    attributes: item.cart_attributes || null
  }))
}

Cart.insertData = async (userId, productId, quantity, attributes = null) => {
  const existingItems = await Cart.findAll({
    where: { user_id: userId, product_id: productId }
  })

  const attrsStr = JSON.stringify(attributes)
  const existingCart = existingItems.find(item => {
    return JSON.stringify(item.cart_attributes) === attrsStr
  })

  if (existingCart) {
    const newQuantity = existingCart.qty + quantity
    return await existingCart.update({ qty: newQuantity })
  } else {
    return await Cart.create({
      user_id: userId,
      product_id: productId,
      qty: quantity,
      cart_attributes: attributes
    })
  }
}

Cart.deleteData = async (id) => {
  return await Cart.destroy({ where: { cart_id: id } })
}

Cart.getDetailUuidData = async (uuid) => {
  return await Cart.findOne({ where: { cart_uuid: uuid } })
}

Cart.getCartWithStock = async (uuid) => {
    return await Cart.findOne({
        where: { cart_uuid: uuid },
        include: [{
            model: Product,
            as: 'Product',
            attributes: [['product_quantity', 'stock']]
        }]
    }).then(cart => {
        if (!cart) return null;
        return {
            cart_id: cart.cart_id,
            stock: cart.Product.getDataValue('stock')
        };
    });
};

module.exports = Cart