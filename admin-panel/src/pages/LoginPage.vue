<template>
  <q-page class="root-page">

    <!-- Top Nav -->
    <nav class="top-nav">
      <div class="nav-brand">ADMIN LOGIN</div>
    </nav>
    <div class="nav-divider"></div>

    <!-- Login Canvas -->
    <main class="main-area">
      <div class="form-outer">
        <div class="form-card">
          <header class="form-header">
            <h1 class="form-title">ADMIN LOGIN</h1>
            <p class="form-sub">Access the command center</p>
          </header>

          <q-form @submit.prevent="submitData" class="form-body">

            <!-- Email -->
            <div class="field-wrap">
              <label class="field-label">Email Address</label>
              <q-input
                type="email"
                v-model="email"
                outlined
                dense
                bg-color="grey-2"
                class="field-input"
                placeholder="admin@projecttraining.com"
                :error="errorMessages.email.length > 0"
                :error-message="errorMessages.email"
              />
            </div>

            <!-- Password -->
            <div class="field-wrap">
              <div class="field-row">
                <label class="field-label">Password</label>
                <span class="forgot-link" @click="router.push({ name: 'Forgot Password Page' })">FORGOT PASSWORD?</span>
              </div>
              <q-input
                :type="showPassword ? 'text' : 'password'"
                v-model="password"
                outlined
                dense
                bg-color="grey-2"
                class="field-input"
                placeholder="••••••••"
                :error="errorMessages.password.length > 0"
                :error-message="errorMessages.password"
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
            </div>

            <!-- Submit -->
            <q-btn
              type="submit"
              unelevated
              no-caps
              :loading="loading"
              label="LOGIN"
              class="submit-btn"
            />

          </q-form>
        </div>

        <!-- Kinetic accent -->
        <div class="accent-bar">
          <div class="accent-black"></div>
          <div class="accent-grey"></div>
          <div class="accent-light"></div>
        </div>
      </div>
    </main>

    <!-- Footer -->
    <div class="footer-divider"></div>
    <footer class="page-footer">
      <span class="footer-copy">&copy; 2024 KINETIC MINIMALISM SYSTEM. ALL RIGHTS RESERVED.</span>
      <div class="footer-links">
        <a href="#" class="footer-link">Support</a>
        <a href="#" class="footer-link">Privacy Policy</a>
        <a href="#" class="footer-link">Terms of Service</a>
      </div>
    </footer>

  </q-page>
</template>
<script setup>
import { useQuasar } from 'quasar'
import { ref } from 'vue'

import { useRouter } from 'vue-router' 
import { api } from 'boot/axios'

const $q = useQuasar()
const router = useRouter() 

const email = ref('')
const password = ref('')
const showPassword = ref(false)
const loading = ref(false)
const errorMessages = ref({
  email: '',
  password: ''
})

const submitData = () => {
  loading.value = true
  api
    .post('login', { email: email.value, password: password.value })
    .then((response) => {
      $q.notify({ type: 'positive', message: 'Login successful' })
      const prefix = process.env.SESSION_PREFIX || 'session_'
      localStorage.setItem(prefix + 'token', response.token)
      const userRole = response.data.role_code || 'M'
      localStorage.setItem(prefix + 'role', userRole)
      if (userRole === 'A') {
        router.push({ name: 'Dashboard Page' })
      } else {
        $q.notify({ type: 'negative', message: 'Access denied. Admin only.' })
        localStorage.removeItem(prefix + 'token')
        localStorage.removeItem(prefix + 'role')
      }
    })
    .catch((error) => {
      errorMessages.value.email = error.messages?.email || ''
      errorMessages.value.password = error.messages?.password || ''
    })
    .finally(() => { loading.value = false })
}
</script>

<style scoped>
.root-page {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background: #f9f9f9;
}

/* ── Top Nav ─────────────────────────────────── */
.top-nav {
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 20px 32px;
}

.nav-brand {
  font-size: 1.1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.nav-divider {
  height: 1px;
  background: #e8e8e8;
}

/* ── Main Area ───────────────────────────────── */
.main-area {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 48px 24px;
}

.form-outer {
  width: 100%;
  max-width: 460px;
}

/* ── Form Card ───────────────────────────────── */
.form-card {
  background: #fff;
  padding: 48px;
  box-shadow: 0 40px 80px -20px rgba(0,0,0,0.08);
  border: 1px solid rgba(0,0,0,0.06);
}

.form-header {
  margin-bottom: 40px;
}

.form-title {
  font-size: 2.2rem;
  font-weight: 900;
  letter-spacing: -1.5px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 8px;
  line-height: 1;
}

.form-sub {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #888;
  margin: 0;
}

/* ── Fields ──────────────────────────────────── */
.form-body {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.field-wrap {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.field-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.field-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #111;
}

.field-input {
  width: 100%;
}

.forgot-link {
  font-size: 0.58rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
  cursor: pointer;
  transition: color 0.15s;
}
.forgot-link:hover { color: #111; }

/* ── Submit ──────────────────────────────────── */
.submit-btn {
  width: 100% !important;
  background: #111 !important;
  color: #fff !important;
  font-size: 0.65rem !important;
  font-weight: 900 !important;
  letter-spacing: 3px !important;
  text-transform: uppercase !important;
  padding: 20px 0 !important;
  border-radius: 0 !important;
  margin-top: 8px;
}

/* ── Accent Bar ──────────────────────────────── */
.accent-bar {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 4px;
  margin-top: 16px;
  opacity: 0.2;
}
.accent-black { height: 4px; background: #111; }
.accent-grey  { height: 4px; background: #555; }
.accent-light { height: 4px; background: #ccc; }

/* ── Footer ──────────────────────────────────── */
.footer-divider {
  height: 1px;
  background: #e0e0e0;
}

.page-footer {
  background: #fafafa;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 12px;
  padding: 20px 32px;
}

.footer-copy {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #bbb;
}

.footer-links {
  display: flex;
  gap: 24px;
}

.footer-link {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #bbb;
  text-decoration: underline;
  text-underline-offset: 3px;
  text-decoration-thickness: 2px;
  transition: color 0.15s;
}
.footer-link:hover { color: #111; }
</style>