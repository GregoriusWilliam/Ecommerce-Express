# Express Ecommerce Project

## Stack
- **Backend**: Node.js + Express 5, Sequelize ORM, PostgreSQL, JWT auth, Multer (memoryStorage)
- **Frontend**: Vue 3 + Quasar Framework, Vue Router, Axios
- **Auth**: JWT — token disimpan di `localStorage` dengan prefix dari `process.env.SESSION_PREFIX`

## Struktur Project
```
ExpressEcommerce/
  Express-app/              # Backend REST API
    src/
      app.js                # Entry point, setup express + cors
      config/
        config.js           # Sequelize CLI config (baca dari .env)
        database.js         # Sequelize instance
      controllers/
        Auth.js             # login, register
        User/UserController.js
        Product/
          CategoryController.js
          ProductController.js
        Image/ImageController.js
        Profile/ProfileController.js
        Transaction/
          CartController.js
          CheckoutController.js
          OrderController.js
      middlewares/
        authMiddleware.js   # Verifikasi JWT, set req.user_uuid
      models/
        User/   (UserModel, RoleModel, AddressModel)
        Product/ (ProductModel, CategoryModel, ProductImageModel)
        Transaction/ (CartModel, OrderModel, OrderDetailModel, PaymentVerificationModel)
      routes/
        Routes.js           # Semua route didefinisikan di sini
      migrations/
      seeders/
    uploads/
      product/              # File gambar produk
      payment/              # Bukti pembayaran
  ecommerce-frontend/       # Frontend Quasar/Vue
    src/
      boot/axios.js         # Axios instance + interceptor
      layouts/
        AuthLayout.vue      # Layout admin (dengan sidebar)
        CustomerLayout.vue  # Layout customer (dengan navbar)
        NonAuthLayout.vue   # Layout tanpa auth (login/register)
      pages/
        admin/              # Halaman admin
        customer/           # Halaman customer
        product/            # Halaman manajemen produk (admin)
        profile/            # Halaman profil (shared admin & customer)
      router/routes.js      # Definisi semua route frontend
```

## Menjalankan Project

**Backend:**
```bash
npm run dev     # development (nodemon)
npm start       # production
```

**Docker:**
```bash
docker-compose up -d          # Start semua service
docker-compose up -d --build  # Rebuild lalu start
```
Port: app → `localhost:3001`, DB → `localhost:5433`

**Database:**
```bash
npx sequelize-cli db:migrate    # Jalankan migration
npx sequelize-cli db:seed:all   # Jalankan seeder
```

**Environment variables (`.env`):**
```
DB_NAME, DB_USER, DB_PASSWORD, DB_HOST, DB_PORT
JWT_KEY
PORT
SESSION_PREFIX
```

**Frontend:**
```bash
quasar dev    # development
quasar build  # production build
```

## Konvensi Backend (Express-app)

- Semua file menggunakan CommonJS (`require` / `module.exports`), bukan ES Modules
- Response sukses: `{ message: '...' }` atau `{ data: ... }`
- Response error validasi: `{ messages: { field: 'pesan error' } }` (status 400)
- Response error umum: `{ message: '...' }` (status 500)
- UUID dipakai sebagai public ID di semua endpoint (bukan integer ID)
- Route params selalu menggunakan `:uuid`, bukan `:id`
- File upload menggunakan `multer({ storage: multer.memoryStorage() })` — file tersimpan di `req.file.buffer` atau `req.files[n].buffer`
- File ditulis ke disk via `fs.writeFileSync(filePath, file.buffer)`
- `User.update()` (bulk update Sequelize) **tidak memicu hooks `beforeUpdate`** — selalu hash password eksplisit dengan `bcrypt.hash()` sebelum `update()`
- `req.user_uuid` — UUID user yang login, di-set oleh `authMiddleware` dari JWT payload (`decoded.id`)
- Semua route dilindungi `auth` middleware, **kecuali**: `/register`, `/login`, dan `/product/image/load-image/:uuid`
- Database transaction Sequelize dipakai saat insert ke beberapa tabel sekaligus (checkout)
- `upload.none()` → form tanpa file, `upload.single()` → 1 file (`req.file`), `upload.array()` / `upload.any()` → multiple file (`req.files`)

