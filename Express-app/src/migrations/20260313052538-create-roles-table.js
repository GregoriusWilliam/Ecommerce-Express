'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('roles', {
      role_id: {
        type: Sequelize.BIGINT,
        primaryKey: true,
        autoIncrement: true,
        unsigned: true,
      },
      role_uuid: {
        type: Sequelize.CHAR(100),
      },
      role_title: {
        type: Sequelize.STRING(100),
      },
      role_code: {
        type: Sequelize.STRING(10),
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
    await queryInterface.dropTable('roles')
  }
}