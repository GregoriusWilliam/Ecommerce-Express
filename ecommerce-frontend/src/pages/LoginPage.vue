<template>
  <q-page class="auth-page">
    <!-- Left: Hero Video -->
    <div class="auth-hero">
      <video class="auth-video" autoplay muted loop playsinline>
        <source src="/video/hero.mp4" type="video/mp4" />
      </video>
      <div class="auth-hero-overlay"></div>
      <div class="auth-hero-content">
        <div class="auth-hero-title">The Best Collection</div>
        <div class="auth-hero-sub">Premium quality products crafted for a more energetic you.</div>
      </div>
    </div>

    <!-- Right: Form Panel -->
    <div class="auth-panel">
      <div class="auth-form-wrap">
        <h2 class="auth-title">Log in or create an account</h2>
        <p class="auth-sub">Enter your credentials to sign in.</p>

        <q-form @submit.prevent="submitData" class="auth-form">
          <div class="auth-field-label">Email *</div>
          <q-input
            type="email"
            v-model="email"
            outlined
            dense
            class="auth-input"
            :error="errorMessages.email.length > 0"
            :error-message="errorMessages.email"
          />

          <div class="auth-field-label q-mt-md">Password *</div>
          <q-input
            type="password"
            v-model="password"
            outlined
            dense
            class="auth-input"
            :error="errorMessages.password.length > 0"
            :error-message="errorMessages.password"
          />

          <q-btn
            type="submit"
            unelevated
            no-caps
            label="Continue"
            class="auth-btn q-mt-lg"
          />
        </q-form>

        <div class="auth-footer">
          Forgot your password?
          <span class="auth-link" @click="router.push({ name: 'Forgot Password Page' })">Reset here</span>
        </div>

        <div class="auth-divider"><span>Or</span></div>

        <div class="auth-footer">
          Don't have an account?
          <span class="auth-link" @click="router.push({ name: 'Register Page' })">Register here</span>
        </div>
      </div>
    </div>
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
const errorMessages = ref({
  email: '',
  password: ''
})

const submitData = () => {
  console.log('sending:', { email: email.value, password: password.value })
  api
    .post('login', {
      
      email: email.value,
      password: password.value,
    })
    .then((response) => {
      $q.notify({
        type: 'positive',
        message: 'Login successful',
      })
      
     const prefix = process.env.SESSION_PREFIX || 'session_'
      localStorage.setItem(prefix + 'token', response.token)
      const userRole = response.data.role_code || 'M' 
      localStorage.setItem(prefix + 'role', userRole)
      if (userRole === 'A') {
        router.push({ name: 'Admin Page' }) 
      } else {
        router.push({ name: 'Customer Page' }) 
      }
    })
    
    .catch((error) => {
      errorMessages.value.email = error.messages.email || ''
      errorMessages.value.password = error.messages.password || ''
    })
}
</script>

<style scoped>
.auth-page {
  display: flex;
  min-height: 100vh;
}

/* Left hero */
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

/* Right panel */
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
}

.auth-field-label {
  font-size: 0.85rem;
  font-weight: 600;
  color: #111;
  margin-bottom: 6px;
}

.auth-input {
  width: 100%;
}

.auth-btn {
  width: 100%;
  height: 52px;
  background: #111 !important;
  color: #fff !important;
  font-size: 0.95rem;
  font-weight: 600;
  border-radius: 40px;
  letter-spacing: 0.3px;
}

.auth-divider {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 24px 0;
  color: #aaa;
  font-size: 0.85rem;
}

.auth-divider::before,
.auth-divider::after {
  content: '';
  flex: 1;
  height: 1px;
  background: #e5e5e5;
}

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