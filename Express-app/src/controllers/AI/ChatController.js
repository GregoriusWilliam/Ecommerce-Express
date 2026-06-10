const { chat } = require('../../utils/gemini')

const aiChat = async (req, res) => {
  try {
    console.log('req.user:', req.user)
    console.log('req.body:', req.body)
    const message = req.body?.message

    if (!message) {
      return res.status(400).json({ message: 'Message is required' })
    }

    const userId = req.user?.id
    const reply = await chat(message, userId)

    res.json({ reply })
  } catch (error) {
    console.error('AI chat error:', error)
    res.status(500).json({ message: error.message })
  }
}

module.exports = { aiChat }