# Express Ecommerce Project

## Stack
- **Backend**: Node.js + Express 5, Sequelize ORM, PostgreSQL, JWT auth, Multer (memoryStorage)
- **Frontend**: Vue 3 + Quasar Framework, Vue Router, Axios
- **Admin Panel**: Quasar/Vue (admin-panel terpisah)
- **Auth**: JWT — token disimpan di `localStorage` dengan prefix dari `process.env.SESSION_PREFIX`

## Struktur Project (Real Folder)
```
ExpressEcommerce/
├── Express-app/                # Backend REST API
│   ├── src/
│   │   ├── app.js              # Entry point, setup express + cors
│   │   ├── config/
│   │   │   ├── config.js       # Sequelize CLI config (baca dari .env)
│   │   │   └── database.js     # Sequelize instance
│   │   ├── controllers/
│   │   │   ├── Auth.js
│   │   │   ├── User/UserController.js
│   │   │   ├── Product/CategoryController.js
│   │   │   ├── Product/ProductController.js
│   │   │   ├── Image/ImageController.js
│   │   │   ├── Profile/ProfileController.js
│   │   │   └── Transaction/
│   │   │       ├── CartController.js
│   │   │       ├── CheckoutController.js
│   │   │       └── OrderController.js
│   │   ├── middlewares/
│   │   │   └── authMiddleware.js
│   │   ├── models/
│   │   │   ├── User/
│   │   │   │   ├── UserModel.js
│   │   │   │   ├── RoleModel.js
│   │   │   │   └── AddressModel.js
│   │   │   ├── Product/
│   │   │   │   ├── ProductModel.js
│   │   │   │   ├── CategoryModel.js
│   │   │   │   └── ProductImageModel.js
│   │   │   └── Transaction/
│   │   │       ├── CartModel.js
│   │   │       ├── OrderModel.js
│   │   │       ├── OrderDetailModel.js
│   │   │       └── PaymentVerificationModel.js
│   │   ├── routes/
│   │   │   └── Routes.js
│   │   ├── migrations/
│   │   ├── seeders/
│   │   └── utils/              # (optional) Helper/util functions
│   ├── uploads/
│   │   ├── product/
│   │   └── payment/
│   └── .env
│
├── ecommerce-frontend/         # Frontend Quasar/Vue (Customer)
│   ├── src/
│   │   ├── boot/axios.js
│   │   ├── layouts/
│   │   │   ├── CustomerLayout.vue
│   │   │   ├── NonAuthLayout.vue
│   │   │   └── BaseLayout.vue
│   │   ├── pages/
│   │   │   ├── customer/
│   │   │   ├── product/
│   │   │   └── profile/
│   │   ├── router/
│   │   │   ├── index.js
│   │   │   └── routes.js
│   │   ├── stores/
│   │   └── assets/
│   ├── public/
│   └── package.json
│
├── admin-panel/                # Admin Panel Quasar/Vue (Terpisah)
│   ├── src/
│   │   ├── boot/axios.js
│   │   ├── layouts/
│   │   │   ├── AuthLayout.vue
│   │   │   ├── NonAuthLayout.vue
│   │   │   └── BaseLayout.vue
│   │   ├── pages/
│   │   │   ├── admin/
│   │   │   ├── product/
│   │   │   │   └── image/
│   │   │   ├── product/category/
│   │   │   └── profile/
│   │   ├── router/
│   │   │   ├── index.js
│   │   │   └── routes.js
│   │   ├── stores/
│   │   └── assets/
│   ├── public/
│   └── package.json
│
├── postman/                    # Kumpulan collection & environment Postman
│   └── ...
│
├── .agent/                     # Dokumentasi agent custom (AI, reviewer, dsb)
│   └── ...
│
├── copilot-instructions.md     # INSTRUKSI UTAMA (update & rapikan)
├── README.md
└── logbook-YYYY-MM-DD.md       # Logbook harian (opsional)
```

## Catatan Penting
- Semua file backend pakai CommonJS (`require`/`module.exports`)
- UUID sebagai public ID di semua endpoint
- Semua error async pakai try/catch
- Response format konsisten: `{ message: '...' }`, `{ data: ... }`, `{ messages: { field: '...' } }`
- Route params pakai `:uuid` (bukan `:id`)
- File upload pakai multer memoryStorage
- Semua route dilindungi auth middleware kecuali endpoint public
- Frontend & Admin Panel: Axios auto-unwrapped, error handling sesuai konvensi

## Contoh Response
```json
// Sukses
{ "message": "Produk berhasil ditambah" }
{ "data": { ... } }

// Error validasi
{ "messages": { "field": "Pesan error" } }

// Error umum
{ "message": "Internal server error" }
```

## Tips Debugging
- Cek log backend di terminal tempat menjalankan Express
- Cek log webhook di dashboard Midtrans (menu Transactions > klik transaksi > Notification Log)
- Gunakan console.log di setiap step penting

## Best Practice
- Pisahkan controller per domain
- Jangan commit file .env ke repo publik
- Dokumentasi endpoint dan struktur folder di copilot-instructions.md
- Pisahkan frontend customer dan admin panel jika berbeda role/UX

---

*Struktur dan instruksi ini sudah disesuaikan dengan struktur folder real project kamu, termasuk admin panel terpisah.*
