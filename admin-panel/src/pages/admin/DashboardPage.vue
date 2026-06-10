<template>
  <q-page class="dash-page">

    <!-- Header -->
    <section class="page-header">
      <h1 class="page-title">Dashboard</h1>
      <p class="page-sub">Performance Metrics &amp; Store Activity</p>
    </section>

    <!-- Stats Cards -->
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-top">
          <q-icon name="person" size="1.8rem" color="grey-8" />
          <span class="stat-label">Total Users</span>
        </div>
        <div class="stat-value">
          <q-spinner v-if="loading.users" size="1.5rem" color="grey-5" />
          <span v-else>{{ stats.users }}</span>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-top">
          <q-icon name="inventory_2" size="1.8rem" color="grey-8" />
          <span class="stat-label">Total Products</span>
        </div>
        <div class="stat-value">
          <q-spinner v-if="loading.products" size="1.5rem" color="grey-5" />
          <span v-else>{{ stats.products }}</span>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-top">
          <q-icon name="receipt_long" size="1.8rem" color="grey-8" />
          <span class="stat-label">Total Transactions</span>
        </div>
        <div class="stat-value">
          <q-spinner v-if="loading.orders" size="1.5rem" color="grey-5" />
          <span v-else>{{ stats.orders }}</span>
        </div>
      </div>
      <div class="stat-card stat-card--dark">
        <div class="stat-top">
          <q-icon name="query_stats" size="1.8rem" color="grey-5" />
          <span class="stat-label stat-label--light">Total Revenue</span>
        </div>
        <div class="stat-value stat-value--light">
          <q-spinner v-if="loading.orders" size="1.5rem" color="grey-6" />
          <Money3Component v-else v-model="stats.revenue" v-bind="money3Options" readonly class="revenue-display" />
        </div>
        <div class="stat-badge">FROM SUCCESSFUL ORDERS</div>
      </div>
    </div>

    <!-- Recent Transactions -->
    <div class="table-card">
      <div class="table-header">
        <div>
          <h2 class="table-title">Recent Transactions</h2>
          <p class="table-sub">Last {{ recentOrders.length }} Verified Orders</p>
        </div>
        <router-link :to="{ name: 'Manage Order Page' }" class="view-all-link">
          VIEW ALL
          <q-icon name="arrow_forward" size="0.9rem" />
        </router-link>
      </div>

      <div class="table-wrap">
        <table class="dash-table">
          <thead>
            <tr>
              <th>Date</th>
              <th>Customer</th>
              <th>Total Payment</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading.orders">
              <td colspan="4" class="td-center">
                <q-spinner size="2rem" color="grey-5" />
              </td>
            </tr>
            <tr v-for="row in recentOrders" :key="row.id">
              <td class="td-date">{{ formatDate(row.created_at) }}</td>
              <td>
                <div class="customer-cell">
                  <div class="customer-avatar">{{ initials(row.customer_name) }}</div>
                  <span class="customer-name">{{ row.customer_name }}</span>
                </div>
              </td>
              <td>
                <Money3Component v-model="row.total_amount" v-bind="money3Options" readonly class="amount-display" />
              </td>
              <td>
                <span :class="['status-badge', `status-${(row.order_status || '').toLowerCase()}`]">
                  {{ row.order_status }}
                </span>
              </td>
            </tr>
            <tr v-if="!loading.orders && recentOrders.length === 0">
              <td colspan="4" class="td-center">No transactions yet.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- WINDOW FUNCTION: Product Rankings (RANK()) -->
    <div class="table-card" style="margin-top: 32px;">
      <div class="table-header">
        <div>
          <h2 class="table-title">Product Rankings</h2>
          <p class="table-sub">Top {{ productRankings.length }} Best Sellers — RANK() OVER</p>
        </div>
      </div>

      <div class="table-wrap">
        <table class="dash-table">
          <thead>
            <tr>
              <th style="width: 60px;">Rank</th>
              <th>Product</th>
              <th>Category</th>
              <th>Sold</th>
              <th>Revenue</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading.rankings">
              <td colspan="5" class="td-center">
                <q-spinner size="2rem" color="grey-5" />
              </td>
            </tr>
            <template v-else>
              <tr v-for="item in productRankings" :key="item.product_id">
                <td>
                  <span :class="['rank-badge', `rank-${item.rank}`]">#{{ item.rank }}</span>
                </td>
                <td style="font-weight: 700;">{{ item.product_title }}</td>
                <td>{{ item.product_category_name || '—' }}</td>
                <td style="font-weight: 800;">{{ item.total_sold }}</td>
                <td>
                  <Money3Component v-model="item.total_revenue" v-bind="money3Options" readonly class="amount-display" />
                </td>
              </tr>
            </template>
            <tr v-if="!loading.rankings && productRankings.length === 0">
              <td colspan="5" class="td-center">No sales data yet.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- WINDOW FUNCTION: Monthly Revenue Trends (LAG()) -->
    <div class="table-card" style="margin-top: 32px;">
      <div class="table-header">
        <div>
          <h2 class="table-title">Monthly Revenue Trends</h2>
          <p class="table-sub">Month-over-Month Comparison — LAG() OVER</p>
        </div>
      </div>

      <div class="table-wrap">
        <table class="dash-table">
          <thead>
            <tr>
              <th>Month</th>
              <th>Revenue</th>
              <th>Orders</th>
              <th>Prev Month</th>
              <th>Difference</th>
              <th>Growth</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading.trends">
              <td colspan="6" class="td-center">
                <q-spinner size="2rem" color="grey-5" />
              </td>
            </tr>
            <template v-else>
              <tr v-for="row in revenueTrends" :key="row.month">
                <td style="font-weight: 800;">{{ row.month_name.trim() }} {{ row.year }}</td>
                <td>
                  <Money3Component v-model="row.total_revenue" v-bind="money3Options" readonly class="amount-display" />
                </td>
                <td>{{ row.total_orders }}</td>
                <td>
                  <span v-if="row.prev_month_revenue !== null">
                    <Money3Component v-model="row.prev_month_revenue" v-bind="money3Options" readonly class="amount-display" />
                  </span>
                  <span v-else class="text-grey-5">—</span>
                </td>
                <td>
                  <span v-if="row.revenue_difference !== null" :class="row.revenue_difference >= 0 ? 'text-positive' : 'text-negative'">
                    {{ row.revenue_difference >= 0 ? '+' : '' }}
                    Rp {{ formatMoney(Math.abs(row.revenue_difference)) }}
                  </span>
                  <span v-else class="text-grey-5">—</span>
                </td>
                <td>
                  <span v-if="row.growth_percentage !== null" :class="row.growth_percentage >= 0 ? 'text-positive' : 'text-negative'">
                    {{ row.growth_percentage >= 0 ? '↑' : '↓' }} {{ Math.abs(row.growth_percentage) }}%
                  </span>
                  <span v-else class="text-grey-5">—</span>
                </td>
              </tr>
            </template>
            <tr v-if="!loading.trends && revenueTrends.length === 0">
              <td colspan="6" class="td-center">No revenue data yet.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- WINDOW FUNCTION: Running Total Accumulation (SUM() OVER()) -->
    <div class="table-card" style="margin-top: 32px;">
      <div class="table-header">
        <div>
          <h2 class="table-title">Revenue Accumulation</h2>
          <p class="table-sub">Running Total Throughout Months — SUM() OVER</p>
        </div>
      </div>

      <div class="table-wrap">
        <table class="dash-table">
          <thead>
            <tr>
              <th>Month</th>
              <th>Monthly Revenue</th>
              <th>Monthly Orders</th>
              <th>Running Total Revenue</th>
              <th>Running Total Orders</th>
              <th>Revenue Rank</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading.accumulation">
              <td colspan="6" class="td-center">
                <q-spinner size="2rem" color="grey-5" />
              </td>
            </tr>
            <template v-else>
              <tr v-for="row in monthlyAccumulation" :key="row.month">
                <td style="font-weight: 800;">{{ row.month_name.trim() }}</td>
                <td>
                  <Money3Component v-model="row.monthly_revenue" v-bind="money3Options" readonly class="amount-display" />
                </td>
                <td>{{ row.monthly_orders }}</td>
                <td style="font-weight: 800;">
                  <Money3Component v-model="row.running_total_revenue" v-bind="money3Options" readonly class="amount-display" />
                </td>
                <td>{{ row.running_total_orders }}</td>
                <td>
                  <span :class="['rank-badge', `rank-${row.revenue_rank}`]">#{{ row.revenue_rank }}</span>
                </td>
              </tr>
            </template>
            <tr v-if="!loading.accumulation && monthlyAccumulation.length === 0">
              <td colspan="6" class="td-center">No accumulation data yet.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

  </q-page>
