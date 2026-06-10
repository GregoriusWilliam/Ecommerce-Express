<template>
  <q-page class="order-page" @click="openDropdown = null">

    <!-- Header -->
    <section class="page-header">
      <h1 class="page-title">Manage Transactions</h1>
      <div class="page-sub">
        <span>Performance Sales Ledger</span>
        <span class="sub-divider"></span>
        <span>{{ transactions.length }} Total Orders</span>
      </div>
    </section>

    <!-- Filter Bar -->
    <div class="filter-bar">
      <div class="search-wrap">
        <q-icon name="search" class="search-icon" />
        <input
          v-model="filterText"
          type="text"
          class="search-input"
          placeholder="SEARCH BY CUSTOMER NAME..."
        />
      </div>
      <div class="status-wrap">
        <select v-model="filterStatus" class="status-select">
          <option value="">ALL STATUS</option>
          <option value="PENDING">PENDING</option>
          <option value="PROCESSING">PROCESSING</option>
          <option value="SHIPPED">SHIPPED</option>
          <option value="DELIVERED">DELIVERED</option>
          <option value="SUCCESS">SUCCESS</option>
          <option value="FAILED">FAILED</option>
          <option value="CANCELLED">CANCELLED</option>
        </select>
      </div>
      <button class="btn-filter" @click="applyFilter">FILTER RESULTS</button>
    </div>

    <!-- Table Card -->
    <div class="table-card">
      <div class="table-wrap">
        <table class="order-table">
          <thead>
            <tr>
              <th>Date</th>
              <th>Customer</th>
              <th>Shipping Address</th>
              <th>Items</th>
              <th>Total Payment</th>
              <th>Status</th>
              <th class="th-right">Action</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading">
              <td colspan="7" class="td-center">
                <q-spinner size="2rem" color="grey-6" />
              </td>
            </tr>
            <tr v-for="row in paginatedData" :key="row.id">
              <td class="td-date">
                <div class="date-main">{{ formatDate(row.created_at) }}</div>
                <div class="date-time">{{ formatTime(row.created_at) }}</div>
              </td>
              <td>
                <div class="customer-cell">
                  <div class="customer-icon">
                    <q-icon name="person" size="1.1rem" color="grey-5" />
                  </div>
                  <div>
                    <div class="customer-name">{{ row.customer_name }}</div>
                    <div class="customer-sub">{{ row.customer_info }}</div>
                  </div>
                </div>
              </td>
              <td class="td-address">{{ row.address }}</td>
              <td class="td-items">
                <div v-for="(item, i) in row.items" :key="i" class="item-line">{{ item }}</div>
              </td>
              <td class="td-amount">
                <Money3Component v-model="row.total_amount" v-bind="money3Options" readonly class="amount-display" />
              </td>
              <td>
                <span :class="['status-badge', `status-${(row.order_status || '').toLowerCase()}`]">
                  <span class="status-dot"></span>
                  {{ row.order_status }}
                </span>
              </td>
              <td class="td-action" @click.stop>
                <div class="action-wrap">
                  <button
                    v-if="row.payment_proof"
                    class="action-icon action-proof"
                    title="VIEW PROOF"
                    @click="viewProof(row.id)"
                  >
                    <q-icon name="image" size="1rem" />
                  </button>
                  <div class="dropdown-wrap">
                    <button class="action-btn" @click="toggleDropdown(row.id)">
                      ACTION <q-icon name="arrow_drop_down" size="1.1rem" />
                    </button>
                    <div v-if="openDropdown === row.id" class="dropdown-menu">
                      <button class="dropdown-item item-processing" @click="updateStatus(row.id, 'PROCESSING')">PROCESSING</button>
                      <button class="dropdown-item item-shipped" @click="updateStatus(row.id, 'SHIPPED')">SHIPPED</button>
                      <button class="dropdown-item item-delivered" @click="updateStatus(row.id, 'DELIVERED')">DELIVERED</button>
                      <button class="dropdown-item item-success" @click="updateStatus(row.id, 'SUCCESS')">SUCCESS</button>
                      <button class="dropdown-item item-failed" @click="updateStatus(row.id, 'FAILED')">FAILED</button>
                      <button class="dropdown-item item-cancelled" @click="updateStatus(row.id, 'CANCELLED')">CANCELLED</button>
                      <div class="dropdown-divider"></div>
                      <button class="dropdown-item item-delete" @click="deleteTransaction(row.id)">DELETE</button>
                    </div>
                  </div>
                </div>
              </td>
            </tr>
            <tr v-if="!loading && filteredData.length === 0">
              <td colspan="7" class="td-center">No transactions found.</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination Footer -->
      <div class="table-footer">
        <div class="footer-info">
          Showing <strong>{{ showingFrom }}–{{ showingTo }}</strong> of {{ filteredData.length }} transactions
        </div>
        <div class="pagination-btns">
          <button class="pg-btn" :disabled="currentPage <= 1" @click="currentPage--">
            <q-icon name="chevron_left" />
          </button>
          <button
            v-for="p in visiblePages"
            :key="p"
            :class="['pg-btn', { 'pg-btn--active': p === currentPage }]"
            @click="currentPage = p"
          >{{ p }}</button>
          <button class="pg-btn" :disabled="currentPage >= totalPages" @click="currentPage++">
            <q-icon name="chevron_right" />
          </button>
        </div>
      </div>
    </div>

    <!-- Bottom Stats -->
    <div class="stats-grid">
      <div class="stat-dark">
        <div class="stat-label">Total Revenue</div>
        <Money3Component v-model="totalRevenue" v-bind="money3Options" readonly class="stat-revenue" />
        <div class="stat-sub-dark">
          <q-icon name="trending_up" size="0.9rem" />
          From successful orders
        </div>
      </div>
      <div class="stat-light">
        <div class="stat-label-light">Pending Orders</div>
        <div class="stat-val">{{ pendingCount }}</div>
        <div class="stat-sub-light">AWAITING LOGISTICS</div>
      </div>
      <div class="stat-light">
        <div class="stat-label-light">Success Rate</div>
        <div class="stat-val">{{ successRate }}%</div>
        <div class="stat-sub-light">OVERALL</div>
      </div>
      <div class="stat-light">
        <div class="stat-label-light">Failed Orders</div>
        <div class="stat-val">{{ failedCount }}</div>
        <div class="stat-sub-error">ACTION REQUIRED</div>
      </div>
    </div>

    <!-- Payment Proof Dialog -->
    <teleport to="body">
      <div v-if="proofDialog" class="dialog-overlay" @click.self="proofDialog = false">
        <div class="proof-card">
          <div class="proof-header">
            <div class="proof-title">Payment Proof</div>
            <button class="proof-close" @click="proofDialog = false">
              <q-icon name="close" size="1.1rem" />
            </button>
          </div>
          <div class="proof-body">
            <q-spinner v-if="!selectedImage" size="2.5rem" color="grey-4" />
            <img v-else :src="selectedImage" alt="Payment Proof" class="proof-img" />
          </div>
        </div>
      </div>
    </teleport>

  </q-page>