## Konvensi Frontend (ecommerce-frontend)

- Axios sudah dikonfigurasi di `src/boot/axios.js` dengan interceptor yang **otomatis unwrap `response.data`**
  - `response` di `.then()` sudah berisi isi body langsung, **JANGAN tambah `.data` lagi**
  - Benar: `response.data`, `response.totalData`, `response.message`
  - Salah: `response.data.data`, `response.data.totalData`
- Error di `.catch()` sudah berisi body error langsung: gunakan `error.messages` bukan `error.response?.data?.messages`
- Token dan role disimpan di localStorage: `localStorage.getItem(prefix + 'token')` dan `localStorage.getItem(prefix + 'role')`
- Role admin = `'A'`, role member/customer = `'M'`
- Format currency menggunakan `v-money3` dengan opsi: prefix `Rp `, thousands `.`, decimal `,`, precision `0`
- Komponen UI menggunakan Quasar: `q-input`, `q-select`, `q-btn`, `q-table`, dll
- `q-select` untuk dropdown pakai `emit-value` + `map-options` dengan `:options="[{ value, label }]"`
- Di template Vue 3, ref sudah auto-unwrap — gunakan `pagination` bukan `pagination.value` di dalam `<template>`

## Roles
| Kode | Role |
|------|------|
| `A`  | Admin |
| `M`  | Member/Customer |

## Route Backend Lengkap

```
# Auth (public)
POST   /register
POST   /login

# User (admin only)
GET    /user
POST   /user/insert
GET    /user/detail-update/:uuid
PUT    /user/update/:uuid
DELETE /user/delete/:uuid

# Product Category
GET    /product-category
GET    /product-category/sortable-data
GET    /product-category/select
GET    /product-category/detail-update/:uuid
POST   /product-category/insert
PUT    /product-category/update/:uuid
DELETE /product-category/delete/:uuid
PUT    /product-category/update-sortable

# Product
GET    /product
GET    /product/customer            (?page, rowsPerPage, sortBy, descending, filter, category)
GET    /product/detail-update/:uuid
GET    /product/purchase-detail/:uuid
POST   /product/insert
PUT    /product/update/:uuid
DELETE /product/delete/:uuid

# Product Image
GET    /product/image/load-image/:uuid   (PUBLIC — no auth)
GET    /product/image/customer/:uuid
GET    /product/image/sortable-data/:uuid
GET    /product/image/detail-update/:uuid
POST   /product/image/insert/:uuid       (field: image[])
POST   /product/image/update/:uuid       (field: image)
DELETE /product/image/delete/:uuid
PUT    /product/image/update-sortable
GET    /product/image/:uuid

# Cart
GET    /cart
POST   /cart/insert
PUT    /cart/update-qty/:uuid
DELETE /cart/delete/:uuid

# Profile
GET    /profile/detail-update
PUT    /profile/update
PUT    /profile/change-password

# Checkout
POST   /checkout/process

# Order
GET    /order/history
GET    /order/load-image/:uuid
POST   /order/update-status
```

## Route Frontend Lengkap

```
# Non-Auth (NonAuthLayout)
/                     Login Page
/                     Register Page

# Customer (CustomerLayout — role M)
/                     Customer Page (HomePage)
/product-purchase/:id purchase Page (ProductViewPage)
/cart-page            Cart Page
/checkout-page        Checkout Page
/history-page         History Page
/customer-profile     Customer Profile Update Page
/customer-change-password  Customer Change Password Page

# Admin (AuthLayout — role A)
/admin                Admin Page
/admin/insert         Insert Admin Page
/admin/update/:id     User Update Page
/product-category     Product Category Page
/product-category/Sortable  Product Category Sortable Page
/product-page         Product Page
/product-insert-page  Product Insert Page
/product/update/:id   Product Update Page
/product/image/:id    Product Image Page
/product/insert/:id   Product Image Insert Page
/product/image/sortable/:id  Product Image Sortable Page
/product/Update/:id/:productId  Product Image Update Page
/insert-category      Category Insert Page
/category/update/:id  Category Update Page
/Profile-Update       Profile Update Page
/change-password      Change Password Page
/Manage-Order         Manage Order Page
```
