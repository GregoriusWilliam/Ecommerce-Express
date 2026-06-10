'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.addColumn('products', 'product_attributes', {
      type: Sequelize.JSONB,
      allowNull: true,
      defaultValue: null,
    })

    await queryInterface.sequelize.query(
      `CREATE INDEX IF NOT EXISTS idx_products_attributes ON products USING GIN(product_attributes)`
    )
  },

  async down(queryInterface) {
    await queryInterface.sequelize.query(
      `DROP INDEX IF EXISTS idx_products_attributes`
    )
    await queryInterface.removeColumn('products', 'product_attributes')
  }
}
