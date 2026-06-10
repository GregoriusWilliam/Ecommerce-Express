const path = require('path')
const fs = require('fs')
const { v4: uuidv4 } = require('uuid')
const sequelize = require('../../config/database')
const Product = require('../../models/Product/ProductModel')
const Category = require('../../models/Product/CategoryModel')
const ProductImage = require('../../models/Product/ProductImageModel')

const uploadDir = path.join(__dirname, '../../../uploads/product/')

const getProducts = async (req, res) => {
  try {
    const { page = 1, rowsPerPage = 10, sortBy = 'createdAt', descending = 'false', search = '', filter = '' } = req.query
    const searchTerm = search || filter

    const sortDirection = descending === 'true' ? 'DESC' : 'ASC'

    const rawData = await Product.getAdminPaginationData(
      parseInt(page),
      parseInt(rowsPerPage),
      sortBy,
      sortDirection,
      searchTerm
    )

    const data = {
      totalData: rawData.totalData,
      data: Product.convertAdminPaginationData(rawData.data)
    }

    return res.status(200).json(data)
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const detailUpdate = async (req, res) => {
  try {
    const product = await Product.getDetailUpdateUuidData(req.params.uuid)
    
    if (!product || !product.product_id) {
      return res.status(404).json({ message: 'Product not found' })
    }

    return res.status(200).json({
      data: Product.convertDetailUpdateData(product)
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const insertProduct = async (req, res) => {
  const uploadedFiles = []

  
  try {

    const { title, description, category, show } = req.body
    const files = req.files

    const price = parseFloat(String(req.body.price).replace(/[^0-9.]/g, ''))
    const quantity = parseInt(String(req.body.quantity).replace(/[^0-9]/g, ''), 10)

    let attributes = null
    if (req.body.attributes) {
      try {
        attributes = typeof req.body.attributes === 'string'
          ? JSON.parse(req.body.attributes)
          : req.body.attributes
      } catch (e) {
        attributes = null
      }
    }

    const errors = {}
    if (!title) errors.title = 'Title is required'
    if (!description) errors.description = 'Description is required'
    if (!category) errors.category = 'Category is required'
    if (!price || isNaN(price)) errors.price = 'Price is required'
    if (!quantity || isNaN(quantity)) errors.quantity = 'Quantity is required'
    
    let categoryData = null
    if (category) {
      categoryData = await Category.getByUuid(category)
      if (!categoryData) {
        errors.category = 'Category not found'
      }
    }

    if (!files || files.length === 0) {
      errors.image = 'Image is required'
    }

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    if (!fs.existsSync(uploadDir)) {
      fs.mkdirSync(uploadDir, { recursive: true })
    }

    for (const file of files) {
      const ext = path.extname(file.originalname).slice(1)
      const newFileName = `${uuidv4()}.${ext}`
      const filePath = path.join(uploadDir, newFileName)

      fs.writeFileSync(filePath, file.buffer)
      uploadedFiles.push({ fileName: newFileName, fileExtension: ext })
    }

    const isShow = show === 'true' || show === true

    const result = await sequelize.transaction(async (t) => {
      const newProduct = await Product.create({
        product_category_id: categoryData.product_category_id,
        product_uuid: uuidv4(),
        product_title: title,
        product_description: description,
        product_price: price,
        product_quantity: quantity,
        product_show: isShow,
        product_attributes: attributes,
      }, { transaction: t })

      let maxOrder = 0
      const imageInsertData = uploadedFiles.map(file => {
        maxOrder++
        return {
          product_id: newProduct.product_id,
          product_image_uuid: uuidv4(),
          product_image_path: uploadDir,
          product_image_filename: file.fileName,
          product_image_extension: file.fileExtension,
          product_image_order: maxOrder,
          product_image_show: isShow
        }
      })

      await ProductImage.bulkCreate(imageInsertData, { transaction: t })

      return newProduct
    })

    return res.status(201).json({ message: 'Product inserted successfully' })

  } catch (error) {
    uploadedFiles.forEach(file => {
      const filePath = path.join(uploadDir, file.fileName)
      if (fs.existsSync(filePath)) fs.unlinkSync(filePath)
    })

    return res.status(500).json({ message: error.message || 'An error occurred while processing the product' })
  }
}

const updateProduct = async (req, res) => {
  try {
    const product = await Product.getDetailUuidData(req.params.uuid)
    if (!product || !product.product_id) {
      return res.status(404).json({ message: 'Product not found' })
    }

    const { title, description, category, show } = req.body

    const price = parseFloat(String(req.body.price).replace(/[^0-9.]/g, ''))
    const quantity = parseInt(String(req.body.quantity).replace(/[^0-9]/g, ''), 10)

    let attributes = null
    if (req.body.attributes) {
      try {
        attributes = typeof req.body.attributes === 'string'
          ? JSON.parse(req.body.attributes)
          : req.body.attributes
      } catch (e) {
        attributes = null
      }
    }

    const errors = {}
    if (!title) errors.title = 'Title is required'
    if (!description) errors.description = 'Description is required'
    if (!category) errors.category = 'Category is required'
    if (!price || isNaN(price)) errors.price = 'Price is required'
    if (!quantity || isNaN(quantity)) errors.quantity = 'Quantity is required'

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    const categoryData = await Category.getByUuid(category)
    if (!categoryData) {
      return res.status(404).json({ messages: { category: 'Category not found' } })
    }

    const isShow = show === 'true' || show === true

    await Product.updateData(
      product.product_id,
      title,
      description,
      categoryData.product_category_id,
      price,
      quantity,
      isShow,
      attributes
    )

    return res.status(200).json({ message: 'Product updated successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const deleteProduct = async (req, res) => {
  try {
    const product = await Product.getDetailUuidData(req.params.uuid)
    if (!product || !product.product_id) {
      return res.status(404).json({ message: 'Product not found' })
    }

    await Product.deleteData(product.product_id)

    return res.status(200).json({ message: 'Product deleted successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const customerIndex = async (req, res) => {
  try {
    const { page = 1, rowsPerPage = 8, sortBy = 'createdAt', descending = 'false', filter = '', category = '' } = req.query
    
    const sortDirection = descending === 'true' ? 'DESC' : 'ASC'

    const rawData = await Product.getCustomerPaginationData(
      parseInt(page),
      parseInt(rowsPerPage),
      sortBy,
      sortDirection,
      filter,
      category
    )


    const data = {
      totalData: rawData.totalData || 0,
      data: Product.convertCustomerPaginationData(rawData.data || []) 
    }

    
    return res.status(200).json(data)
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const purchaseDetail = async (req, res) => {
  try {
    const product = await Product.getDetailProductUuidData(req.params.uuid)
    
    if (!product || !product.product_id) {
      return res.status(404).json({ message: 'Product not found' })
    }

    return res.status(200).json({
      data: Product.convertPurchaseData(product)
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = {
  getProducts,
  detailUpdate,
  insertProduct,
  updateProduct,
  deleteProduct,
  customerIndex,
  purchaseDetail
}