const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')

const PaymentVerification = sequelize.define('PaymentVerification', {
  verification_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  verification_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  order_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  payment_proof: {
    type: DataTypes.STRING,
    allowNull: true,
    defaultValue: '',
  },
  payment_status: {
    type: DataTypes.STRING,
    allowNull: false,
    defaultValue: 'pending',
  },
}, {
  tableName: 'payment_verifications',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
})

module.exports = PaymentVerification