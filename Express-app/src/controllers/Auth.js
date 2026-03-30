const jwt = require('jsonwebtoken')
const bcrypt = require('bcrypt')
const User = require('../models/User/UserModel')
const Role = require('../models/User/RoleModel')

const login = async (req, res) => {
  try {
    const { email, password } = req.body

    const errors = {}
    if (!email) errors.email = 'Email is required'
    if (!password) errors.password = 'Password is required'

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    const user = await User.getDetailEmailData(email)
    if (!user) {
      return res.status(400).json({ messages: { password: 'Email or password not found' } })
    }

    const isMatch = await bcrypt.compare(password, user.user_password)
    if (!isMatch) {
      return res.status(400).json({ messages: { password: 'Email or password not found' } })
    }

    const role = await Role.findByPk(user.role_id)
    const roleCode = role ? role.role_code : 'M'

    const token = jwt.sign(
      {
        id: user.user_uuid,
        role: roleCode,
        iat: Math.floor(Date.now() / 1000)
      },
      process.env.JWT_KEY,
      { algorithm: 'HS256' }
    )

    return res.status(200).json({
      message: 'Login successful',
      token: token,
      data: {
        token: token,
        role_code: roleCode,
      }
    })
  } catch (error) {
    console.log('Login error:', error)
    return res.status(500).json({ message: error.message })
  }
}

const register = async (req, res) => {
  try {
    const { userName, userEmail, userPassword, passwordConfirmation, userPhonenumber } = req.body

    const errors = {}
    if (!userName) errors.userName = 'Name is required'
    if (!userEmail) errors.userEmail = 'Email is required'
    if (!userPassword) errors.userPassword = 'Password is required'
    if (!passwordConfirmation) errors.passwordConfirmation = 'Password confirmation is required'
    if (userPassword !== passwordConfirmation) errors.passwordConfirmation = 'Password confirmation does not match'
    if (!userPhonenumber) errors.userPhonenumber = 'Phone number is required'

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    const role = await Role.getDetailCodeData('M')
    if (!role) {
      return res.status(404).json({ message: 'Role Member not found' })
    }

    await User.insertData(
      role.role_id,
      userName,
      userEmail,
      userPassword,
      userPhonenumber
    )

    return res.status(201).json({
      message: 'Registration successful! You can now login.'
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { login, register }