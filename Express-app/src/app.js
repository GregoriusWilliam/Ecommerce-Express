require('dotenv').config()
const express = require('express')
const cors = require('cors')

// Hapus import multer dari sini, karena sudah di-handle di routes/Routes.js
const routes = require('./routes/Routes')

const app = express()

app.use(cors())
app.use(express.json())
app.use(express.urlencoded({ extended: true }))

// HAPUS SEMUA app.use multer di bawah ini:
// - uploadImages
// - uploadPayment

// Langsung panggil routes utama kamu
app.use('/', routes)

const PORT = process.env.PORT || 3000

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`)
})