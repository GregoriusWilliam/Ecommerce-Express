const { DataTypes } = require('sequelize')
const sequelize = require('../../config/database')
const { v4: uuidv4 } = require('uuid')
const bcrypt = require('bcrypt')
const Role = require('./RoleModel')

const User = sequelize.define('User', {
  user_id: {
    type: DataTypes.BIGINT,
    primaryKey: true,
    autoIncrement: true,
  },
  role_id: {
    type: DataTypes.BIGINT,
    defaultValue: 1,
  },
  user_uuid: {
    type: DataTypes.STRING(36),
    defaultValue: () => uuidv4(),
    allowNull: false,
  },
  user_name: {
    type: DataTypes.STRING(255),
    allowNull: false,
  },
  user_email: {
    type: DataTypes.STRING(255),
    allowNull: false,
    unique: true,
  },
  user_password: {
    type: DataTypes.STRING(255),
    allowNull: false,
  },
  user_phonenumber: {
    type: DataTypes.STRING(20),
    allowNull: false,
  },
  otp: {
    type: DataTypes.STRING(10),
    allowNull: true,
  },
  otp_expiry: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  deleted_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'users',
  timestamps: true,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  paranoid: true,
  deletedAt: 'deleted_at',
})

// Hooks
User.beforeCreate(async (user) => {
  user.user_password = await bcrypt.hash(user.user_password, 10)
})

User.beforeUpdate(async (user) => {
  if (user.changed('user_password')) {
    user.user_password = await bcrypt.hash(user.user_password, 10)
  }
})

User.belongsTo(Role, { foreignKey: 'role_id', as: 'Role' })

// getData
User.getData = async () => {
  return await User.findAll({ include: [{ model: Role, as: 'Role', attributes: ['role_code', 'role_title'] }] })
}

// convertData
User.convertData = (data) => {
  return data.map(user => ({
    id: user.user_uuid,
    name: user.user_name,
    email: user.user_email,
    role_id: user.role_id,
    role_code: user.Role?.role_code || null,
    role_title: user.Role?.role_title || null,
    phone_number: user.user_phonenumber,
  }))
}

// getDetailUuidData
User.getDetailUuidData = async (uuid) => {
  const result = await User.findOne({ where: { user_uuid: uuid } })
  return result || null
}

// getDetailEmailData
User.getDetailEmailData = async (email) => {
  const result = await User.findOne({ where: { user_email: email } })
  return result || null
}

// getDetailEmailOtherData
User.getDetailEmailOtherData = async (id, email) => {
  const { Op } = require('sequelize')
  const result = await User.findOne({
    where: {
      user_id: { [Op.ne]: id },
      user_email: email
    }
  })
  return result || null
}

// convertDetailUpdateProfileData
User.convertDetailUpdateProfileData = (data) => {
  return {
    email: data.user_email,
    name: data.user_name,
  }
}

// insertData
User.insertData = async (role_id, name, email, password, phonenumber) => {
  return await User.create({
    role_id,
    user_name: name,
    user_email: email,
    user_password: password,
    user_phonenumber: phonenumber,
  })
}

// getUserDataByUid
User.getUserDataByUid = async (uid) => {
  const result = await User.findOne({ where: { user_uuid: uid } })
  return result || null
}

// updateData
User.updateData = async (user_id, name, email, role_id) => {
  return await User.update({
    user_name: name,
    user_email: email,
    role_id: role_id,
  }, {
    where: { user_id }
  })
}

// updateProfileData
User.updateProfileData = async (id, email, name) => {
  return await User.update({
    user_email: email,
    user_name: name,
  }, {
    where: { user_id: id }
  })
}

// updatePasswordData
User.updatePasswordData = async (user_id, user_password) => {
  const hashedPassword = await bcrypt.hash(user_password, 10)
  return await User.update({
    user_password: hashedPassword,
  }, {
    where: { user_id }
  })
}

// deleteData
User.deleteData = async (user_id) => {
  return await User.destroy({ where: { user_id } })
}

// getDetailEmailPhoneData — verify identity for forgot password
User.getDetailEmailPhoneData = async (email, phone) => {
  const result = await User.findOne({ where: { user_email: email, user_phonenumber: phone } })
  return result || null
}

// getMaskedPhoneByEmail — check email exists, return partial phone hint
User.getMaskedPhoneByEmail = async (email) => {
  const result = await User.findOne({ where: { user_email: email }, attributes: ['user_phonenumber'] })
  if (!result) return null
  const phone = result.user_phonenumber
  const masked = phone.slice(0, 3) + '*'.repeat(Math.max(0, phone.length - 5)) + phone.slice(-2)
  return masked
}

// getAll (exclude sensitive fields)
User.getAll = async () => {
  return await User.findAll({
    attributes: { exclude: ['user_id', 'user_password'] }
  })
}

// getByUuid
User.getByUuid = async (uuid) => {
  return await User.findOne({
    where: { user_uuid: uuid },
    attributes: { exclude: ['user_id', 'user_password'] }
  })
}

// getByEmail
User.getByEmail = async (email) => {
  return await User.findOne({ where: { user_email: email } })
}

// createUser
User.createUser = async (data) => {
  return await User.create(data)
}

// updateByUuid
User.updateByUuid = async (uuid, data) => {
  return await User.update(data, { where: { user_uuid: uuid } })
}

// deleteByUuid
User.deleteByUuid = async (uuid) => {
  return await User.destroy({ where: { user_uuid: uuid } })
}

module.exports = User