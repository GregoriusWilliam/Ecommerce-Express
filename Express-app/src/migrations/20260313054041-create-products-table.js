'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('products', {
      product_id: {
        type: Sequelize.BIGINT,
        primaryKey: true,
        autoIncrement: true,
        unsigned: true,
      },
      product_category_id: {
        type: Sequelize.BIGINT,
        unsigned: true,
      },
      product_uuid: {
        type: Sequelize.CHAR(36),
      },
      product_title: {
        type: Sequelize.STRING(255),
      },
      product_description: {
        type: Sequelize.TEXT,
      },
      product_price: {
        type: Sequelize.DOUBLE,
      },
      product_quantity: {
        type: Sequelize.BIGINT,
      },
      product_show: {
        type: Sequelize.BOOLEAN,
      },
      created_at: {
        type: Sequelize.DATE,
      },
      updated_at: {
        type: Sequelize.DATE,
      },
      deleted_at: {
        type: Sequelize.DATE,
        allowNull: true,
      },
    })
  },

  async down(queryInterface) {
    await queryInterface.dropTable('products')
  }
}