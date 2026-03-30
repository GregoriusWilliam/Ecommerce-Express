'use strict'

module.exports = {

  async up(queryInterface, Sequelize) {

    await queryInterface.createTable('orders', {

      order_id: { type: Sequelize.BIGINT, primaryKey: true, autoIncrement: true },

      order_uuid: { type: Sequelize.STRING(36), allowNull: false },

      user_id: { type: Sequelize.BIGINT, allowNull: false },

      address_id: { type: Sequelize.INTEGER, allowNull: false },

      total_amount: { type: Sequelize.INTEGER, allowNull: false },

      order_status: { type: Sequelize.STRING(50), allowNull: false, defaultValue: 'pending' },

      created_at: { type: Sequelize.DATE, allowNull: false },

      updated_at: { type: Sequelize.DATE, allowNull: false },

      deleted_at: { type: Sequelize.DATE, allowNull: true },

    })

  },

  async down(queryInterface) {

    await queryInterface.dropTable('orders')

  }

}