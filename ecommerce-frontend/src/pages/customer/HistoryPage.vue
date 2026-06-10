<template>
  <q-page class="history-page">

    <!-- Page Header -->
    <div class="history-hero">
      <h1 class="history-title">MY ORDERS</h1>
      <div class="history-meta">
        <span>{{ transactions.length }} Items</span>
        <span class="meta-dot"></span>
        <span>Transaction History</span>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="text-center q-py-xl">
      <q-spinner color="grey-8" size="2.5em" />
    </div>

    <!-- Empty State -->
    <div v-else-if="transactions.length === 0" class="empty-state">
      No orders found.
    </div>

    <!-- Order List -->
    <div v-else class="order-list">
      <div
        v-for="order in transactions"
        :key="order.id"
        class="order-card"
        :class="{ 'order-card--cancelled': ['cancelled', 'failed'].includes(order.order_status?.toLowerCase()) }"
      >
        <!-- Image -->
        <div
          class="order-img-placeholder"
          :class="{ 'greyscale': ['cancelled', 'failed'].includes(order.order_status?.toLowerCase()) }"
        >
          <img v-if="order.image" :src="order.image" class="order-img" />
          <q-icon v-else name="shopping_bag" size="3rem" color="grey-4" />
        </div>

        <!-- Order Info -->
        <div class="order-info">
          <div class="order-left">
            <p class="order-number">ORDER #{{ order.id.substring(0, 8).toUpperCase() }}</p>
            <div class="order-items">
              <h3
                class="order-item-name"
                :class="{ 'cancelled-text': ['cancelled', 'failed'].includes(order.order_status?.toLowerCase()) }"
              >
                {{ order.items[0] || 'Order' }}
              </h3>
              <div v-if="order.items.length > 1" class="extra-items">
                + {{ order.items.length - 1 }} more item{{ order.items.length > 2 ? 's' : '' }}
              </div>
            </div>
            <div class="order-details-row">
              <span>QTY: <strong>{{ getTotalQty(order.items) }}</strong></span>
            </div>
          </div>

          <div class="order-right">
            <div class="status-row">
              <span class="status-dot" :class="getStatusDotClass(order.order_status)"></span>
              <span
                class="status-label"
                :class="{ 'status-failed': ['cancelled', 'failed'].includes(order.order_status?.toLowerCase()) }"
              >{{ getStatusLabel(order.order_status) }}</span>
            </div>
            <div v-if="order.order_status?.toLowerCase() === 'pending'" class="check-payment-btn" @click.stop="checkStatus(order)">
              Check Payment
            </div>
            <div class="order-price">
              <Money3Component
                :model-value="order.total_amount"
                v-bind="money3Options"
                readonly
                class="price-display"
              />
            </div>
          </div>
        </div>
      </div>
    </div>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from "v-money3"

const $q = useQuasar()

const transactions = ref([])
const loading = ref(false)

const money3Options = {
  prefix: 'Rp ',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const getData = () => {
  loading.value = true
  api.get('order/history')
    .then((response) => {
      transactions.value = response.data.data || response.data
      transactions.value.forEach(loadOrderImage)
    })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to load transactions' })
    })
    .finally(() => {
      loading.value = false
    })
}

const loadOrderImage = (order) => {
  if (!order.product_uuid) return
  api.get('/product/image/' + order.product_uuid, { params: { page: 1, rowsPerPage: 1, sortBy: '', descending: false, filter: '' } })
    .then((imageResponse) => {
      const imageList = imageResponse.data || imageResponse
      if (imageList && imageList.length > 0) {
        api.get(`/product/image/load-image/${imageList[0].id}`, { responseType: 'blob' })
          .then((blobResponse) => {
            order.image = URL.createObjectURL(blobResponse)
          })
          .catch(() => {})
      }
    })
    .catch(() => {})
}

getData()

const getStatusLabel = (status) => {
  if (!status) return 'Unknown'
  const s = status.toLowerCase()
  if (s === 'pending') return 'Awaiting Payment'
  if (s === 'paid') return 'Paid'
  if (s === 'success') return 'Delivered'
  if (s === 'cancelled') return 'Payment Failed'
  return status
}

const getStatusDotClass = (status) => {
  if (!status) return 'dot-grey'
  const s = status.toLowerCase()
  if (s === 'pending') return 'dot-yellow'
  if (s === 'paid' || s === 'success') return 'dot-green'
  if (s === 'cancelled') return 'dot-red'
  return 'dot-grey'
}

