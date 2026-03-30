const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')

const Role = sequelize.define('Role', {
  role_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
  },
  role_uuid: {
    type: DataTypes.CHAR(100),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  role_title: {
    type: DataTypes.STRING(100),
    allowNull: false,
  },
  role_code: {
    type: DataTypes.STRING(10),
    allowNull: false,
  },
  deleted_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'roles',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})


Role.getDetailCodeData = async (code) => {
  return await Role.findOne({
    where: { role_code: code }
  })
}
module.exports = Role