<template>
  <q-page class="cart-page">

    <!-- Header -->
    <div class="cart-header">
      <div>
        <h1 class="cart-title">SHOPPING BAG</h1>
        <p class="cart-count">{{ data.length }} ITEM{{ data.length !== 1 ? 'S' : '' }} IN YOUR SELECTION</p>
      </div>
      <router-link :to="{ name: 'Products Page' }" class="continue-link">CONTINUE SHOPPING</router-link>
    </div>

    <!-- Layout -->
    <div class="cart-layout">

      <!-- Product List -->
      <div class="cart-items">

        <div v-if="loading" class="text-center q-py-xl">
          <q-spinner color="grey-8" size="2.5em" />
        </div>

        <div v-else-if="data.length === 0" class="cart-empty">
          Your bag is empty.
        </div>

        <div
          v-for="item in data"
          :key="item.cart_id"
          class="cart-item"
        >
          <!-- Image -->
          <div class="item-img-wrap">
            <img :src="item.image || ''" :alt="item.title" class="item-img" />
          </div>

          <!-- Info -->
          <div class="item-info">
            <div class="item-top">
              <div>
                <div class="item-name">{{ item.title }}</div>
                <div class="item-category">{{ item.category }}</div>
                <div v-if="item.attributes && Object.keys(item.attributes).length" class="item-attrs">
                  <span
                    v-for="(val, key) in item.attributes"
                    :key="key"
                    class="attr-chip"
                  >{{ key }}: {{ Array.isArray(val) ? val.join(', ') : val }}</span>
                </div>
              </div>
              <Money3Component
                :model-value="item.price * item.quantity"
                v-bind="money3Options"
                readonly
                class="item-price"
              />
            </div>

            <div class="item-bottom">
              <!-- Qty Controls -->
              <div class="qty-control">
                <button class="qty-btn" @click="updateQty(item, -1)">
                  <q-icon name="remove" size="0.9rem" />
                </button>
                <span class="qty-value">{{ item.quantity }}</span>
                <button class="qty-btn" @click="updateQty(item, 1)">
                  <q-icon name="add" size="0.9rem" />
                </button>
              </div>
              <!-- Remove -->
              <button class="remove-btn" @click="deleteData(item.cart_id)">
                <q-icon name="delete" size="1rem" />
                REMOVE
              </button>
            </div>
          </div>
        </div>

      </div>

      <!-- Order Summary -->
      <aside class="cart-summary">
        <h2 class="summary-title">ORDER SUMMARY</h2>

        <div class="summary-rows">
          <div class="summary-row">
            <span class="summary-label">SUBTOTAL</span>
            <Money3Component :model-value="totalCartPrice" v-bind="money3Options" readonly class="summary-value" />
          </div>
          <div class="summary-row">
            <span class="summary-label">ESTIMATED SHIPPING</span>
            <span class="summary-value">FREE</span>
          </div>
        </div>

        <div class="summary-total-row">
          <span class="summary-total-label">TOTAL</span>
          <Money3Component :model-value="totalCartPrice" v-bind="money3Options" readonly class="summary-total-value" />
        </div>

        <router-link :to="{ name: 'Checkout Page' }" class="checkout-btn">
          PROCEED TO CHECKOUT
          <q-icon name="arrow_forward" size="1rem" class="checkout-arrow" />
        </router-link>

        <div class="trust-badges">
          <div class="trust-item">
            <q-icon name="verified" size="1.1rem" />
            SECURE ENCRYPTED CHECKOUT
          </div>
          <div class="trust-item">
            <q-icon name="local_shipping" size="1.1rem" />
            FREE RETURNS ON ALL ORDERS
          </div>
        </div>
      </aside>

    </div>
  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from "v-money3"

const $q = useQuasar()

