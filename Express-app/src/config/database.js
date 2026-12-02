const { Sequelize } = require('sequelize')
const pg = require('pg')
require('dotenv').config()

const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASSWORD,
  {
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    dialect: 'postgres',
    dialectModule: pg,
    logging: false,
    // Supabase/managed Postgres mewajibkan SSL di produksi
    ...(process.env.NODE_ENV === 'production' && {
      dialectOptions: {
        ssl: { require: true, rejectUnauthorized: false }
      }
    }),
    // Connection pooling — reuse koneksi, bukan bikin baru tiap request
    pool: {
      max: 10,         
      min: 0,           // min 0 (tidak ada koneksi idle saat startup)
      acquire: 30000,   // max 30 detik tunggu dapat koneksi
      idle: 10000       // tutup koneksi yang idle lebih dari 10 detik
    }
  }
)

module.exports = sequelize