'use strict'
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('addresses', {
      address_id: { type: Sequelize.BIGINT, primaryKey: true, autoIncrement: true },
      address_uuid: { type: Sequelize.STRING(36), allowNull: false },
      user_id: { type: Sequelize.INTEGER, allowNull: false },
      province: { type: Sequelize.STRING(100), allowNull: false },
      city: { type: Sequelize.STRING(100), allowNull: false },
      district: { type: Sequelize.STRING(100), allowNull: false },
      address_detail: { type: Sequelize.TEXT, allowNull: false },
      created_at: { type: Sequelize.DATE, allowNull: true },
      updated_at: { type: Sequelize.DATE, allowNull: true },
    })
  },
  async down(queryInterface) {
    await queryInterface.dropTable('addresses')
  }
}