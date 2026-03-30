const User = require('../../models/User/UserModel')
const bcrypt = require('bcrypt')

const detailUpdate = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.user_uuid)
    if (!user) return res.status(404).json({ message: 'Profile not found' })

    return res.status(200).json({
      data: User.convertDetailUpdateProfileData(user)
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const update = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.user_uuid)
    if (!user) return res.status(404).json({ message: 'Profile not found' })

    const { email, name } = req.body

    const errors = {}
    if (!email) errors.email = 'Email is required'
    if (!name) errors.name = 'Name is required'

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    if (user.user_email !== email) {
      const existingEmail = await User.getDetailEmailOtherData(user.user_id, email)
      if (existingEmail) {
        return res.status(400).json({ messages: { email: 'Email already in use' } })
      }
    }

    await User.updateProfileData(user.user_id, email, name)

    return res.status(200).json({ message: 'Update successful' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const changePassword = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.user_uuid)
    if (!user) return res.status(404).json({ message: 'Profile not found' })

    const { oldPassword, password, passwordConfirmation } = req.body

    const errors = {}
    if (!oldPassword) errors.oldPassword = 'Old password is required'
    if (!password) errors.password = 'Password is required'
    if (!passwordConfirmation) errors.passwordConfirmation = 'Password confirmation is required'
    if (password !== passwordConfirmation) errors.passwordConfirmation = 'Password confirmation does not match'

    if (Object.keys(errors).length > 0) {
      return res.status(400).json({ messages: errors })
    }

    const isMatch = await bcrypt.compare(oldPassword, user.user_password)
    if (!isMatch) {
      return res.status(400).json({ messages: { oldPassword: 'Old password is incorrect' } })
    }

    await User.updatePasswordData(user.user_id, password)

    return res.status(200).json({ message: 'Password changed successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { detailUpdate, update, changePassword }