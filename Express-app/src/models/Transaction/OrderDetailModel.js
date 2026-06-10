const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')
const Product = require('../Product/ProductModel');

const OrderDetail = sequelize.define('OrderDetail', {
  order_detail_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  order_detail_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  order_id: {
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
  unit_price: {
    type: DataTypes.DECIMAL(10, 2),
    allowNull: false,
  },
  order_detail_attributes: {
    type: DataTypes.JSONB,
    allowNull: true,
    defaultValue: null,
  },
}, {
  tableName: 'order_details',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})
OrderDetail.belongsTo(Product, { foreignKey: 'product_id', as: 'Product' });

module.exports = OrderDetail