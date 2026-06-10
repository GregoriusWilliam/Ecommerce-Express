<template>
  <q-page class="auth-page">

    <!-- Left: Hero Video -->
    <div class="auth-hero">
      <video class="auth-video" autoplay muted loop playsinline>
        <source src="/video/hero.mp4" type="video/mp4" />
      </video>
      <div class="auth-hero-overlay"></div>
      <div class="auth-hero-content">
        <div class="auth-hero-title">Reset Your Password</div>
        <div class="auth-hero-sub">Verify your identity to regain access to your account.</div>
      </div>
    </div>

    <!-- Right: Form Panel -->
    <div class="auth-panel">
      <div class="auth-form-wrap">

        <!-- Step Indicator -->
        <div class="step-indicator">
          <div v-for="n in 3" :key="n" :class="['step-dot', { 'step-dot--active': step >= n, 'step-dot--current': step === n }]"></div>
        </div>

        <!-- ── STEP 1: Enter Email ─────────────────── -->
        <template v-if="step === 1">
          <h2 class="auth-title">Forgot Password</h2>
          <p class="auth-sub">Enter your registered email address.</p>

          <q-form @submit.prevent="submitEmail" class="auth-form">
            <div class="auth-field-label">Email *</div>
            <q-input
              type="email"
              v-model="email"
              outlined
              dense
              class="auth-input"
              :error="!!errors.email"
              :error-message="errors.email"
            />
            <q-btn
              type="submit"
              unelevated
              no-caps
              :loading="loading"
              label="Continue"
              class="auth-btn q-mt-lg"
            />
          </q-form>
        </template>

        <!-- ── STEP 2: Verify Phone ───────────────── -->
        <template v-if="step === 2">
          <h2 class="auth-title">Verify Identity</h2>
          <p class="auth-sub">
            Enter the phone number registered to
            <strong>{{ email }}</strong>.
            <span v-if="maskedPhone" class="hint-phone"> (Hint: {{ maskedPhone }})</span>
          </p>

          <q-form @submit.prevent="submitPhone" class="auth-form">
            <div class="auth-field-label">Phone Number *</div>
            <q-input
              type="tel"
              v-model="phoneNumber"
              outlined
              dense
              class="auth-input"
              placeholder="e.g. 08123456789"
              :error="!!errors.phoneNumber"
              :error-message="errors.phoneNumber"
            />
            <q-btn
              type="submit"
              unelevated
              no-caps
              :loading="loading"
              label="Verify"
              class="auth-btn q-mt-lg"
            />
          </q-form>
          <div class="back-link" @click="step = 1">&#8592; Back</div>
        </template>

        <!-- ── STEP 3: New Password ───────────────── -->
        <template v-if="step === 3">
          <h2 class="auth-title">New Password</h2>
          <p class="auth-sub">Choose a new password for your account.</p>

          <q-form @submit.prevent="submitReset" class="auth-form">
            <div class="auth-field-label">New Password *</div>
            <q-input
              :type="showPassword ? 'text' : 'password'"
              v-model="password"
              outlined
              dense
              class="auth-input"
              :error="!!errors.password"
              :error-message="errors.password"
            >
              <template #append>
                <q-icon
                  :name="showPassword ? 'visibility_off' : 'visibility'"
                  class="cursor-pointer"
                  style="color:#aaa"
                  @click="showPassword = !showPassword"
                />
              </template>
            </q-input>

            <div class="auth-field-label q-mt-md">Confirm Password *</div>
            <q-input
              :type="showConfirm ? 'text' : 'password'"
              v-model="passwordConfirmation"
              outlined
              dense
              class="auth-input"
              :error="!!errors.passwordConfirmation"
              :error-message="errors.passwordConfirmation"
            >
              <template #append>
                <q-icon
                  :name="showConfirm ? 'visibility_off' : 'visibility'"
                  class="cursor-pointer"
                  style="color:#aaa"
                  @click="showConfirm = !showConfirm"
                />
              </template>
            </q-input>

            <q-btn
              type="submit"
              unelevated
              no-caps
              :loading="loading"
              label="Reset Password"
              class="auth-btn q-mt-lg"
            />
          </q-form>
        </template>

        <!-- ── STEP 4: Success ────────────────────── -->
        <template v-if="step === 4">
          <div class="success-wrap">
            <div class="success-icon">
              <q-icon name="check_circle" size="3.5rem" color="positive" />
            </div>
            <h2 class="auth-title">Password Reset!</h2>
            <p class="auth-sub">Your password has been updated successfully. You can now log in.</p>
            <q-btn
              unelevated
              no-caps
              label="Go to Login"
              class="auth-btn q-mt-md"
              @click="router.push({ name: 'Login Page' })"
            />
          </div>
        </template>

        <!-- Footer -->
        <div v-if="step < 4" class="auth-footer q-mt-lg">
          Remember your password?
          <span class="auth-link" @click="router.push({ name: 'Login Page' })">Sign in</span>
        </div>

      </div>
    </div>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useQuasar } from 'quasar'
