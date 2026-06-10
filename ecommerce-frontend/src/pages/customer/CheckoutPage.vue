<template>
  <q-page class="checkout-page">

    <!-- Hero Title -->
    <div class="checkout-hero">
      <h1 class="checkout-title">CHECKOUT</h1>
      <div class="checkout-steps">
        <span class="step step-active">01 DETAILS</span>
        <span class="step-line"></span>
        <span class="step">02 REVIEW</span>
        <span class="step-line"></span>
        <span class="step">03 PAYMENT</span>
      </div>
    </div>

    <div class="checkout-layout">

      <!-- Left Column: Form -->
      <section class="checkout-left">

        <!-- Shipping Address -->
        <div class="form-section">
          <h2 class="form-section-title">SHIPPING ADDRESS</h2>
          <div class="fields-grid">
            <div class="field-group">
              <label class="field-label">Province</label>
              <input
                v-model="province"
                class="field-input"
                :class="{ 'field-error-border': errorMessages.province }"
                placeholder="ENTER PROVINCE"
              />
              <span v-if="errorMessages.province" class="field-error-msg">{{ errorMessages.province }}</span>
            </div>
            <div class="field-group">
              <label class="field-label">City</label>
              <input
                v-model="city"
                class="field-input"
                :class="{ 'field-error-border': errorMessages.city }"
                placeholder="CITY"
              />
              <span v-if="errorMessages.city" class="field-error-msg">{{ errorMessages.city }}</span>
            </div>
            <div class="field-group">
              <label class="field-label">District</label>
              <input
                v-model="district"
                class="field-input"
                :class="{ 'field-error-border': errorMessages.district }"
                placeholder="DISTRICT"
              />
              <span v-if="errorMessages.district" class="field-error-msg">{{ errorMessages.district }}</span>
            </div>
            <div class="field-group field-group-full">
              <label class="field-label">Address Detail</label>
              <textarea
                v-model="addressDetail"
                class="field-input field-textarea"
                :class="{ 'field-error-border': errorMessages.addressDetail }"
                placeholder="STREET ADDRESS, HOUSE NUMBER, ETC."
                rows="3"
              ></textarea>
              <span v-if="errorMessages.addressDetail" class="field-error-msg">{{ errorMessages.addressDetail }}</span>
            </div>
          </div>
        </div>

      </section>

      <!-- Right Column: Order Summary -->
      <aside class="checkout-right">
        <div class="summary-box">
          <h2 class="summary-title">YOUR ORDER</h2>

          <div class="summary-items">
            <div v-if="cartData.length === 0" class="summary-empty">Your cart is empty.</div>
            <div v-for="item in cartData" :key="item.cart_id" class="summary-item">
              <div class="summary-item-info">
                <div class="summary-item-name">{{ item.title }}</div>
                <div class="summary-item-qty">QTY: {{ item.quantity }}</div>
                <div v-if="item.attributes && Object.keys(item.attributes).length" class="summary-item-attrs">
                  <span
                    v-for="(val, key) in item.attributes"
                    :key="key"
                    class="summary-attr-chip"
                  >{{ key }}: {{ Array.isArray(val) ? val.join(', ') : val }}</span>
                </div>
              </div>
              <Money3Component
                :model-value="item.price * item.quantity"
                v-bind="money3Options"
                readonly
                class="summary-item-price"
              />
            </div>
          </div>

          <div class="summary-totals">
            <div class="summary-row">
              <span class="summary-label">Subtotal</span>
              <Money3Component :model-value="totalAmount" v-bind="money3Options" readonly class="summary-value" />
            </div>
            <div class="summary-row">
              <span class="summary-label">Shipping</span>
              <span class="summary-value">FREE</span>
            </div>
            <div class="summary-row summary-total-row">
              <span class="summary-total-label">TOTAL</span>
              <Money3Component :model-value="totalAmount" v-bind="money3Options" readonly class="summary-total-value" />
            </div>
          </div>

          <button class="place-order-btn" :disabled="isProcessing" @click="submitData">
            {{ isProcessing ? 'PROCESSING...' : 'PLACE ORDER' }}
          </button>

          <p class="terms-text">
            By placing your order, you agree to our
            <span class="terms-link">terms and conditions</span> and
            <span class="terms-link">privacy policy</span>.
          </p>
        </div>
      </aside>

    </div>
  </q-page>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { ref, onMounted } from 'vue'