const money3Options = {
  prefix: 'Rp ',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const loading = ref(false)
const data = ref([])
const totalCartPrice = ref(0)

const calculateTotal = () => {
  let total = 0
  data.value.forEach((item) => {
    total += (item.price * item.quantity)
  })
  totalCartPrice.value = total
}

const loadItemImage = (item) => {
  api.get('/product/image/' + item.product_id, { params: { page: 1, rowsPerPage: 1, sortBy: '', descending: false, filter: '' } })
    .then((imageResponse) => {
      const imageList = imageResponse.data || imageResponse
      if (imageList && imageList.length > 0) {
        api.get(`/product/image/load-image/${imageList[0].id}`, { responseType: 'blob' })
          .then((blobResponse) => {
            item.image = URL.createObjectURL(blobResponse)
          })
          .catch(() => {})
      }
    })
    .catch(() => {})
}

const getData = () => {
  loading.value = true
  api.get('/cart')
    .then(response => {
      data.value = response.data
      calculateTotal()
      data.value.forEach(loadItemImage)
    })
    .catch((error) => {
      console.error(error)
      $q.notify({ type: 'negative', message: 'Failed to load cart data' })
    })
    .finally(() => {
      loading.value = false
    })
}

getData()

const updateQty = (row, qty) => {
  let newQty = row.quantity + qty
  if (newQty < 1) newQty = 1
  if (newQty > row.stock) newQty = row.stock
  row.quantity = newQty
  api.put(`cart/update-qty/${row.cart_id}`, { qty: row.quantity })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to update quantity' })
    }).finally(() => {
      calculateTotal()
    })
}

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to remove this item?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`cart/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Item removed!' })
        getData()
      })
      .catch((error) => {
        console.error(error)
        $q.notify({ type: 'negative', message: 'Failed to remove item' })
      })
  })
}
</script>

<style scoped>
.cart-page {
  background: #fff;
  padding: 0 !important;
}

/* ── Header ─────────────────────────── */
.cart-header {
  padding: 64px 40px 32px;
  border-bottom: 1px solid #ebebeb;
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  gap: 16px;
  flex-wrap: wrap;
}

.cart-title {
  font-size: clamp(2.8rem, 6vw, 5.5rem);
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 8px;
  line-height: 1;
}

.cart-count {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #888;
  margin: 0;
}

.continue-link {
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #111;
  text-decoration: none;
  border-bottom: 2px solid #111;
  padding-bottom: 2px;
  transition: color 0.2s;
}

.continue-link:hover {
  color: #555;
}

/* ── Layout ─────────────────────────── */
.cart-layout {
  display: grid;
  grid-template-columns: 8fr 4fr;
  gap: 64px;
  padding: 48px 40px 80px;
  align-items: start;
}

/* ── Items ──────────────────────────── */
.cart-items {
  display: flex;
  flex-direction: column;
  gap: 0;
}

.cart-empty {
  font-size: 0.8rem;
  font-weight: 600;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
  padding: 64px 0;
  text-align: center;
}

.cart-item {
  display: flex;
  gap: 32px;
  padding: 40px 0;
  border-bottom: 1px solid #ebebeb;
}

.item-img-wrap {
  width: 180px;
  height: 180px;
  background: #f3f3f3;
  flex-shrink: 0;
  overflow: hidden;
}

.item-img {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.item-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.item-top {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.item-name {
  font-size: 1.1rem;
  font-weight: 700;
  letter-spacing: -0.3px;
  text-transform: uppercase;
  color: #111;
  margin-bottom: 6px;
}

.item-category {
  font-size: 0.68rem;
  font-weight: 600;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.item-attrs {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-top: 8px;
}

.attr-chip {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #555;
  background: #f3f3f3;
  border: 1px solid #e0e0e0;
  padding: 3px 8px;
}

.item-price {
  font-size: 1.1rem;
  font-weight: 900;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
  text-align: right;
  min-width: 90px;
  flex-shrink: 0;
}

.item-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* ── Qty Controls ───────────────────── */
.qty-control {
  display: flex;
  align-items: center;
  border: 2px solid #111;
}

.qty-btn {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: none;
  border: none;
  cursor: pointer;
  transition: background 0.15s, color 0.15s;
}

.qty-btn:hover {
  background: #111;
  color: #fff;
}

.qty-value {
  width: 48px;
  text-align: center;
  font-size: 1rem;
  font-weight: 900;
  color: #111;
}

/* ── Remove Btn ─────────────────────── */
.remove-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 0.62rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
  background: none;
  border: none;
  cursor: pointer;
  font-family: inherit;
  transition: color 0.2s;
}

.remove-btn:hover {
  color: #111;
}

/* ── Summary ────────────────────────── */
.cart-summary {
  position: sticky;
  top: 100px;
  background: #f3f3f3;
  padding: 36px;
}

.summary-title {
  font-size: 1rem;
  font-weight: 900;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 28px;
}

.summary-rows {
  display: flex;
  flex-direction: column;
  gap: 14px;
  border-bottom: 1px solid #ddd;
  padding-bottom: 24px;
  margin-bottom: 24px;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.summary-label {
  font-size: 0.62rem;
  font-weight: 700;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #888;
}

.summary-value {
  font-size: 0.78rem;
  font-weight: 700;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
}

.summary-total-row {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  margin-bottom: 32px;
}

.summary-total-label {
  font-size: 1.1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.summary-total-value {
  font-size: 1.6rem;
  font-weight: 900;
  letter-spacing: -1px;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
  text-align: right;
}

/* ── CTA ────────────────────────────── */
.checkout-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  width: 100%;
  background: #111;
  color: #fff;
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 4px;
  text-transform: uppercase;
  padding: 20px;
  text-decoration: none;
  transition: background 0.2s;
  margin-bottom: 24px;
  font-family: inherit;
}

.checkout-btn:hover {
  background: #333;
}

.checkout-arrow {
  transition: transform 0.2s;
}

.checkout-btn:hover .checkout-arrow {
  transform: translateX(4px);
}

/* ── Trust Badges ───────────────────── */
.trust-badges {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.trust-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}
</style>