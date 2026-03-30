'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('categories', {
      product_category_id: {
        type: Sequelize.BIGINT,
        primaryKey: true,
        autoIncrement: true,
      },
      product_category_uuid: {
        type: Sequelize.CHAR(36),
        allowNull: false,
      },
      product_category_name: {
        type: Sequelize.STRING(255),
        allowNull: false,
      },
      product_category_order: {
        type: Sequelize.BIGINT,
        allowNull: false,
      },
      product_category_show: {
        type: Sequelize.BOOLEAN,
        allowNull: false,
        defaultValue: true,
      },
      created_at: {
        type: Sequelize.DATE,
        allowNull: false,
      },
      updated_at: {
        type: Sequelize.DATE,
        allowNull: false,
      },
      deleted_at: {
        type: Sequelize.DATE,
        allowNull: true,
      },
    })
  },

  async down(queryInterface) {
    await queryInterface.dropTable('categories')
  }
}