</template>

<script setup>
import { ref, computed } from 'vue'
import { api } from 'boot/axios'
import { Money3Component } from 'v-money3'

const money3Options = {
  decimal: ',', thousands: '.', prefix: 'Rp ', suffix: '', precision: 0, masked: false,
}

const loading = ref({
  users: true,
  products: true,
  orders: true,
  rankings: true,
  trends: true,
  accumulation: true
})
const stats = ref({ users: 0, products: 0, orders: 0, revenue: 0 })
const allOrders = ref([])
const productRankings = ref([])
const revenueTrends = ref([])
const monthlyAccumulation = ref([])

const recentOrders = computed(() => allOrders.value.slice(0, 5))

// ── Fetch Data ────────────────────────────────
api.get('/user/')
  .then(res => { stats.value.users = (res.data || []).length })
  .catch(err => console.error(err))
  .finally(() => { loading.value.users = false })

api.get('/product', { params: { page: 1, rowsPerPage: 1 } })
  .then(res => { stats.value.products = res.totalData || 0 })
  .catch(err => console.error(err))
  .finally(() => { loading.value.products = false })

api.get('order/admin')
  .then(res => {
    const orders = res.data || []
    allOrders.value = orders
    stats.value.orders = orders.length
    stats.value.revenue = orders
      .filter(o => (o.order_status || '').toUpperCase() === 'SUCCESS')
      .reduce((sum, o) => sum + (Number(o.total_amount) || 0), 0)
  })
  .catch(err => console.error(err))
  .finally(() => { loading.value.orders = false })

