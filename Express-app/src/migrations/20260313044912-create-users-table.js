'use strict'

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('users', {
      user_id: {
        type: Sequelize.BIGINT,
        primaryKey: true,
        autoIncrement: true,
        unsigned: true,
      },
      role_id: {
        type: Sequelize.BIGINT,
        defaultValue: 1,
        unsigned: true,
      },
      user_uuid: {
        type: Sequelize.STRING(36),
      },
      user_name: {
        type: Sequelize.STRING(255),
      },
      user_email: {
        type: Sequelize.STRING(255),
      },
      user_password: {
        type: Sequelize.STRING(255),
      },
      user_phonenumber: {
        type: Sequelize.STRING(20),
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
    await queryInterface.dropTable('users')
  }
}