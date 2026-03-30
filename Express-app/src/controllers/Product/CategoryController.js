const Category = require('../../models/Product/CategoryModel')

const getCategories = async (req, res) => {
  try {
    const { page = 1, rowsPerPage = 10, search = '' } = req.query
    const data = await Category.getPaginationData(parseInt(page), parseInt(rowsPerPage), search)
    return res.status(200).json(data)
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const sortableData = async (req, res) => {
  try {
    const data = await Category.getSortableData()
    return res.status(200).json({ data })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const selectData = async (req, res) => {
  try {
    const data = await Category.getSelectData()
    return res.status(200).json({ data })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const detailUpdate = async (req, res) => {
  try {
    const category = await Category.getByUuid(req.params.uuid)
    if (!category) return res.status(404).json({ message: 'Product category not found' })
    return res.status(200).json({ data: Category.convertDetailUpdateData(category) })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const insertCategory = async (req, res) => {
  try {
    const { title, show } = req.body
    const errors = {}
    if (!title) errors.title = 'Title is required'
    if (Object.keys(errors).length > 0) return res.status(400).json({ messages: errors })

    const maxOrder = await Category.getMaxOrder()
    await Category.createCategory(title, maxOrder + 1, show === 'true' || show === true)
    return res.status(201).json({ message: 'Data inserted successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const updateCategory = async (req, res) => {
  try {
    const category = await Category.getByUuid(req.params.uuid)
    if (!category) return res.status(404).json({ message: 'Product category not found' })

    const { title, show } = req.body
    const errors = {}
    if (!title) errors.title = 'Title is required'
    if (Object.keys(errors).length > 0) return res.status(400).json({ messages: errors })

    await Category.updateByUuid(req.params.uuid, {
      product_category_name: title,
      product_category_show: show === 'true' || show === true,
    })
    return res.status(200).json({ message: 'Product category updated successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const deleteCategory = async (req, res) => {
  try {
    const category = await Category.getByUuid(req.params.uuid)
    if (!category) return res.status(404).json({ message: 'Product category not found' })
    await Category.deleteByUuid(req.params.uuid)
    return res.status(200).json({ message: 'Product category deleted successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const updateSortable = async (req, res) => {
  try {
    const sortedData = JSON.parse(req.body.data)
    for (let i = 0; i < sortedData.length; i++) {
      await Category.update(
        { product_category_order: i },
        { where: { product_category_uuid: sortedData[i].id } }
      )
    }
    return res.status(200).json({ message: 'Product category order updated successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { getCategories, sortableData, selectData, detailUpdate, insertCategory, updateCategory, deleteCategory, updateSortable }