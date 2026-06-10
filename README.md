# ExpressEcommerce

Full-stack e-commerce application built with **Express.js** (REST API) + **Quasar Framework / Vue 3** (frontend), backed by **PostgreSQL**.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Node.js, Express 5, Sequelize ORM |
| Frontend | Quasar 2 (Vue 3), Vite, Pinia, Axios |
| Database | PostgreSQL 15 |
| Auth | JWT (jsonwebtoken) + bcrypt |
| Container | Docker + Docker Compose |

---

## Prerequisites

Make sure the following are installed:

- [Node.js](https://nodejs.org/) v20 or higher
- [npm](https://www.npmjs.com/) v6.13.4+
- [PostgreSQL 15](https://www.postgresql.org/) **OR** [Docker](https://www.docker.com/) (if using Docker)
- [Quasar CLI](https://quasar.dev/start/quasar-cli) — install once globally:

```bash
npm install -g @quasar/cli
```

---

## Project Structure

```
ExpressEcommerce/
├── Express-app/            # Backend — Node.js REST API
│   ├── src/
│   │   ├── app.js          # Entry point
│   │   ├── config/         # DB & Sequelize config
│   │   ├── controllers/    # Business logic (Auth, Product, Cart, Order…)
│   │   ├── middlewares/    # JWT auth middleware
│   │   ├── migrations/     # Sequelize DB migrations
│   │   ├── models/         # Sequelize models
│   │   ├── routes/         # Express router
│   │   └── seeders/        # Initial seed data
│   ├── uploads/            # Uploaded files (product images, payment proofs)
│   ├── docker-compose.yml
│   ├── Dockerfile
│   └── package.json
│
└── ecommerce-frontend/     # Frontend — Quasar (Vue 3) SPA
    ├── src/
    │   ├── boot/           # Axios instance setup
    │   ├── components/
    │   ├── layouts/        # MainLayout, AuthLayout, CustomerLayout…
    │   ├── pages/          # Page components per role (admin, customer, product)
    │   ├── router/         # Vue Router (routes.js)
    │   └── stores/         # Pinia stores
    └── package.json
```

---

## Local Setup (without Docker)

### 1. Clone the repository

```bash
git clone <repo-url>
cd ExpressEcommerce
```

### 2. Setup the backend

```bash
cd Express-app
npm install
```

Create a `.env` file in `Express-app/`:

```env
PORT=3000

DB_HOST=localhost
DB_PORT=5432
DB_NAME=ecommerce_db
DB_USER=postgres
DB_PASSWORD=your_password

JWT_KEY=your_super_secret_jwt_key
```

Run database migrations and seed initial data:

```bash
# Run all migrations (creates all tables)
npx sequelize-cli db:migrate

# Seed the database (creates admin user and roles)
npx sequelize-cli db:seed:all
```

Start the backend dev server:

```bash
npm run dev
```

The API will be available at **http://localhost:3000**.

---

### 3. Setup the frontend

Open a new terminal:

```bash
cd ecommerce-frontend
npm install
```

The frontend is pre-configured to point to `http://localhost:3000` in development. No `.env` file is needed for local dev — the API URL is set in `quasar.config.js`.

Start the frontend dev server:

```bash
npm run dev
# or: quasar dev
```

The app will open at **http://localhost:9000**.

---

## Local Setup (with Docker)

### 1. Create `.env` in `Express-app/`

```env
DB_NAME=ecommerce_db
DB_USER=postgres
DB_PASSWORD=your_password
JWT_KEY=your_super_secret_jwt_key
```

### 2. Start the services

```bash
cd Express-app
docker compose up -d
```

This starts:
- **PostgreSQL** on `localhost:5433` (host port)
- **Express API** on `localhost:3001`

### 3. Run migrations & seed (first time only)

```bash
docker exec -it express-app npx sequelize-cli db:migrate
docker exec -it express-app npx sequelize-cli db:seed:all
```

### 4. Start the frontend

```bash
cd ../ecommerce-frontend
npm install
```

Update `quasar.config.js` to point to the Docker port:

```js
env: {
  API: ctx.dev ? 'http://localhost:3001' : 'https://api.example.com',
  ...
}
```

```bash
npm run dev
```

---

## Default Accounts (after seeding)

| Role | Email | Password |
|---|---|---|
| Administrator | admin@gmail.com | admin |

> New customers can self-register from the Register page.

---

## API Overview

All protected routes require `Authorization: Bearer <token>` header.

| Group | Example Endpoints |
|---|---|
| Auth | `POST /login`, `POST /register` |
| Users | `GET /user`, `POST /user/insert`, `PUT /user/update/:uuid` |
| Product Categories | `GET /product-category`, `POST /product-category/insert` |
| Products | `GET /product`, `POST /product/insert`, `PUT /product/update/:uuid` |
| Product Images | `POST /product/image/insert/:uuid`, `GET /product/image/load-image/:uuid` |
| Cart | `GET /cart`, `POST /cart/insert`, `DELETE /cart/delete/:uuid` |
| Profile | `GET /profile/detail-update`, `PUT /profile/update`, `PUT /profile/change-password` |
| Checkout | `POST /checkout/process` |
| Orders | `GET /order/history`, `GET /order/admin`, `POST /order/update-status` |

---

## Available Scripts

### Backend (`Express-app/`)

| Command | Description |
|---|---|
| `npm run dev` | Start with nodemon (auto-reload) |
| `npm start` | Start in production mode |
| `npx sequelize-cli db:migrate` | Run all pending migrations |
| `npx sequelize-cli db:migrate:undo:all` | Rollback all migrations |
| `npx sequelize-cli db:seed:all` | Run all seeders |
| `npx sequelize-cli db:seed:undo:all` | Undo all seeders |

### Frontend (`ecommerce-frontend/`)

| Command | Description |
|---|---|
| `npm run dev` | Start dev server (http://localhost:9000) |
| `npm run build` | Build for production |
| `npm run lint` | Run ESLint |
| `npm run format` | Format code with Prettier |

---

## Troubleshooting

**`sequelize-cli` not found**
Install it globally or prefix with `npx`:
```bash
npm install -g sequelize-cli
```

**Cannot connect to database**
- Check that PostgreSQL is running and the `.env` values match your setup.
- For Docker: make sure the container is up with `docker compose ps`.

**Frontend shows blank/API errors**
- Confirm the backend is running on the port configured in `quasar.config.js` (`API` env variable).
- Check the browser console for CORS or 401 errors.

**Port conflicts (Docker)**
The Docker Compose maps the app to port `3001` and the DB to `5433` on the host to avoid conflicts with local services. Adjust in `docker-compose.yml` if needed.
