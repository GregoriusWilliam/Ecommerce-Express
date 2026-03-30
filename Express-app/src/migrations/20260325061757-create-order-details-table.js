'use strict'
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('payment_verifications', {
      verification_id: { type: Sequelize.BIGINT, primaryKey: true, autoIncrement: true },
      verification_uuid: { type: Sequelize.STRING(36), allowNull: false },
      order_id: { type: Sequelize.INTEGER, allowNull: false },
      payment_proof: { type: Sequelize.STRING(255), allowNull: false },
      payment_status: { type: Sequelize.STRING(50), allowNull: false, defaultValue: 'pending' },
      created_at: { type: Sequelize.DATE, allowNull: false },
      updated_at: { type: Sequelize.DATE, allowNull: false },
      deleted_at: { type: Sequelize.DATE, allowNull: true },
    })
  },
  async down(queryInterface) {
    await queryInterface.dropTable('payment_verifications')
  }
}