const { DataTypes, Op } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')

const Category = sequelize.define('Category', {
  product_category_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
  },
  product_category_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  product_category_name: {
    type: DataTypes.STRING(255),
    allowNull: false,
  },
  product_category_order: {
    type: DataTypes.BIGINT,
    allowNull: false,
  },
  product_category_show: {
    type: DataTypes.BOOLEAN,
    allowNull: false,
    defaultValue: true,
  },
  deleted_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'categories',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})

Category.getPaginationData = async (page, limit, search = '') => {
  const where = search ? { product_category_name: { [Op.iLike]: `%${search}%` } } : {}
  const { count, rows } = await Category.findAndCountAll({
    where,
    order: [['product_category_order', 'ASC']],
    limit: limit > 0 ? limit : undefined,
    offset: limit > 0 ? (page - 1) * limit : undefined,
  })
  return { totalData: count, data: Category.convertAdminPaginationData(rows) }
}

Category.convertAdminPaginationData = (data) => {
  return data.map(item => ({
    id: item.product_category_uuid,
    name: item.product_category_name,
    show: item.product_category_show,
    showLabel: item.product_category_show ? 'show' : 'hide'
  }))
}

Category.getByUuid = async (uuid) => {
  return await Category.findOne({ where: { product_category_uuid: uuid } }) || null
}

Category.convertDetailUpdateData = (data) => {
  return { name: data.product_category_name, show: data.product_category_show }
}

Category.getMaxOrder = async () => {
  return await Category.max('product_category_order') || 0
}

Category.getSortableData = async () => {
  const data = await Category.findAll({ order: [['product_category_order', 'ASC']] })
  return data.map(item => ({ id: item.product_category_uuid, title: item.product_category_name }))
}

Category.getSelectData = async () => {
  const data = await Category.findAll({
    where: { product_category_show: true },
    order: [['product_category_order', 'ASC']],
    attributes: ['product_category_uuid', 'product_category_name']
  })
  return data.map(item => ({ value: item.product_category_uuid, label: item.product_category_name }))
}

Category.createCategory = async (name, order, show) => {
  return await Category.create({ product_category_name: name, product_category_order: order, product_category_show: show })
}

Category.updateByUuid = async (uuid, data) => {
  return await Category.update(data, { where: { product_category_uuid: uuid } })
}

Category.deleteByUuid = async (uuid) => {
  return await Category.destroy({ where: { product_category_uuid: uuid } })
}

module.exports = Category