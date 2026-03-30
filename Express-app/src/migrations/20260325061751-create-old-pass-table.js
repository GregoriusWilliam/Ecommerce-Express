'use strict'
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('old_pass_ms', {
      old_pass_id: { type: Sequelize.BIGINT, primaryKey: true, autoIncrement: true },
      user_id: { type: Sequelize.BIGINT, allowNull: false },
      old_pass_uuid: { type: Sequelize.STRING(255), allowNull: false },
      old_password: { type: Sequelize.STRING(255), allowNull: false },
      created_at: { type: Sequelize.DATE, allowNull: true },
      updated_at: { type: Sequelize.DATE, allowNull: true },
      deleted_at: { type: Sequelize.DATE, allowNull: true },
    })
  },
  async down(queryInterface) {
    await queryInterface.dropTable('old_pass_ms')
  }
}