</template>

<script setup>
import { ref, computed } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from 'v-money3'

const $q = useQuasar()

const money3Options = {
  decimal: ',', thousands: '.', prefix: 'Rp ', suffix: '', precision: 0, masked: false,
}

const transactions = ref([])
const loading = ref(false)
const filterText = ref('')
const filterStatus = ref('')
const activeFilter = ref({ text: '', status: '' })
const openDropdown = ref(null)
const proofDialog = ref(false)
const selectedImage = ref('')

// ── Pagination ──────────────────────────────────
const currentPage = ref(1)
const rowsPerPage = 10

const filteredData = computed(() => {
  let rows = transactions.value
  const text = activeFilter.value.text.toLowerCase()
  const status = activeFilter.value.status
  if (text) {
    rows = rows.filter(r =>
      (r.customer_name || '').toLowerCase().includes(text) ||
      (r.id || '').toString().toLowerCase().includes(text)
    )
  }
  if (status) {
    rows = rows.filter(r => (r.order_status || '').toUpperCase() === status)
  }
  return rows
})

const totalPages = computed(() => Math.max(1, Math.ceil(filteredData.value.length / rowsPerPage)))

const visiblePages = computed(() => {
  const total = totalPages.value
  const current = currentPage.value
  const pages = []
  for (let i = Math.max(1, current - 2); i <= Math.min(total, current + 2); i++) {
    pages.push(i)
  }
  return pages
})

const paginatedData = computed(() => {
  const start = (currentPage.value - 1) * rowsPerPage
  return filteredData.value.slice(start, start + rowsPerPage)
})