import { api } from 'boot/axios'

const router = useRouter()
const $q = useQuasar()

const step = ref(1)
const loading = ref(false)
const errors = ref({})

const email = ref('')
const maskedPhone = ref('')
const phoneNumber = ref('')
const password = ref('')
const passwordConfirmation = ref('')
const resetToken = ref('')
const showPassword = ref(false)
const showConfirm = ref(false)

// ── Step 1: Check email ───────────────────────
const submitEmail = () => {
  errors.value = {}
  loading.value = true
  api.post('forgot-password/check-email', { email: email.value })
    .then(res => {
      maskedPhone.value = res.maskedPhone || ''
      step.value = 2
    })
    .catch(err => {
      errors.value = err.messages || { email: 'Something went wrong' }
    })
    .finally(() => { loading.value = false })
}

// ── Step 2: Verify phone ──────────────────────
const submitPhone = () => {
  errors.value = {}
  loading.value = true
  api.post('forgot-password/verify', { email: email.value, phoneNumber: phoneNumber.value })
    .then(res => {
      resetToken.value = res.resetToken
      step.value = 3
    })
    .catch(err => {
      errors.value = err.messages || { phoneNumber: 'Something went wrong' }
    })
    .finally(() => { loading.value = false })
}

// ── Step 3: Reset password ────────────────────
const submitReset = () => {
  errors.value = {}
  loading.value = true
  api.post('forgot-password/reset', {
    resetToken: resetToken.value,
    password: password.value,
    passwordConfirmation: passwordConfirmation.value,
  })
    .then(() => {
      $q.notify({ type: 'positive', message: 'Password reset successful!' })
      step.value = 4
    })
    .catch(err => {
      errors.value = err.messages || { password: 'Something went wrong' }
    })
    .finally(() => { loading.value = false })
}
</script>

<style scoped>
.auth-page {
  display: flex;
  min-height: 100vh;
}

/* ── Left Hero ───────────────────────────────── */
.auth-hero {
  flex: 1;
  position: relative;
  overflow: hidden;
  min-height: 100vh;
}

.auth-video {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
}

.auth-hero-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(0,0,0,0.65) 0%, rgba(0,0,0,0.1) 60%, transparent 100%);
}

.auth-hero-content {
  position: absolute;
  bottom: 56px;
  left: 48px;
  color: #fff;
  max-width: 400px;
  z-index: 1;
}

.auth-hero-title {
  font-size: 2rem;
  font-weight: 700;
  line-height: 1.2;
  margin-bottom: 10px;
}

.auth-hero-sub {
  font-size: 0.95rem;
  opacity: 0.85;
  line-height: 1.5;
}

/* ── Right Panel ─────────────────────────────── */
.auth-panel {
  width: 520px;
  min-width: 420px;
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 60px 40px;
}

.auth-form-wrap {
  width: 100%;
  max-width: 420px;
}

/* ── Step Indicator ──────────────────────────── */
.step-indicator {
  display: flex;
  gap: 8px;
  margin-bottom: 32px;
}

.step-dot {
  width: 28px;
  height: 4px;
  background: #e5e5e5;
  transition: background 0.2s;
}
.step-dot--active { background: #ccc; }
.step-dot--current { background: #111; }

/* ── Titles ──────────────────────────────────── */
.auth-title {
  font-size: 1.65rem;
  font-weight: 700;
  color: #111;
  margin: 0 0 8px;
}

.auth-sub {
  font-size: 0.9rem;
  color: #555;
  margin: 0 0 28px;
  line-height: 1.5;
}

.hint-phone {
  font-weight: 700;
  color: #111;
}

/* ── Field ───────────────────────────────────── */
.auth-field-label {
  font-size: 0.85rem;
  font-weight: 600;
  color: #111;
  margin-bottom: 6px;
}

.auth-input {
  width: 100%;
}

/* ── Button ──────────────────────────────────── */
.auth-btn {
  width: 100%;
  background: #111 !important;
  color: #fff !important;
  font-size: 0.9rem;
  font-weight: 600;
  padding: 12px 0;
  border-radius: 40px;
  letter-spacing: 0.3px;
}

/* ── Back link ───────────────────────────────── */
.back-link {
  display: inline-block;
  margin-top: 16px;
  font-size: 0.85rem;
  color: #555;
  cursor: pointer;
  text-decoration: underline;
}
.back-link:hover { color: #111; }

/* ── Success ─────────────────────────────────── */
.success-wrap {
  text-align: center;
  padding: 20px 0;
}

.success-icon {
  margin-bottom: 24px;
}

/* ── Footer ──────────────────────────────────── */
.auth-footer {
  text-align: center;
  font-size: 0.85rem;
  color: #555;
  margin-top: 8px;
}

.auth-link {
  color: #111;
  font-weight: 700;
  cursor: pointer;
  text-decoration: underline;
  margin-left: 4px;
}
</style>