import { api } from 'boot/axios'
import { useRouter } from 'vue-router'
import { Money3Component } from "v-money3"

const $q = useQuasar()
const router = useRouter()

const money3Options = {
  decimal: ',',
  thousands: '.',
  prefix: 'Rp ',
  suffix: '',
  precision: 0,
  masked: false,
}

const province = ref('')
const city = ref('')
const district = ref('')
const addressDetail = ref('')

const cartData = ref([])
const totalAmount = ref(0)
const isProcessing = ref(false)

const errorMessages = ref({
  province: '',
  city: '',
  district: '',
  addressDetail: '',
})

// ── Load Midtrans Snap.js ──────────────────
onMounted(() => {
  const clientKey = process.env.MIDTRANS_CLIENT_KEY || ''
  const isProduction = process.env.MIDTRANS_IS_PRODUCTION === 'true'
  const snapUrl = isProduction
    ? 'https://app.midtrans.com/snap/snap.js'
    : 'https://app.sandbox.midtrans.com/snap/snap.js'

  const script = document.createElement('script')
  script.src = `${snapUrl}?client-key=${clientKey}`
  script.async = true
  script.onload = () => {
    console.log('Midtrans Snap.js loaded')
  }
  script.onerror = () => {
    console.error('Failed to load Midtrans Snap.js')
  }
  document.head.appendChild(script)
})

// ── Cart ───────────────────────────────
const getCartData = () => {
  api
    .get('cart')
    .then((response) => {
      cartData.value = response.data
      calculateTotal()
    })
    .catch((error) => {
      console.log(error)
    })
}
getCartData()

const calculateTotal = () => {
  let total = 0
  cartData.value.forEach((item) => {
    total += item.price * item.quantity
  })
  totalAmount.value = total
}

// ── Submit Checkout ────────────────────
const submitData = () => {
  isProcessing.value = true

  api
    .post('checkout/process', {
      province: province.value,
      city: city.value,
      district: district.value,
      addressDetail: addressDetail.value,
      totalAmount: totalAmount.value,
    })
    .then((response) => {
      const snapToken = response.snapToken

      if (!snapToken) {
        $q.notify({
          type: 'negative',
          message: 'Payment gateway unavailable. Order created but payment failed.',
        })
        router.push({ name: 'History Page' })
        return
      }

      // Buka Midtrans Snap popup
      window.snap.pay(snapToken, {
        onSuccess: function (result) {
          console.log('Payment success:', result)
          $q.notify({
            type: 'positive',
            message: 'Payment successful!',
          })
          router.push({ name: 'History Page' })
        },
        onPending: function (result) {
          console.log('Payment pending:', result)
          $q.notify({
            type: 'info',
            message: 'Payment is pending. Please complete your payment.',
          })
          router.push({ name: 'History Page' })
        },
        onError: function (result) {
          console.log('Payment error:', result)
          $q.notify({
            type: 'negative',
            message: 'Payment failed. Please try again.',
          })
        },
        onClose: function () {
          $q.notify({
            type: 'warning',
            message: 'Payment not completed. Your order is still pending.',
          })
        }
      })
    })
    .catch((error) => {
      errorMessages.value.province = error.messages?.province || ''
      errorMessages.value.city = error.messages?.city || ''
      errorMessages.value.district = error.messages?.district || ''
      errorMessages.value.addressDetail = error.messages?.addressDetail || ''
    })
    .finally(() => {
      isProcessing.value = false
    })
}


</script>

<style scoped>
.checkout-page {
  background: #fff;
  padding: 0 !important;
}

/* ── Hero ───────────────────────────── */
.checkout-hero {
  padding: 64px 40px 48px;
}

.checkout-title {
  font-size: clamp(3rem, 7vw, 6rem);
  font-weight: 900;
  letter-spacing: -2px;
  color: #111;
  margin: 0 0 16px;
  line-height: 1;
  text-transform: uppercase;
}

.checkout-steps {
  display: flex;
  align-items: center;
  gap: 16px;
}

.step {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
}

.step-active {
  color: #111;
}

