const path = require('path')
const fs = require('fs')
const { v4: uuidv4 } = require('uuid')
const Product = require('../../models/Product/ProductModel')
const ProductImage = require('../../models/Product/ProductImageModel')

const uploadDir = path.join(__dirname, '../../../uploads/product/')

const getImages = async (req, res) => {
  try {
    const product = await Product.getByUuid(req.params.uuid)
    if (!product) return res.status(404).json({ message: 'Product not found' })

    const { page = 1, rowsPerPage = 10 } = req.query
    const rawData = await ProductImage.getAdminPaginationData(
      product.product_id,
      parseInt(page),
      parseInt(rowsPerPage)
    )


    return res.status(200).json({
      totalData: rawData.totalData,
      data: ProductImage.convertAdminPaginationData(rawData.data) 
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const detailUpdate = async (req, res) => {
  try {
    const image = await ProductImage.getByUuid(req.params.uuid)
    if (!image) return res.status(404).json({ message: 'Product image not found' })

    return res.status(200).json({
      data: ProductImage.convertDetailUpdateData(image)
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const insertImage = async (req, res) => {
  const uploadedFiles = []
  try {
    const product = await Product.getByUuid(req.params.uuid)
    if (!product) return res.status(404).json({ message: 'Product not found' })

    const { show } = req.body
    const files = req.files

    if (!files || files.length === 0) {
      return res.status(400).json({ messages: { image: 'Image is required' } })
    }

    if (!fs.existsSync(uploadDir)) {
      fs.mkdirSync(uploadDir, { recursive: true })
    }

    let maxOrder = await ProductImage.getMaxOrderData(product.product_id)

    for (const file of files) {
      const ext = path.extname(file.originalname).slice(1)
      const newFileName = `${uuidv4()}.${ext}`
      const filePath = path.join(uploadDir, newFileName)

      fs.writeFileSync(filePath, file.buffer)
      uploadedFiles.push({ fileName: newFileName, fileExtension: ext })

      await ProductImage.create({
        product_image_uuid: uuidv4(),
        product_id: product.product_id,
        product_image_path: uploadDir,
        product_image_filename: newFileName,
        product_image_extension: ext,
        product_image_order: ++maxOrder,
        product_image_show: show === 'true' || show === true,
      })
    }

    return res.status(201).json({ message: 'Product images inserted successfully' })
  } catch (error) {
    uploadedFiles.forEach(file => {
      const filePath = path.join(uploadDir, file.fileName)
      if (fs.existsSync(filePath)) fs.unlinkSync(filePath)
    })
    return res.status(500).json({ message: error.message })
  }
}

const updateImage = async (req, res) => {
  let newFileName = ''
  try {
    const image = await ProductImage.getByUuid(req.params.uuid)
    if (!image) return res.status(404).json({ message: 'Product image not found' })

    const { show } = req.body
    const file = req.file

    if (!fs.existsSync(uploadDir)) {
      fs.mkdirSync(uploadDir, { recursive: true })
    }

    let updateData = {
      product_image_show: show === 'true' || show === true,
    }

    if (file) {
      const ext = path.extname(file.originalname).slice(1)
      newFileName = `${uuidv4()}.${ext}`
      const filePath = path.join(uploadDir, newFileName)
      fs.writeFileSync(filePath, file.buffer)

      updateData.product_image_path = uploadDir
      updateData.product_image_filename = newFileName
      updateData.product_image_extension = ext
    }

    await ProductImage.updateByUuid(req.params.uuid, updateData)

    if (file) {
      const oldFilePath = path.join(uploadDir, image.product_image_filename)
      if (fs.existsSync(oldFilePath)) fs.unlinkSync(oldFilePath)
    }

    return res.status(200).json({ message: 'Product updated successfully' })
  } catch (error) {
    if (newFileName) {
      const filePath = path.join(uploadDir, newFileName)
      if (fs.existsSync(filePath)) fs.unlinkSync(filePath)
    }
    return res.status(500).json({ message: error.message })
  }
}

const deleteImage = async (req, res) => {
  try {
    const image = await ProductImage.getByUuid(req.params.uuid)
    if (!image) return res.status(404).json({ message: 'Product image not found' })

    await ProductImage.deleteByUuid(req.params.uuid)

    const filePath = path.join(uploadDir, image.product_image_filename)
    if (fs.existsSync(filePath)) fs.unlinkSync(filePath)

    return res.status(200).json({ message: 'Product deleted successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}
const sortableData = async (req, res) => {
  try {
    const product = await Product.getByUuid(req.params.uuid)
    if (!product) return res.status(404).json({ message: 'Product not found' })

    const rawData = await ProductImage.getSortableData(product.product_id)
    
    const formattedData = ProductImage.convertSortableData(rawData)

    return res.status(200).json({
      data: formattedData 
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const updateSortable = async (req, res) => {
  try {
    const sortedData = JSON.parse(req.body.data)
    for (let i = 0; i < sortedData.length; i++) {
      await ProductImage.updateByUuid(sortedData[i].id, { product_image_order: i })
    }
    return res.status(200).json({ message: 'Product image order updated successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const loadImage = async (req, res) => {
  try {
    const image = await ProductImage.getByUuid(req.params.uuid)
    if (!image) return res.status(404).json({ message: 'Image not found' })

    const filePath = path.join(image.product_image_path, image.product_image_filename)
    if (!fs.existsSync(filePath)) return res.status(404).json({ message: 'Image not found' })

    const contentTypes = {
      jpg: 'image/jpeg', jpeg: 'image/jpeg',
      png: 'image/png', gif: 'image/gif'
    }
    const contentType = contentTypes[image.product_image_extension] || 'application/octet-stream'

    res.setHeader('Content-Type', contentType)
    res.setHeader('Content-Disposition', `inline; filename="${image.product_image_filename}"`)
    return res.send(fs.readFileSync(filePath))
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const customerIndex = async (req, res) => {
  try {
    const product = await Product.getByUuid(req.params.uuid)
    if (!product) return res.status(404).json({ message: 'Product not found' })

    const rawData = await ProductImage.getSortableData(product.product_id)
    const data = ProductImage.convertSortableData(rawData)
    return res.status(200).json({ data })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { getImages, detailUpdate, insertImage, updateImage, deleteImage, sortableData, updateSortable, loadImage, customerIndex }