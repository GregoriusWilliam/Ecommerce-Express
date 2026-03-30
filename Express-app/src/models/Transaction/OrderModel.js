const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')
const User = require('../User/UserModel');
const Address = require('../User/AddressModel');
const PaymentVerification = require('./PaymentVerificationModel');
const OrderDetail = require('./OrderDetailModel');
const Product = require('../Product/ProductModel');

const Order = sequelize.define('Order', {
  order_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  order_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  user_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  address_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  total_amount: {
    type: DataTypes.BIGINT,
    allowNull: false,
  },
  order_status: {
    type: DataTypes.STRING(100),
    allowNull: false,
  },
}, {
  tableName: 'orders',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})

Order.belongsTo(User, { foreignKey: 'user_id', as: 'User' });
Order.belongsTo(Address, { foreignKey: 'address_id', as: 'Address' });
Order.hasOne(PaymentVerification, { foreignKey: 'order_id', as: 'Payment' });
Order.hasMany(OrderDetail, { foreignKey: 'order_id', as: 'OrderDetails' });

Order.getHistoryData = async (userId) => {
  return await Order.findAll({
    where: { user_id: userId },
    order: [['created_at', 'DESC']],
    include: [{
      model: OrderDetail,
      as: 'OrderDetails',
      include: [{
        model: Product,
        as: 'Product',
        attributes: ['product_title'] 
      }]
    }]
  })
}

Order.convertHistoryData = (data) => {
  return data.map(item => ({
    id: item.order_uuid,
    total_amount: parseInt(item.total_amount, 10),
    order_status: item.order_status,
    items: item.OrderDetails?.map(detail => 
      `${detail.Product?.product_title} (x${detail.qty})`
    ) || []
  }))
}

Order.updateStatusByUuid = async (uuid, status) => {
  return await Order.update(
    { order_status: status },
    { where: { order_uuid: uuid } }
  )
}

Order.getAllOrderData = async () => {
    return await Order.findAll({
        include: [
            { model: sequelize.models.User, as: 'User' },
            { model: sequelize.models.Address, as: 'Address' },
            { model: sequelize.models.PaymentVerification, as: 'Payment' }
        ],
        order: [['created_at', 'DESC']]
    });
};

Order.getDetailWithProof = async (uuid) => {
    const result = await Order.findOne({
        where: { order_uuid: uuid },
        include: [{ 
            model: sequelize.models.PaymentVerification, 
            as: 'Payment',
            attributes: ['payment_proof'] 
        }]
    });
    
    if (!result) return null;
    
    return {
        ...result.toJSON(),
        payment_proof: result.Payment?.payment_proof
    };
};

Order.convertOrderData = async (data) => {
    if (!data || data.length === 0) return [];

    const orderIds = data.map(item => item.order_id);

    const productItems = await OrderDetail.findAll({
        where: { order_id: orderIds },
        include: [{
            model: Product,
            as: 'Product', 
            attributes: ['product_title']
        }],
        attributes: ['order_id', 'qty']
    });

    const productItemMap = {};
    productItems.forEach(detail => {
        if (!productItemMap[detail.order_id]) {
            productItemMap[detail.order_id] = [];
        }
        const title = detail.Product ? detail.Product.product_title : 'Unknown Product';
        productItemMap[detail.order_id].push(`${title} (x${detail.qty})`);
    });

    return data.map(item => {
        const user = item.User || {};
        const address = item.Address || {};
        const payment = item.Payment || {}; 

        const fullAddress = `${address.address_detail || ''}, ${address.district || ''}, ${address.city || ''}, ${address.province || ''}`;

        const formattedDate = item.created_at 
            ? new Date(item.created_at).toISOString().replace('T', ' ').substring(0, 19) 
            : '';

        return {
            id: item.order_uuid,
            customer_name: user.user_name || 'Unknown User',
            customer_info: `${user.user_email || ''} | ${user.user_phonenumber || ''}`,
            address: fullAddress,
            total_amount: parseInt(item.total_amount, 10),
            order_status: item.order_status,
            created_at: formattedDate,
            items: productItemMap[item.order_id] || [],
            payment_proof: payment.payment_proof || null
        };
    });
};

module.exports = Order