const showingFrom = computed(() => {
  if (filteredData.value.length === 0) return 0
  return (currentPage.value - 1) * rowsPerPage + 1
})

const showingTo = computed(() =>
  Math.min(currentPage.value * rowsPerPage, filteredData.value.length)
)

// ── Stats ────────────────────────────────────────
const totalRevenue = computed(() =>
  transactions.value
    .filter(r => (r.order_status || '').toUpperCase() === 'SUCCESS')
    .reduce((sum, r) => sum + (Number(r.total_amount) || 0), 0)
)

const pendingCount = computed(() =>
  transactions.value.filter(r => (r.order_status || '').toUpperCase() === 'PENDING').length
)

const failedCount = computed(() =>
  transactions.value.filter(r => (r.order_status || '').toUpperCase() === 'FAILED').length
)

const successRate = computed(() => {
  const total = transactions.value.length
  if (!total) return 0
  const success = transactions.value.filter(r => (r.order_status || '').toUpperCase() === 'SUCCESS').length
  return Math.round((success / total) * 100)
})

// ── Data ─────────────────────────────────────────
const getData = () => {
  loading.value = true
  api.get('order/admin')
    .then(res => { transactions.value = res.data })
    .catch(err => console.error(err))
    .finally(() => { loading.value = false })
}
getData()

const applyFilter = () => {
  activeFilter.value = { text: filterText.value, status: filterStatus.value }
  currentPage.value = 1
}

// ── Date Formatting ──────────────────────────────
const formatDate = (val) => {
  if (!val) return '—'
  const d = new Date(val)
  return d.toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: '2-digit' }).toUpperCase()
}

const formatTime = (val) => {
  if (!val) return ''
  const d = new Date(val)
  const h = d.getHours()
  const time = d.toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' })
  return time + ' ' + (h < 12 ? 'AM' : 'PM')
}

// ── Dropdown ─────────────────────────────────────
const toggleDropdown = (id) => {
  openDropdown.value = openDropdown.value === id ? null : id
}

// ── Actions ──────────────────────────────────────
const viewProof = (uuid) => {
  selectedImage.value = ''
  proofDialog.value = true
  api.get(`order/load-image/${uuid}`, { responseType: 'blob' })
    .then(res => { selectedImage.value = URL.createObjectURL(res) })
    .catch(err => console.error(err))
}

const updateStatus = (id, status) => {
  openDropdown.value = null
  $q.dialog({
    title: 'Confirm',
    message: `Set order status to ${status}?`,
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.post('order/update-status', { id, status })
      .then(() => {
        $q.notify({ type: 'positive', message: `Status updated to ${status}` })
        getData()
      })
      .catch(() => {
        $q.notify({ type: 'negative', message: 'Failed to update status' })
      })
  })
}

