const { z } = require('zod')
const jwt = require('jsonwebtoken')
const bcrypt = require('bcrypt')
const User = require('../models/User/UserModel')
const Role = require('../models/User/RoleModel')

const registerSchema = z.object({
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
    const result = registerSchema.safeParse(req.body)

    if (!result.success) {
      const errors = {}
      result.error.issues.forEach((err) => {
        errors[err.path[0]] = err.message
      })
      return res.status(400).json({ messages: errors })
    }

    const { userName, userEmail, userPassword, userPhonenumber } = result.data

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


const { sendResetPasswordOTP } = require('./Notification/MailController')

// ── Request OTP for reset password ──────────────
async function requestResetOTP(req, res) {
  try {
    const { email } = req.body
    if (!email) return res.status(400).json({ messages: { email: 'Email is required' } })

    const user = await User.getDetailEmailData(email)
    if (!user) return res.status(400).json({ messages: { email: 'Email not found' } })

    // Generate 6 digit OTP
    const otp = Math.floor(100000 + Math.random() * 900000).toString()
    const expiry = new Date(Date.now() + 10 * 60 * 1000) // 10 menit

    await user.update({ otp, otp_expiry: expiry })
    await sendResetPasswordOTP(user, otp)

    return res.status(200).json({ message: 'OTP sent to your email' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

// ── Verify OTP and reset password ──────────────
async function verifyResetOTP(req, res) {
  try {
    const { email, otp, password, passwordConfirmation } = req.body
    if (!email || !otp || !password || !passwordConfirmation) {
      return res.status(400).json({ messages: { password: 'All fields are required' } })
    }
    if (password !== passwordConfirmation) {
      return res.status(400).json({ messages: { passwordConfirmation: 'Password confirmation does not match' } })
    }
    if (password.length < 6) {
      return res.status(400).json({ messages: { password: 'Password must be at least 6 characters' } })
    }

    const user = await User.getDetailEmailData(email)
    if (!user) return res.status(404).json({ message: 'User not found' })

    if (!user.otp || !user.otp_expiry) {
      return res.status(400).json({ messages: { otp: 'No OTP requested. Please request OTP first.' } })
    }
    if (user.otp !== otp) {
      return res.status(400).json({ messages: { otp: 'Invalid OTP' } })
    }
    if (new Date(user.otp_expiry) < new Date()) {
      return res.status(400).json({ messages: { otp: 'OTP expired. Please request a new one.' } })
    }

    await user.update({ user_password: password, otp: null, otp_expiry: null })
    return res.status(200).json({ message: 'Password reset successful. You can now login.' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

module.exports = { login, register, checkEmail, verifyIdentity, resetForgotPassword, requestResetOTP, verifyResetOTP }

// ── Check email exists & return masked phone ──────────────
async function checkEmail(req, res) {
  try {
    const { email } = req.body
    if (!email) return res.status(400).json({ messages: { email: 'Email is required' } })

    const masked = await User.getMaskedPhoneByEmail(email)
    if (!masked) return res.status(400).json({ messages: { email: 'Email not found' } })

    return res.status(200).json({ maskedPhone: masked })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

// ── Verify email + phone, return short-lived reset token ──
async function verifyIdentity(req, res) {
  try {
    const { email, phoneNumber } = req.body
    if (!email || !phoneNumber) {
      return res.status(400).json({ messages: { phoneNumber: 'Email and phone number are required' } })
    }

    const user = await User.getDetailEmailPhoneData(email, phoneNumber)
    if (!user) {
      return res.status(400).json({ messages: { phoneNumber: 'Phone number does not match our records' } })
    }

    const resetToken = jwt.sign(
      { id: user.user_uuid, purpose: 'reset-password' },
      process.env.JWT_KEY,
      { algorithm: 'HS256', expiresIn: '15m' }
    )

    return res.status(200).json({ resetToken })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}

// ── Reset password using reset token ─────────────────────
async function resetForgotPassword(req, res) {
  try {
    const { resetToken, password, passwordConfirmation } = req.body
    if (!resetToken || !password || !passwordConfirmation) {
      return res.status(400).json({ messages: { password: 'All fields are required' } })
    }
    if (password !== passwordConfirmation) {
      return res.status(400).json({ messages: { passwordConfirmation: 'Password confirmation does not match' } })
    }
    if (password.length < 6) {
      return res.status(400).json({ messages: { password: 'Password must be at least 6 characters' } })
    }

    let payload
    try {
      payload = jwt.verify(resetToken, process.env.JWT_KEY)
    } catch {
      return res.status(400).json({ messages: { password: 'Reset link has expired. Please start over.' } })
    }

    if (payload.purpose !== 'reset-password') {
      return res.status(400).json({ messages: { password: 'Invalid reset token' } })
    }

    const user = await User.getDetailUuidData(payload.id)
    if (!user) return res.status(404).json({ message: 'User not found' })

    await User.updatePasswordData(user.user_id, password)
    return res.status(200).json({ message: 'Password reset successful. You can now login.' })
  } catch (error) {
    return res.status(500).json({ message: error.message })
  }
}