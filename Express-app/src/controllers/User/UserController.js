const { z } = require('zod')
const User = require('../../models/User/UserModel')
const Role = require('../../models/User/RoleModel')

const createUserSchema = z.object({
  userName: z.string().min(1, 'Name is required'),
  userEmail: z.string().min(1, 'Email is required').email('Invalid email format'),
  userPassword: z.string().min(6, 'Password must be at least 6 characters'),
  passwordConfirmation: z.string().min(1, 'Password confirmation is required'),
  userPhonenumber: z
    .string()
    .min(1, 'Phone number is required')
    .regex(/^\d+$/, 'Phone number must contain digits only')
    .min(9, 'Phone number must be at least 9 digits')
    .max(15, 'Phone number must not exceed 15 digits')
}).refine((data) => data.userPassword === data.passwordConfirmation, {
  message: 'Password confirmation does not match',
  path: ['passwordConfirmation']
})

const getUsers = async (req, res) => {
  try {
    return res.status(200).json({ data: User.convertData(await User.getData()) })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const getUserByUuid = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.params.uuid)
    if (!user) return res.status(404).json({ message: 'User Data Not Found' })

    return res.status(200).json({
      data: {
        email: user.user_email,
        name: user.user_name,
        role_id: user.role_id
      }
    })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const createUser = async (req, res) => {
  try {
    const result = createUserSchema.safeParse(req.body)

    if (!result.success) {
      const errors = {}
      result.error.issues.forEach((err) => {
        errors[err.path[0]] = err.message
      })
      return res.status(400).json({ messages: errors })
    }

    const { userName, userEmail, userPassword, userPhonenumber } = result.data

    const role = await Role.getDetailCodeData('A')
    if (!role) return res.status(404).json({ message: 'Role not found' })

    await User.insertData(role.role_id, userName, userEmail, userPassword, userPhonenumber)

    return res.status(201).json({ message: 'User created successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const updateUser = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.params.uuid)
    if (!user) return res.status(404).json({ message: 'User not found' })

    const { userName, userEmail, roleId } = req.body

    const errors = {}
    if (!userName) errors.userName = 'Name is required'
    if (!userEmail) errors.userEmail = 'Email is required'

    if (Object.keys(errors).length > 0) return res.status(400).json({ messages: errors })

    await User.updateData(user.user_id, userName, userEmail, roleId)

    return res.status(200).json({ message: 'User updated successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

const deleteUser = async (req, res) => {
  try {
    const user = await User.getUserDataByUid(req.params.uuid)
    if (!user) return res.status(404).json({ message: 'User not found' })

    await User.deleteData(user.user_id)
    return res.status(200).json({ message: 'User deleted successfully' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { getUsers, getUserByUuid, createUser, updateUser, deleteUser }