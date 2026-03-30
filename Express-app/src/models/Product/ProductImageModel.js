const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')

const ProductImage = sequelize.define('ProductImage', {
  product_image_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  product_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  product_image_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  product_image_path: {
    type: DataTypes.TEXT,
    allowNull: false,
  },
  product_image_filename: {
    type: DataTypes.STRING(255),
    allowNull: false,
  },
  product_image_extension: {
    type: DataTypes.STRING(100),
    allowNull: false,
  },
  product_image_order: {
    type: DataTypes.BIGINT,
    allowNull: false,
  },
  product_image_show: {
    type: DataTypes.BOOLEAN,
    allowNull: false,
    defaultValue: false,
  },
  deleted_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'product_image',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})



ProductImage.getAdminPaginationData = async (productId, page, limit) => {
  const queryOptions = {
    where: { product_id: productId },
    order: [['product_image_order', 'ASC']]
  }

  if (limit > 0) {
    queryOptions.limit = limit
    queryOptions.offset = (page - 1) * limit
  }

  const { count, rows } = await ProductImage.findAndCountAll(queryOptions)
  return { totalData: count, data: rows }
}

ProductImage.convertAdminPaginationData = (data) => {
  return data.map(item => ({
    id: item.product_image_uuid,
    image: '', 
    show: Boolean(item.product_image_show),
    showLabel: item.product_image_show ? 'Show' : 'Hide'
  }))
}

ProductImage.getMaxOrderData = async (productId) => {
  const maxOrder = await ProductImage.max('product_image_order', {
    where: { product_id: productId }
  })
  return maxOrder ? parseInt(maxOrder, 10) : 0
}

ProductImage.insertData = async (productId, path, filename, extension, order, show = false) => {
  return await ProductImage.create({
    product_id: productId,
    product_image_path: path,
    product_image_filename: filename,
    product_image_extension: extension,
    product_image_order: order,
    product_image_show: show
  })
}

ProductImage.getDetailUuidData = async (uuid) => {
  const result = await ProductImage.findOne({ where: { product_image_uuid: uuid } })
  return result || null
}

ProductImage.convertDetailUpdateData = (data) => {
  const baseUrl = process.env.BASE_URL 
  const imagePath = data.product_image_path ? `${baseUrl}/${data.product_image_path}` : ''
  
  return {
    image: imagePath.replace(/(?<!:)\/\//g, '/'),
    show: Boolean(data.product_image_show)
  }
}

ProductImage.updateData = async (id, show, path = '', filename = '', extension = '') => {
  const updatePayload = { product_image_show: show }

  if (path !== '' && filename !== '' && extension !== '') {
    updatePayload.product_image_path = path
    updatePayload.product_image_filename = filename
    updatePayload.product_image_extension = extension
  }

  return await ProductImage.update(updatePayload, {
    where: { product_image_id: id }
  })
}

ProductImage.getSortableData = async (productId) => {
  return await ProductImage.findAll({
    where: { product_id: productId },
    order: [['product_image_order', 'ASC']]
  })
}

ProductImage.convertSortableData = (data) => {
  return data.map(item => ({
    id: item.product_image_uuid,
    image: '',
    show: Boolean(item.product_image_show),
    showLabel: item.product_image_show ? 'Show' : 'Hide'
  }))
}

ProductImage.deleteData = async (id) => {
  return await ProductImage.destroy({ where: { product_image_id: id } })
}


ProductImage.getByUuid = async (uuid) => {
  return await ProductImage.findOne({ where: { product_image_uuid: uuid } })
}

ProductImage.updateByUuid = async (uuid, data) => {
  return await ProductImage.update(data, { where: { product_image_uuid: uuid } })
}

ProductImage.deleteByUuid = async (uuid) => {
  return await ProductImage.destroy({ where: { product_image_uuid: uuid } })
}

module.exports = ProductImage