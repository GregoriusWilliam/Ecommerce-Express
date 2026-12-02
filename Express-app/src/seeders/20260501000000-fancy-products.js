'use strict'
const { v4: uuidv4 } = require('uuid')

const now = () => new Date()

const categories = [
  { name: 'Footwear', order: 1 },
  { name: 'Apparel', order: 2 },
  { name: 'Accessories', order: 3 },
  { name: 'Watches', order: 4 },
]

const products = [
  {
    cat: 'Footwear',
    title: 'Aero Runner Pro',
    description: 'Lightweight performance running shoe with responsive foam midsole and breathable knit upper. Built for daily training and long distances.',
    price: 1899000,
    quantity: 40,
    attributes: { Size: ['40', '41', '42', '43', '44'], Color: ['Black', 'White', 'Volt'] },
    image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Footwear',
    title: 'Heritage Leather Boot',
    description: 'Full-grain leather boots with Goodyear welt construction. Timeless silhouette that ages beautifully with wear.',
    price: 2750000,
    quantity: 25,
    attributes: { Size: ['40', '41', '42', '43'], Color: ['Tan', 'Dark Brown'] },
    image: 'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Apparel',
    title: 'Merino Wool Overshirt',
    description: 'Premium merino wool overshirt that regulates temperature in any season. Tailored fit with horn buttons.',
    price: 1450000,
    quantity: 30,
    attributes: { Size: ['S', 'M', 'L', 'XL'], Color: ['Charcoal', 'Olive', 'Camel'] },
    image: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Apparel',
    title: 'Structured Denim Jacket',
    description: 'Japanese selvedge denim jacket with a clean, modern cut. Heavyweight 14oz fabric that breaks in over time.',
    price: 1680000,
    quantity: 35,
    attributes: { Size: ['S', 'M', 'L', 'XL'], Color: ['Indigo', 'Washed Blue'] },
    image: 'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Accessories',
    title: 'Full-Grain Leather Wallet',
    description: 'Slim bifold wallet handcrafted from vegetable-tanned leather. Holds up to eight cards plus bills.',
    price: 620000,
    quantity: 60,
    attributes: { Color: ['Black', 'Cognac'] },
    image: 'https://images.unsplash.com/photo-1627123424574-724758594e93?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Accessories',
    title: 'Canvas Weekender Bag',
    description: 'Water-resistant waxed canvas duffel with leather trim. Spacious main compartment for short getaways.',
    price: 1320000,
    quantity: 20,
    attributes: { Color: ['Khaki', 'Navy'] },
    image: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Watches',
    title: 'Minimalist Automatic Watch',
    description: 'Self-winding automatic movement with sapphire crystal and sapphire caseback. Sunburst dial with a slim profile.',
    price: 3950000,
    quantity: 15,
    attributes: { Strap: ['Leather', 'Steel Mesh'], Color: ['Silver', 'Gold'] },
    image: 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?auto=format&fit=crop&w=500&q=80',
  },
  {
    cat: 'Watches',
    title: 'Field Chronograph',
    description: 'Rugged chronograph with luminous hands and 100m water resistance. Designed for everyday adventure.',
    price: 2480000,
    quantity: 22,
    attributes: { Strap: ['Nylon', 'Leather'], Color: ['Black', 'Green'] },
    image: 'https://images.unsplash.com/photo-1533139502658-0198f920d8e8?auto=format&fit=crop&w=500&q=80',
  },
]

module.exports = {
  async up(queryInterface) {
    const categoryRows = categories.map((c) => ({
      product_category_uuid: uuidv4(),
      product_category_name: c.name,
      product_category_order: c.order,
      product_category_show: true,
      created_at: now(),
      updated_at: now(),
    }))
    await queryInterface.bulkInsert('categories', categoryRows)

    const dbCategories = await queryInterface.sequelize.query(
      `SELECT product_category_id, product_category_name FROM categories WHERE deleted_at IS NULL`,
      { type: queryInterface.sequelize.QueryTypes.SELECT }
    )
    const catIdByName = {}
    dbCategories.forEach((c) => { catIdByName[c.product_category_name] = c.product_category_id })

    const productRows = products.map((p) => ({
      product_category_id: catIdByName[p.cat],
      product_uuid: uuidv4(),
      product_title: p.title,
      product_description: p.description,
      product_price: p.price,
      product_quantity: p.quantity,
      product_show: true,
      product_attributes: JSON.stringify(p.attributes),
      created_at: now(),
      updated_at: now(),
    }))
    await queryInterface.bulkInsert('products', productRows)

    const dbProducts = await queryInterface.sequelize.query(
      `SELECT product_id, product_title FROM products WHERE deleted_at IS NULL`,
      { type: queryInterface.sequelize.QueryTypes.SELECT }
    )
    const prodIdByTitle = {}
    dbProducts.forEach((p) => { prodIdByTitle[p.product_title] = p.product_id })

    const imageRows = products.map((p) => ({
      product_id: prodIdByTitle[p.title],
      product_image_uuid: uuidv4(),
      product_image_path: 'external',
      product_image_filename: p.image,
      product_image_extension: 'jpg',
      product_image_order: 1,
      product_image_show: true,
      created_at: now(),
      updated_at: now(),
    }))
    await queryInterface.bulkInsert('product_image', imageRows)
  },

  async down(queryInterface) {
    const titles = products.map((p) => p.title)
    const names = categories.map((c) => c.name)
    await queryInterface.sequelize.query(
      `DELETE FROM product_image WHERE product_id IN (SELECT product_id FROM products WHERE product_title IN (:titles))`,
      { replacements: { titles } }
    )
    await queryInterface.bulkDelete('products', { product_title: titles })
    await queryInterface.bulkDelete('categories', { product_category_name: names })
  },
}
