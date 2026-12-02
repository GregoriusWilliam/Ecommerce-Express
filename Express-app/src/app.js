require('dotenv').config()
const express = require('express')
const cors = require('cors')
const helmet = require('helmet')
// Hapus import multer dari sini, karena sudah di-handle di routes/Routes.js
const routes = require('./routes/Routes')

const app = express()

// Helmet: aktifkan semua security headers, taruh paling atas
app.use(helmet())

// Konfigurasi CORS dinamis sesuai environment
const NODE_ENV = process.env.NODE_ENV || 'development'
let allowedOrigins = []
if (NODE_ENV === 'production') {
  if (process.env.CORS_ORIGIN_PROD) {
    allowedOrigins = process.env.CORS_ORIGIN_PROD.split(',').map(o => o.trim())
  }
} else {
  allowedOrigins = [
    'http://localhost:9000', // customer frontend lama
    'http://localhost:9001', // admin panel lama
    'http://localhost:8080', // customer frontend baru
    'http://localhost:8081'  // admin panel baru
  ]
}

app.use(cors({
  origin: function(origin, callback) {
    // Allow requests with no origin (like mobile apps, curl, etc.)
    if (!origin) return callback(null, true)
    if (allowedOrigins.includes(origin)) {
      return callback(null, true)
    } else {
      return callback(new Error('Not allowed by CORS'), false)
    }
  },
  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization'],
  credentials: true
}))

app.use(express.json())
app.use(express.urlencoded({ extended: true }))

// Health check — dipakai Render untuk cek service hidup
app.get('/health', (req, res) => res.json({ status: 'ok' }))

// Langsung panggil routes utama kamu
app.use('/', routes)

module.exports = app

if (require.main === module) {
  const PORT = process.env.PORT || 3000
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`)
  })
}