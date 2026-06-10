const { DataTypes, Op } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')

const Category = require('./CategoryModel')
const ProductImage = require('./ProductImageModel')

// Helper: ubah teks user jadi format tsquery ("sepatu lari" → "sepatu & lari")
const buildTsQuery = (text) => {
  if (!text) return ''
  // Escape karakter spesial tsquery, lalu gabung dengan &
  return text
    .replace(/[&|!():<>*'\\" ]/g, ' ')  // ganti karakter spesial jadi spasi
    .trim()
    .split(/\s+/)                       // split jadi array kata
    .filter(w => w.length > 0)          // buang kosong
    .join(' & ')                        // gabung dengan &
}

const Product = sequelize.define('Product', {
  product_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
    unsigned: true,
  },
  product_category_id: {
    type: DataTypes.BIGINT,
    unsigned: true,
    allowNull: false,
  },
  product_uuid: {
    type: DataTypes.CHAR(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  product_title: {
    type: DataTypes.STRING(255),
    allowNull: false,
  },
  product_description: {
    type: DataTypes.TEXT,
    allowNull: false,
  },
  product_price: {
    type: DataTypes.DOUBLE,
    allowNull: false,
  },
  product_quantity: {
    type: DataTypes.BIGINT,
    allowNull: false,
    defaultValue: 0,
  },
  product_show: {
    type: DataTypes.BOOLEAN,
    allowNull: false,
    defaultValue: false,
  },
  product_attributes: {
    type: DataTypes.JSONB,
    allowNull: true,
    defaultValue: null,
  },
  deleted_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'products',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true, 
  deletedAt: 'deleted_at',
})

Product.belongsTo(Category, { foreignKey: 'product_category_id', as: 'category' })
Product.hasMany(ProductImage, { foreignKey: 'product_id', as: 'images' })

const tableAlias = {
  title: 'product_title',
  description: 'product_description',
  price: 'product_price',
  quantity: 'product_quantity',
  show: 'product_show',
  createdAt: 'created_at',
}

Product.insertData = async (title, description, categoryId, price, quantity, show, attributes = null) => {
  return await Product.create({
    product_category_id: categoryId,
    product_uuid: uuidv4(),
    product_title: title,
    product_description: description,
    product_price: price,
    product_quantity: quantity,
    product_show: show,
    product_attributes: attributes,
  })
}

Product.getAdminPaginationData = async (page, limit, sortBy = 'createdAt', sortDirection = 'ASC', search = '') => {
  const queryOptions = {
    where: {},
    include: [{ model: Category, as: 'category', required: false }]
  }

  // Full-text search — pakai search_vector + GIN index (jauh lebih cepat dari LIKE)
  if (search) {
    const tsQuery = buildTsQuery(search)
    if (tsQuery) {
      queryOptions.where[Op.and] = [
        sequelize.literal(`search_vector @@ to_tsquery('english', '${tsQuery.replace(/'/g, "''")}')`)
      ]
    }
  }

  const sortColumn = tableAlias[sortBy] || 'created_at'
  queryOptions.order = [[sortColumn, sortDirection]]

  if (limit > 0) {
    queryOptions.limit = limit
    queryOptions.offset = (page - 1) * limit
  }

  const { count, rows } = await Product.findAndCountAll(queryOptions)
  return { totalData: count, data: rows }
}

Product.convertAdminPaginationData = (data) => {
  return data.map(item => ({
    id: item.product_uuid,
    title: item.product_title,
    category: item.category ? item.category.product_category_name : '',
    show: Boolean(item.product_show),
    showLabel: item.product_show ? 'Show' : 'Hide',
  }))
}

Product.getDetailUpdateUuidData = async (uuid) => {
  const result = await Product.findOne({
    where: { product_uuid: uuid },
    include: [{
      model: Category,
      as: 'category',
      required: false,
      where: { deleted_at: null } 
    }]
  })
  return result || null
}

Product.convertDetailUpdateData = (data) => {
  return {
    title: data.product_title,
    description: data.product_description,
    category: data.category ? data.category.product_category_uuid : '',
    price: parseFloat(data.product_price),
    quantity: parseInt(data.product_quantity, 10),
    show: Boolean(data.product_show),
    attributes: data.product_attributes || {},
  }
}

Product.updateData = async (id, title, description, categoryId, price, quantity, show, attributes = null) => {
  return await Product.update({
    product_category_id: categoryId,
    product_title: title,
    product_description: description,
    product_price: price,
    product_quantity: quantity,
    product_show: show,
    product_attributes: attributes,
  }, {
    where: { product_id: id }
  })
}

Product.getDetailUuidData = async (uuid) => {
  const result = await Product.findOne({ where: { product_uuid: uuid } })
  return result || null
}

Product.deleteData = async (product_id) => {
  return await Product.destroy({ where: { product_id } })
}

Product.getCustomerPaginationData = async (page, limit, sortBy = 'createdAt', sortDirection = 'DESC', search = '', category = '') => {
  const currentPage = Math.max(1, page)

  const categoryInclude = {
    model: Category,
    as: 'category',
    required: category ? true : false,
  }

  if (category) {
    categoryInclude.where = { product_category_uuid: category }
  }

  const queryOptions = {
    where: { product_show: true },
    include: [categoryInclude]
  }

  // Full-text search — pakai search_vector + GIN index
  if (search) {
    const tsQuery = buildTsQuery(search)
    if (tsQuery) {
      queryOptions.where[Op.and] = [
        sequelize.literal(`search_vector @@ to_tsquery('english', '${tsQuery.replace(/'/g, "''")}')`)
      ]
    }
  }

  const sortColumn = tableAlias[sortBy] || 'created_at'
  queryOptions.order = [[sortColumn, sortDirection]]

  if (limit > 0) {
    queryOptions.limit = limit
    queryOptions.offset = (currentPage - 1) * limit
  }

  const { count, rows } = await Product.findAndCountAll(queryOptions)
  return { totalData: count, data: rows }
}

Product.convertCustomerPaginationData = (data) => {
  return data.map(item => ({
    id: item.product_uuid,
    title: item.product_title,
    category: item.category ? item.category.product_category_name : '',
    price: parseFloat(item.product_price),
    quantity: parseInt(item.product_quantity, 10),
    description: item.product_description
  }))
}

Product.getDetailProductUuidData = async (uuid) => {
  const result = await Product.findOne({
    where: { product_uuid: uuid },
    include: [{
      model: Category,
      as: 'category',
      required: false,
      where: { deleted_at: null }
    }]
  })
  return result || null
}

Product.convertPurchaseData = (data) => {
  return {
    id: data.product_uuid,
    title: data.product_title,
    description: data.product_description,
    category: data.category ? data.category.product_category_name : '',
    price: parseFloat(data.product_price),
    quantity: parseInt(data.product_quantity, 10),
    attributes: data.product_attributes || null,
  }
}

Product.reduceStock = async (productId, qty) => {
  return await Product.decrement('product_quantity', {
    by: qty,
    where: { product_id: productId }
  })
}


Product.createWithImages = async (productData, uploadedFiles, isShow) => {
  return await sequelize.transaction(async (t) => {
    const newProduct = await Product.create(productData, { transaction: t })

    const imageInsertData = uploadedFiles.map((file, index) => {
      return {
        product_id: newProduct.product_id,
        product_image_uuid: uuidv4(),
        product_image_path: file.path, 
        product_image_filename: file.fileName,
        product_image_extension: file.fileExtension,
        product_image_order: index + 1, 
        product_image_show: isShow
      }
    })

    await ProductImage.bulkCreate(imageInsertData, { transaction: t })

    return newProduct
  })
}


Product.getByUuid = async (uuid) => {
  return await Product.findOne({ where: { product_uuid: uuid } })
}

Product.updateByUuid = async (uuid, data) => {
  return await Product.update(data, { where: { product_uuid: uuid } })
}

Product.deleteByUuid = async (uuid) => {
  return await Product.destroy({ where: { product_uuid: uuid } })
}

module.exports = Product