.step-line {
  width: 32px;
  height: 1px;
  background: #ddd;
}

/* ── Layout ─────────────────────────── */
.checkout-layout {
  display: grid;
  grid-template-columns: 7fr 5fr;
  gap: 64px;
  padding: 0 40px 80px;
  align-items: start;
}

/* ── Left Form ──────────────────────── */
.checkout-left {
  display: flex;
  flex-direction: column;
  gap: 56px;
}

.form-section {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.form-section-title {
  font-size: 0.9rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #111;
  margin: 0;
  padding-left: 16px;
  border-left: 4px solid #111;
  line-height: 1.4;
}

.fields-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 24px;
}

.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.field-group-full {
  grid-column: 1 / -1;
}

.field-label {
  font-size: 0.62rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #888;
}

.field-input {
  width: 100%;
  background: #f3f3f3;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 16px;
  font-size: 0.85rem;
  font-weight: 500;
  color: #111;
  font-family: inherit;
  box-sizing: border-box;
  transition: border-color 0.2s;
}

.field-input:focus {
  outline: none;
  border-bottom-color: #111;
}

.field-input::placeholder {
  color: #bbb;
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
}

.field-textarea {
  resize: vertical;
  min-height: 100px;
}

.field-error-border {
  border-bottom-color: #ba1a1a !important;
}

.field-error-msg {
  font-size: 0.62rem;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #ba1a1a;
}

/* ── Upload Area ────────────────────── */
.upload-area {
  background: #f3f3f3;
  min-height: 180px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: background 0.2s;
  overflow: hidden;
}

.upload-area:hover {
  background: #ececec;
}

.upload-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
  padding: 32px;
}

.upload-label {
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #555;
  margin: 0;
}

.upload-sub {
  font-size: 0.62rem;
  color: #aaa;
  letter-spacing: 1px;
  text-transform: uppercase;
  margin: 0;
}

.upload-preview {
  width: 100%;
  max-height: 320px;
  object-fit: contain;
}

.hidden-input {
  display: none;
}

/* ── Right Summary ──────────────────── */
.checkout-right {
  position: sticky;
  top: 100px;
}

.summary-box {
  background: #f3f3f3;
  padding: 40px;
}

.summary-title {
  font-size: 1.6rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 32px;
}

.summary-items {
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-bottom: 32px;
}

.summary-empty {
  font-size: 0.72rem;
  font-weight: 600;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
  text-align: center;
  padding: 24px 0;
}

.summary-item {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.summary-item-info {
  flex: 1;
}

.summary-item-name {
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #111;
  margin-bottom: 4px;
}

.summary-item-qty {
  font-size: 0.62rem;
  font-weight: 600;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.summary-item-attrs {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
  margin-top: 6px;
}

.summary-attr-chip {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #555;
  background: #f3f3f3;
  border: 1px solid #e0e0e0;
  padding: 2px 6px;
}

.summary-item-price {
  font-size: 0.8rem;
  font-weight: 800;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
  text-align: right;
  min-width: 80px;
}

/* ── Totals ─────────────────────────── */
.summary-totals {
  border-top: 1px solid #ddd;
  padding-top: 24px;
  margin-bottom: 32px;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.summary-label {
  font-size: 0.68rem;
  font-weight: 600;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.summary-value {
  font-size: 0.75rem;
  font-weight: 600;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
}

.summary-total-row {
  border-top: 1px solid #111;
  padding-top: 16px;
  margin-top: 4px;
}

.summary-total-label {
  font-size: 1.1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.summary-total-value {
  font-size: 1.1rem;
  font-weight: 900;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
}

/* ── CTA ────────────────────────────── */
.place-order-btn {
  width: 100%;
  background: #111;
  color: #fff;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 4px;
  text-transform: uppercase;
  padding: 20px;
  border: none;
  cursor: pointer;
  transition: background 0.2s;
  margin-bottom: 16px;
  font-family: inherit;
}

.place-order-btn:hover {
  background: #333;
}

.terms-text {
  font-size: 0.6rem;
  color: #aaa;
  text-transform: uppercase;
  letter-spacing: 1px;
  text-align: center;
  line-height: 1.8;
  margin: 0;
}

.terms-link {
  text-decoration: underline;
  cursor: pointer;
}
</style>