// ── WINDOW FUNCTIONS ──────────────────────────
api.get('/order/analytics/product-rankings')
  .then(res => { productRankings.value = res.data || [] })
  .catch(err => console.error(err))
  .finally(() => { loading.value.rankings = false })

api.get('/order/analytics/monthly-revenue')
  .then(res => { revenueTrends.value = res.data || [] })
  .catch(err => console.error(err))
  .finally(() => { loading.value.trends = false })

api.get('/order/analytics/monthly-accumulation')
  .then(res => { monthlyAccumulation.value = res.data || [] })
  .catch(err => console.error(err))
  .finally(() => { loading.value.accumulation = false })

// ── Helpers ───────────────────────────────────
const formatDate = (val) => {
  if (!val) return '—'
  return new Date(val).toLocaleDateString('en-GB', {
    day: '2-digit', month: 'short', year: 'numeric'
  }).toUpperCase()
}

const initials = (name) => {
  if (!name) return '?'
  return name.split(' ').slice(0, 2).map(w => w[0]).join('').toUpperCase()
}

const formatMoney = (val) => {
  return Number(val || 0).toLocaleString('id-ID', { minimumFractionDigits: 0 })
}
</script>

<style scoped>
.dash-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ──────────────────────────────────── */
.page-header {
  margin-bottom: 40px;
}

.page-title {
  font-size: 3.5rem;
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 8px;
  line-height: 1;
}

.page-sub {
  font-size: 0.62rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
  margin: 0;
}

/* ── Stats Grid ──────────────────────────────── */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 4px;
  margin-bottom: 40px;
}