const checkStatus = (order) => {
  api.get(`order/check-payment/${order.id}`)
    .then((response) => {
      order.order_status = response.order_status
      getData() // refresh list
      const s = (response.order_status || '').toLowerCase()
      if (s === 'paid') {
        $q.notify({ type: 'positive', message: 'Payment confirmed!' })
      } else if (s === 'cancelled') {
        $q.notify({ type: 'negative', message: 'Payment failed or expired.' })
      } else {
        $q.notify({ type: 'info', message: 'Still awaiting payment.' })
      }
    })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to check payment status.' })
    })
}

const getTotalQty = (items) => {
  let total = 0
  items.forEach((item) => {
    const match = item.match(/\(x(\d+)\)/)
    if (match) total += parseInt(match[1])
  })
  return total || items.length
}
</script>

<style scoped>
.history-page {
  background: #f9f9f9;
  min-height: 100vh;
  padding: 0 0 80px;
}

/* ── Hero ─────────────────────────────────────── */
.history-hero {
  padding: 64px 48px 40px;
  border-bottom: 1px solid #e5e5e5;
  background: #fff;
}

.history-title {
  font-size: clamp(3rem, 7vw, 5.5rem);
  font-weight: 900;
  letter-spacing: -2px;
  color: #111;
  margin: 0 0 12px;
  line-height: 1;
  text-transform: uppercase;
}

.history-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 0.7rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #888;
}

.meta-dot {
  width: 4px;
  height: 4px;
  background: #ccc;
  border-radius: 50%;
}

/* ── Order List ───────────────────────────────── */
.order-list {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 48px;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.order-card {
  background: #fff;
  display: flex;
  align-items: stretch;
  transition: box-shadow 0.2s ease;
}

.order-card:hover {
  box-shadow: 0 4px 24px rgba(0, 0, 0, 0.08);
  z-index: 1;
  position: relative;
}

.order-card--cancelled .order-info {
  opacity: 0.55;
}

/* ── Image Placeholder ────────────────────────── */
.order-img-placeholder {
  width: 160px;
  min-height: 160px;
  flex-shrink: 0;
  background: #f0f0f0;
  display: flex;
  align-items: center;
  justify-content: center;
}

.order-img-placeholder.greyscale {
  opacity: 0.4;
  filter: grayscale(1);
}

.order-img {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

/* ── Order Info ───────────────────────────────── */
.order-info {
  flex: 1;
  display: flex;
  flex-direction: row;
  justify-content: space-between;
  align-items: center;
  padding: 28px 32px;
  gap: 24px;
}

.order-left {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.order-number {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #888;
  margin: 0;
}

.order-items {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.order-item-name {
  font-size: 1.1rem;
  font-weight: 700;
  letter-spacing: -0.3px;
  text-transform: uppercase;
  color: #111;
  margin: 0;
}

.order-item-name.cancelled-text {
  text-decoration: line-through;
  color: #aaa;
}

.extra-items {
  font-size: 0.7rem;
  font-weight: 600;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #aaa;
}

.order-details-row {
  display: flex;
  gap: 20px;
  font-size: 0.75rem;
  color: #777;
  font-weight: 500;
  margin-top: 4px;
}

.order-details-row strong {
  color: #111;
}

/* ── Order Right ──────────────────────────────── */
.order-right {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 10px;
  flex-shrink: 0;
}

.status-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  flex-shrink: 0;
}

.dot-green  { background: #22c55e; }
.dot-yellow { background: #eab308; }
.dot-red    { background: #ef4444; }
.dot-grey   { background: #aaa; }

.status-label {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #111;
}

.status-failed {
  color: #ef4444;
}

.order-price {
  font-size: 1.5rem;
  font-weight: 900;
  letter-spacing: -1px;
  color: #111;
}

.price-display {
  font-size: 1.4rem;
  font-weight: 900;
  border: none;
  background: transparent;
  padding: 0;
  width: auto;
  color: #111;
}

.check-payment-btn {
  font-size: 0.55rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #111;
  background: #f3f3f3;
  padding: 6px 14px;
  border-radius: 4px;
  cursor: pointer;
  text-align: center;
  transition: background 0.2s;
}

.check-payment-btn:hover {
  background: #e5e5e5;
}

/* ── Empty / Loading ──────────────────────────── */
.empty-state {
  text-align: center;
  padding: 100px 0;
  font-size: 0.8rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #bbb;
}
</style>