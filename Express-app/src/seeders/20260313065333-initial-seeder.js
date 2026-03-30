'use strict'
const { v4: uuidv4 } = require('uuid')
const bcrypt = require('bcrypt')

module.exports = {
  async up(queryInterface) {
    // Seed roles
    await queryInterface.bulkInsert('roles', [
      {
        role_uuid: uuidv4(),
        role_title: 'Administrator',
        role_code: 'A',
        created_at: new Date(),
        updated_at: new Date(),
      },
      {
        role_uuid: uuidv4(),
        role_title: 'Member',
        role_code: 'M',
        created_at: new Date(),
        updated_at: new Date(),
      },
    ])

    const roles = await queryInterface.sequelize.query(
      `SELECT role_id FROM roles WHERE role_code = 'A' LIMIT 1`,
      { type: queryInterface.sequelize.QueryTypes.SELECT }
    )
    const roleId = roles[0].role_id

    await queryInterface.bulkInsert('users', [
      {
        role_id: roleId,
        user_uuid: uuidv4(),
        user_name: 'admin',
        user_email: 'admin@gmail.com',
        user_password: await bcrypt.hash('admin', 10),
        user_phonenumber: '08123456789',
        created_at: new Date(),
        updated_at: new Date(),
      }
    ])
  },

  async down(queryInterface) {
    await queryInterface.bulkDelete('users', null, {})
    await queryInterface.bulkDelete('roles', null, {})
  }
}