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
        attributes: ['product_title', 'product_uuid']
      }]
    }]
  })
}

const formatAttrs = (attrs) => {
  if (!attrs || typeof attrs !== 'object' || Object.keys(attrs).length === 0) return ''
  return ' [' + Object.entries(attrs).map(([k, v]) => {
    const val = Array.isArray(v) ? v.join(', ') : v
    return `${k}: ${val}`
  }).join(' | ') + ']'
}

Order.convertHistoryData = (data) => {
  return data.map(item => ({
    id: item.order_uuid,
    total_amount: parseInt(item.total_amount, 10),
    order_status: item.order_status,
    product_uuid: item.OrderDetails?.[0]?.Product?.product_uuid || null,
    items: item.OrderDetails?.map(detail =>
      `${detail.Product?.product_title} (x${detail.qty})${formatAttrs(detail.order_detail_attributes)}`
    ) || []
  }))
}

Order.updateStatusByUuid = async (uuid, status) => {
  return await Order.update(
    { order_status: status },
    { where: { order_uuid: uuid } }
  )
}

Order.deleteByUuid = async (uuid) => {
  return await Order.destroy({ where: { order_uuid: uuid } })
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
        attributes: ['order_id', 'qty', 'order_detail_attributes']
    });

    const productItemMap = {};
    productItems.forEach(detail => {
        if (!productItemMap[detail.order_id]) {
            productItemMap[detail.order_id] = [];
        }
        const title = detail.Product ? detail.Product.product_title : 'Unknown Product';
        const attrsStr = formatAttrs(detail.order_detail_attributes);
        productItemMap[detail.order_id].push(`${title} (x${detail.qty})${attrsStr}`);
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

// WINDOW FUNCTION: Product rankings using RANK()
Order.getProductRankings = async (limit = 10) => {
    const sequelize = require('../../config/database');
    const query = `
        WITH product_sales AS (
            SELECT 
                p.product_id,
                p.product_uuid,
                p.product_title,
                c.product_category_name,
                COALESCE(SUM(od.qty), 0) AS total_sold,
                COALESCE(SUM(od.qty * od.unit_price), 0) AS total_revenue
            FROM products p
            LEFT JOIN categories c ON p.product_category_id = c.product_category_id
            LEFT JOIN order_details od ON p.product_id = od.product_id
            LEFT JOIN orders o ON od.order_id = o.order_id 
                AND o.order_status = 'SUCCESS' 
                AND o.deleted_at IS NULL
            WHERE p.deleted_at IS NULL
            GROUP BY p.product_id, p.product_uuid, p.product_title, c.product_category_name
        )
        SELECT *,
            RANK() OVER (ORDER BY total_sold DESC) AS rank
        FROM product_sales
        ORDER BY rank
        LIMIT :limit
    `;
    return await sequelize.query(query, {
        type: sequelize.QueryTypes.SELECT,
        replacements: { limit }
    });
};

// WINDOW FUNCTION: Monthly revenue trends using LAG()
Order.getMonthlyRevenueTrends = async (months = 12) => {
    const sequelize = require('../../config/database');
    const query = `
        WITH monthly_revenue AS (
            SELECT 
                DATE_TRUNC('month', created_at) AS bulan,
                SUM(total_amount) AS total_revenue,
                COUNT(*) AS total_orders
            FROM orders
            WHERE order_status = 'SUCCESS' 
                AND deleted_at IS NULL
                AND created_at >= NOW() - INTERVAL '1 month' * :months
            GROUP BY bulan
        )
        SELECT 
            TO_CHAR(bulan, 'YYYY-MM') AS month,
            TO_CHAR(bulan, 'Month') AS month_name,
            EXTRACT(YEAR FROM bulan) AS year,
            EXTRACT(MONTH FROM bulan) AS month_num,
            total_revenue,
            total_orders,
            LAG(total_revenue) OVER (ORDER BY bulan) AS prev_month_revenue,
            LAG(total_orders) OVER (ORDER BY bulan) AS prev_month_orders,
            total_revenue - COALESCE(LAG(total_revenue) OVER (ORDER BY bulan), 0) AS revenue_difference,
            CASE 
                WHEN LAG(total_revenue) OVER (ORDER BY bulan) IS NULL THEN NULL
                WHEN LAG(total_revenue) OVER (ORDER BY bulan) = 0 THEN NULL
                ELSE ROUND((total_revenue - LAG(total_revenue) OVER (ORDER BY bulan)) * 100.0 / LAG(total_revenue) OVER (ORDER BY bulan), 2)
            END AS growth_percentage
        FROM monthly_revenue
        ORDER BY bulan
    `;
    return await sequelize.query(query, {
        type: sequelize.QueryTypes.SELECT,
        replacements: { months }
    });
};

// WINDOW FUNCTION: Running total using SUM() OVER()
Order.getMonthlyAccumulation = async (months = 12) => {
    const sequelize = require('../../config/database');
    const query = `
        WITH monthly_data AS (
            SELECT 
                DATE_TRUNC('month', created_at) AS bulan,
                SUM(total_amount) AS monthly_revenue,
                COUNT(*) AS monthly_orders
            FROM orders
            WHERE order_status = 'SUCCESS' 
                AND deleted_at IS NULL
                AND created_at >= NOW() - INTERVAL '1 month' * :months
            GROUP BY bulan
        )
        SELECT 
            TO_CHAR(bulan, 'YYYY-MM') AS month,
            TO_CHAR(bulan, 'Month') AS month_name,
            monthly_revenue,
            monthly_orders,
            SUM(monthly_revenue) OVER (ORDER BY bulan) AS running_total_revenue,
            SUM(monthly_orders) OVER (ORDER BY bulan) AS running_total_orders,
            RANK() OVER (ORDER BY monthly_revenue DESC) AS revenue_rank
        FROM monthly_data
        ORDER BY bulan
    `;
    return await sequelize.query(query, {
        type: sequelize.QueryTypes.SELECT,
        replacements: { months }
    });
};

module.exports = Order