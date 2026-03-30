'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('product_image', {
      product_image_id: {
        type: Sequelize.BIGINT,
        primaryKey: true,
        autoIncrement: true,
        unsigned: true,
      },
      product_id: {
        type: Sequelize.BIGINT,
        unsigned: true,
      },
      product_image_uuid: {
        type: Sequelize.CHAR(36),
      },
      product_image_path: {
        type: Sequelize.TEXT,
      },
      product_image_filename: {
        type: Sequelize.STRING(255),
      },
      product_image_extension: {
        type: Sequelize.STRING(100),
      },
      product_image_order: {
        type: Sequelize.BIGINT,
      },
      product_image_show: {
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
    await queryInterface.dropTable('product_image')
  }
}