const deleteTransaction = (uuid) => {
  openDropdown.value = null
  $q.dialog({
    title: 'Delete Transaction',
    message: 'Are you sure you want to delete this transaction? This action cannot be undone.',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`order/delete/${uuid}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Transaction deleted successfully' })
        getData()
      })
      .catch(() => {
        $q.notify({ type: 'negative', message: 'Failed to delete transaction' })
      })
  })
}
</script>

<style scoped>
.order-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ──────────────────────────────────── */
.page-header {
  margin-bottom: 36px;
}

.page-title {
  font-size: 3.5rem;
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 12px;
  line-height: 1;
}

.page-sub {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #999;
}

.sub-divider {
  width: 32px;
  height: 1px;
  background: #ccc;
  display: inline-block;
}

/* ── Filter Bar ──────────────────────────────── */
.filter-bar {
  background: #f3f3f3;
  padding: 4px;
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
  margin-bottom: 8px;
}

.search-wrap {
  flex: 1;
  min-width: 280px;
  position: relative;
  background: #fff;
  display: flex;
  align-items: center;
  height: 56px;
}

.search-icon {
  position: absolute;
  left: 16px;
  color: #aaa;
}

.search-input {
  width: 100%;
  height: 100%;
  background: transparent;
  border: none;
  padding: 0 16px 0 48px;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #111;
  font-family: inherit;
  outline: none;
}
.search-input::placeholder { color: #ccc; }

.status-wrap {
  background: #fff;
  height: 56px;
  display: flex;
  align-items: center;
  padding: 0 20px;
  border-left: 1px solid #f3f3f3;
}

.status-select {
  background: transparent;
  border: none;
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  font-family: inherit;
  outline: none;
  cursor: pointer;
}

.btn-filter {
  background: #111;
  color: #fff;
  border: none;
  height: 56px;
  padding: 0 36px;
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
  white-space: nowrap;
}
.btn-filter:hover { opacity: 0.8; }

/* ── Table Card ──────────────────────────────── */
.table-card {
  background: #fff;
  border-top: 8px solid #111;
  border: 1px solid #ebebeb;
  border-top: 8px solid #111;
  margin-bottom: 32px;
}

.table-wrap { overflow-x: auto; }

.order-table {
  width: 100%;
  border-collapse: collapse;
}

.order-table thead tr {
  background: #f9f9f9;
  border-bottom: 1px solid #e8e8e8;
}

.order-table th {
  padding: 18px 24px;
  text-align: left;
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.th-right { text-align: right; }

.order-table tbody tr {
  border-bottom: 1px solid #f3f3f3;
  transition: background 0.1s;
}
.order-table tbody tr:hover { background: #fafafa; }

.order-table td {
  padding: 20px 24px;
  font-size: 0.8rem;
  color: #333;
  vertical-align: top;
}

/* ── Date Cell ───────────────────────────────── */
.date-main {
  font-size: 0.8rem;
  font-weight: 900;
  color: #111;
  text-transform: uppercase;
}
.date-time {
  font-size: 0.62rem;
  font-weight: 700;
  color: #aaa;
  margin-top: 3px;
}

/* ── Customer Cell ───────────────────────────── */
.customer-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}
.customer-icon {
  width: 40px;
  height: 40px;
  background: #f3f3f3;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}
.customer-name {
  font-size: 0.8rem;
  font-weight: 900;
  text-transform: uppercase;
  color: #111;
}
.customer-sub {
  font-size: 0.62rem;
  color: #aaa;
  margin-top: 2px;
}

/* ── Address ─────────────────────────────────── */
.td-address {
  font-size: 0.68rem;
  font-weight: 500;
  text-transform: uppercase;
  color: #666;
  max-width: 200px;
}

/* ── Items ───────────────────────────────────── */
.td-items {
  max-width: 180px;
}
.item-line {
  font-size: 0.68rem;
  font-weight: 700;
  text-transform: uppercase;
  color: #444;
  line-height: 1.6;
}

/* ── Amount ──────────────────────────────────── */
.amount-display {
  background: transparent;
  border: none;
  font-size: 0.875rem;
  font-weight: 900;
  color: #111;
  font-family: inherit;
  outline: none;
  width: 130px;
}

/* ── Status Badge ────────────────────────────── */
.status-badge {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 5px 12px;
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  white-space: nowrap;
}
.status-dot {
  width: 6px;
  height: 6px;
  flex-shrink: 0;
}
.status-success   { background: #f0fdf4; color: #16a34a; border: 1px solid #dcfce7; }
.status-success .status-dot   { background: #16a34a; }
.status-pending   { background: #fefce8; color: #ca8a04; border: 1px solid #fef9c3; }
.status-pending .status-dot   { background: #ca8a04; }
.status-failed    { background: #fef2f2; color: #dc2626; border: 1px solid #fee2e2; }
.status-failed .status-dot    { background: #dc2626; }
.status-processing { background: #eff6ff; color: #2563eb; border: 1px solid #dbeafe; }
.status-processing .status-dot { background: #2563eb; }
.status-shipped   { background: #f0f9ff; color: #0284c7; border: 1px solid #bae6fd; }
.status-shipped .status-dot   { background: #0284c7; }
.status-delivered { background: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }
.status-delivered .status-dot { background: #15803d; }
.status-cancelled { background: #f9fafb; color: #6b7280; border: 1px solid #e5e7eb; }
.status-cancelled .status-dot { background: #6b7280; }

/* ── Action Cell ─────────────────────────────── */
.td-action { text-align: right; vertical-align: middle; }

.action-wrap {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  justify-content: flex-end;
}

.action-icon {
  width: 34px;
  height: 34px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border: 1.5px solid #3b82f6;
  background: transparent;
  color: #3b82f6;
  cursor: pointer;
  transition: background 0.15s, color 0.15s;
}
.action-icon:hover { background: #3b82f6; color: #fff; }

.dropdown-wrap {
  position: relative;
}

.action-btn {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 6px 14px;
  background: transparent;
  border: 1.5px solid #111;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  cursor: pointer;
  font-family: inherit;
  height: 34px;
  white-space: nowrap;
  transition: background 0.15s, color 0.15s;
}
.action-btn:hover { background: #111; color: #fff; }

.dropdown-menu {
  position: absolute;
  right: 0;
  top: calc(100% + 4px);
  background: #fff;
  border: 1px solid #e8e8e8;
  min-width: 130px;
  z-index: 100;
  box-shadow: 0 8px 20px rgba(0,0,0,0.08);
}

.dropdown-item {
  display: block;
  width: 100%;
  padding: 12px 16px;
  background: transparent;
  border: none;
  font-size: 0.62rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  text-align: left;
  cursor: pointer;
  font-family: inherit;
  transition: background 0.1s;
}
.dropdown-item:hover { background: #f9f9f9; }
.item-processing { color: #2563eb; }
.item-shipped    { color: #0284c7; }
.item-delivered  { color: #15803d; }
.item-success    { color: #16a34a; }
.item-failed     { color: #dc2626; }
.item-cancelled  { color: #6b7280; }
.item-delete     { color: #dc2626; font-weight: 900; }
.item-delete:hover { background: #fff0f0; }
.dropdown-divider { height: 1px; background: #f0f0f0; margin: 4px 0; }

/* ── Table empty/loading ─────────────────────── */
.td-center {
  text-align: center;
  padding: 48px !important;
  color: #bbb;
  font-size: 0.72rem;
  letter-spacing: 2px;
  text-transform: uppercase;
}

/* ── Pagination Footer ───────────────────────── */
.table-footer {
  background: #f9f9f9;
  padding: 20px 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-top: 1px solid #ebebeb;
  gap: 16px;
  flex-wrap: wrap;
}

.footer-info {
  font-size: 0.62rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #aaa;
}
.footer-info strong { color: #111; }

.pagination-btns { display: flex; gap: 4px; }

.pg-btn {
  min-width: 40px;
  height: 40px;
  padding: 0 8px;
  border: 1px solid #e0e0e0;
  background: #fff;
  font-size: 0.72rem;
  font-weight: 700;
  color: #555;
  cursor: pointer;
  font-family: inherit;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: background 0.1s;
}
.pg-btn:hover:not(:disabled) { background: #f3f3f3; }
.pg-btn:disabled { opacity: 0.3; cursor: default; }
.pg-btn--active { background: #111; color: #fff; border-color: #111; }

/* ── Bottom Stats ────────────────────────────── */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 4px;
}

.stat-dark {
  background: #111;
  padding: 28px 32px;
  color: #fff;
}
.stat-label {
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #555;
  margin-bottom: 10px;
}
.stat-revenue {
  background: transparent;
  border: none;
  font-size: 1.4rem;
  font-weight: 900;
  color: #fff;
  font-family: inherit;
  outline: none;
  width: 100%;
  letter-spacing: -0.5px;
  display: block;
  margin-bottom: 12px;
}
.stat-sub-dark {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #22c55e;
}

.stat-light {
  background: #fff;
  border: 1px solid #ebebeb;
  padding: 28px 32px;
}
.stat-label-light {
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #aaa;
  margin-bottom: 10px;
}
.stat-val {
  font-size: 2rem;
  font-weight: 900;
  letter-spacing: -1px;
  color: #111;
  margin-bottom: 12px;
}
.stat-sub-light {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
}
.stat-sub-error {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #ba1a1a;
}

/* ── Payment Proof Dialog ────────────────────── */
.dialog-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(2px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 9999;
  padding: 24px;
}

.proof-card {
  background: #fff;
  width: 100%;
  max-width: 520px;
}

.proof-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 24px 28px;
  border-bottom: 1px solid #f3f3f3;
}

.proof-title {
  font-size: 1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.proof-close {
  background: transparent;
  border: none;
  cursor: pointer;
  color: #aaa;
  display: flex;
  align-items: center;
  padding: 4px;
  transition: color 0.15s;
}
.proof-close:hover { color: #111; }

.proof-body {
  padding: 28px;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 200px;
}

.proof-img {
  width: 100%;
  height: auto;
  max-height: 70vh;
  object-fit: contain;
  display: block;
}

@media (max-width: 1200px) {
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 768px) {
  .order-page { padding: 32px 24px; }
  .stats-grid { grid-template-columns: 1fr; }
}
</style>