.stat-card {
  background: #fff;
  border: 1px solid #ebebeb;
  padding: 32px;
  display: flex;
  flex-direction: column;
  gap: 16px;
  transition: background 0.15s;
}
.stat-card:hover { background: #f9f9f9; }

.stat-card--dark {
  background: #111;
  border-color: #111;
}
.stat-card--dark:hover { background: #1a1a1a; }

.stat-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.stat-label {
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #aaa;
}
.stat-label--light { color: #555; }

.stat-value {
  font-size: 2.2rem;
  font-weight: 900;
  letter-spacing: -1.5px;
  color: #111;
  line-height: 1;
}
.stat-value--light { color: #fff; }

.revenue-display {
  background: transparent;
  border: none;
  font-size: 1.5rem;
  font-weight: 900;
  letter-spacing: -1px;
  color: #fff;
  font-family: inherit;
  outline: none;
  width: 100%;
  display: block;
}

.stat-badge {
  font-size: 0.55rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #444;
  margin-top: -8px;
}

/* ── Table Card ──────────────────────────────── */
.table-card {
  background: #fff;
  border-top: 8px solid #111;
  border: 1px solid #ebebeb;
  border-top: 8px solid #111;
}

.table-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  padding: 28px 32px 20px;
  border-bottom: 1px solid #f3f3f3;
  background: #fff;
}

.table-title {
  font-size: 1.1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 4px;
}

.table-sub {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #aaa;
  margin: 0;
}

.view-all-link {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  text-decoration: none;
  border-bottom: 2px solid #111;
  padding-bottom: 2px;
  transition: color 0.15s;
}
.view-all-link:hover { color: #555; border-color: #555; }

.table-wrap { overflow-x: auto; }

.dash-table {
  width: 100%;
  border-collapse: collapse;
}

.dash-table thead tr {
  background: #f9f9f9;
  border-bottom: 1px solid #e8e8e8;
}

.dash-table th {
  padding: 16px 32px;
  text-align: left;
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.dash-table tbody tr {
  border-bottom: 1px solid #f3f3f3;
  transition: background 0.1s;
}
.dash-table tbody tr:hover { background: #fafafa; }
.dash-table tbody tr:last-child { border-bottom: none; }

.dash-table td {
  padding: 20px 32px;
  font-size: 0.85rem;
  color: #333;
  vertical-align: middle;
}

/* ── Date ────────────────────────────────────── */
.td-date {
  font-size: 0.78rem;
  font-weight: 800;
  color: #111;
  text-transform: uppercase;
  white-space: nowrap;
}

/* ── Customer Cell ───────────────────────────── */
.customer-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.customer-avatar {
  width: 36px;
  height: 36px;
  background: #e8e8e8;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 1px;
  color: #555;
  flex-shrink: 0;
}

.customer-name {
  font-size: 0.82rem;
  font-weight: 700;
  color: #111;
  letter-spacing: -0.2px;
}

/* ── Amount ──────────────────────────────────── */
.amount-display {
  background: transparent;
  border: none;
  font-size: 0.875rem;
  font-weight: 800;
  color: #111;
  font-family: inherit;
  outline: none;
  width: 140px;
}

/* ── Status Badge ────────────────────────────── */
.status-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 12px;
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  white-space: nowrap;
}
.status-success { background: #111; color: #fff; }
.status-pending { background: #e8e8e8; color: #555; }
.status-failed  { background: #ffdad6; color: #ba1a1a; }

/* ── Rank Badge ──────────────────────────────── */
.rank-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 32px;
  height: 32px;
  padding: 0 8px;
  font-size: 0.72rem;
  font-weight: 900;
  letter-spacing: 1px;
  border-radius: 50%;
}
.rank-1 { background: #111; color: #FFD700; border: 2px solid #FFD700; }
.rank-2 { background: #111; color: #C0C0C0; border: 2px solid #C0C0C0; }
.rank-3 { background: #111; color: #CD7F32; border: 2px solid #CD7F32; }
.rank-4, .rank-5, .rank-6, .rank-7, .rank-8, .rank-9, .rank-10 {
  background: #f3f3f3; color: #555; border: 1px solid #ddd;
}

/* ── Text Colors ─────────────────────────────── */
.text-positive { color: #2e7d32; font-weight: 700; }
.text-negative { color: #c62828; font-weight: 700; }
.text-grey-5 { color: #bbb; }

.inline-amount {
  display: inline !important;
  width: auto !important;
  font-size: inherit !important;
}

/* ── Empty / Loading ─────────────────────────── */
.td-center {
  text-align: center;
  padding: 48px !important;
  color: #bbb;
  font-size: 0.72rem;
  letter-spacing: 2px;
  text-transform: uppercase;
}

/* ── Responsive ──────────────────────────────── */
@media (max-width: 1100px) {
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 768px) {
  .dash-page { padding: 32px 24px; }
  .stats-grid { grid-template-columns: 1fr; }
}
</style>
