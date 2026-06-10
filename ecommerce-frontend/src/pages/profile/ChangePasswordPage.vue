<template>
  <q-page class="pwd-page">

    <!-- Header -->
    <section class="page-header">
      <div class="eyebrow">Account Management</div>
      <h1 class="page-title">Change Password</h1>
      <div class="title-bar"></div>
    </section>

    <!-- Content Grid -->
    <div class="content-grid">

      <!-- Left: Form Card -->
      <div class="form-card">
        <form @submit.prevent="submitData">

          <!-- Old Password -->
          <div class="field-group">
            <label class="field-label">Current Password</label>
            <div class="input-wrap">
              <input
                v-model="oldPassword"
                :type="showOld ? 'text' : 'password'"
                class="field-input"
                placeholder="Enter current password..."
              />
              <button type="button" class="eye-btn" @click="showOld = !showOld">
                <q-icon :name="showOld ? 'visibility_off' : 'visibility'" size="1rem" />
              </button>
            </div>
            <span v-if="errorMessages.oldPassword" class="field-error">{{ errorMessages.oldPassword }}</span>
          </div>

          <!-- New Password -->
          <div class="field-group">
            <label class="field-label">New Password</label>
            <div class="input-wrap">
              <input
                v-model="password"
                :type="showNew ? 'text' : 'password'"
                class="field-input"
                placeholder="Enter new password..."
              />
              <button type="button" class="eye-btn" @click="showNew = !showNew">
                <q-icon :name="showNew ? 'visibility_off' : 'visibility'" size="1rem" />
              </button>
            </div>
            <span v-if="errorMessages.password" class="field-error">{{ errorMessages.password }}</span>
          </div>

          <!-- Confirm Password -->
          <div class="field-group">
            <label class="field-label">Confirm New Password</label>
            <div class="input-wrap">
              <input
                v-model="confirmPassword"
                :type="showConfirm ? 'text' : 'password'"
                class="field-input"
                placeholder="Confirm new password..."
              />
              <button type="button" class="eye-btn" @click="showConfirm = !showConfirm">
                <q-icon :name="showConfirm ? 'visibility_off' : 'visibility'" size="1rem" />
              </button>
            </div>
            <span v-if="errorMessages.confirmPassword" class="field-error">{{ errorMessages.confirmPassword }}</span>
          </div>

          <div class="form-actions">
            <button type="button" class="btn-cancel" @click="cancel">CANCEL</button>
            <button type="submit" class="btn-submit">
              Update Password
              <q-icon name="lock_reset" size="1rem" />
            </button>
          </div>
        </form>
      </div>

      <!-- Right: Info Panel -->
      <div class="info-panel">

        <!-- Password Rules -->
        <div class="rules-card">
          <div class="rules-header">
            <q-icon name="lock" size="1.2rem" />
            <h4 class="rules-title">Password Requirements</h4>
          </div>
          <ul class="rules-list">
            <li>Minimum 8 characters</li>
            <li>At least one uppercase letter</li>
            <li>At least one number</li>
            <li>Avoid using personal information</li>
          </ul>
        </div>

        <!-- Security Banner -->
        <div class="security-card">
          <div class="security-header">
            <q-icon name="security" size="1.2rem" />
            <h4 class="security-title">Security Protocol</h4>
          </div>
          <p class="security-text">
            Your account is protected by 256-bit encryption. Change your password every 90 days to maintain high-security compliance within the administrative portal.
          </p>
        </div>

      </div>
    </div>

    <!-- Footer -->
    <footer class="page-footer">
      <span class="footer-copy">© 2024 Kinetic Sportswear Systems</span>
      <div class="footer-dots">
        <div class="dot dot-sm"></div>
        <div class="dot dot-md"></div>
        <div class="dot dot-lg"></div>
      </div>
    </footer>

  </q-page>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { api } from 'boot/axios'

const prefix = process.env.SESSION_PREFIX || 'session_'
const isAdmin = localStorage.getItem(prefix + 'role') === 'A'

const $q = useQuasar()
const router = useRouter()

const password = ref('')
const confirmPassword = ref('')
const oldPassword = ref('')
const showOld = ref(false)
const showNew = ref(false)
const showConfirm = ref(false)

const errorMessages = ref({
  oldPassword: '',
  password: '',
  confirmPassword: '',
})

const cancel = () => {
  router.push({ name: isAdmin ? 'Admin Page' : 'Customer Page' })
}

const submitData = () => {
  api.put('profile/change-password', {
    oldPassword: oldPassword.value,
    password: password.value,
    passwordConfirmation: confirmPassword.value,
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Change Password success!'
    })
    oldPassword.value = ''
    password.value = ''
    confirmPassword.value = ''
    router.push({ name: isAdmin ? 'Admin Page' : 'Customer Page' })
  })
  .catch((error) => {
    errorMessages.value.oldPassword = error.messages?.oldPassword || ''
    errorMessages.value.password = error.messages?.password || ''
    errorMessages.value.confirmPassword = error.messages?.passwordConfirmation || ''
  })
}
</script>

<style scoped>
.pwd-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ──────────────────────────────────── */
.page-header {
  margin-bottom: 48px;
}

.eyebrow {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 4px;
  text-transform: uppercase;
  color: #aaa;
  margin-bottom: 16px;
}

.page-title {
  font-size: 4rem;
  font-weight: 900;
  letter-spacing: -3px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 24px;
  line-height: 1;
}

.title-bar {
  width: 96px;
  height: 4px;
  background: #111;
}

/* ── Grid ────────────────────────────────────── */
.content-grid {
  display: grid;
  grid-template-columns: 7fr 5fr;
  gap: 32px;
  align-items: start;
  margin-bottom: 48px;
}

/* ── Form Card ───────────────────────────────── */
.form-card {
  background: #fff;
  padding: 48px;
  border: 1px solid #ebebeb;
}

/* ── Fields ──────────────────────────────────── */
.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 28px;
}

.field-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #111;
}

.input-wrap {
  position: relative;
  display: flex;
  align-items: center;
}

.field-input {
  width: 100%;
  height: 52px;
  background: #f3f3f3;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 0 52px 0 20px;
  font-size: 0.875rem;
  font-family: inherit;
  font-weight: 500;
  color: #111;
  outline: none;
  transition: border-color 0.15s;
  box-sizing: border-box;
}
.field-input:focus { border-bottom-color: #111; }
.field-input::placeholder { color: #bbb; }

.eye-btn {
  position: absolute;
  right: 14px;
  background: transparent;
  border: none;
  cursor: pointer;
  color: #aaa;
  display: flex;
  align-items: center;
  padding: 0;
  transition: color 0.15s;
}
.eye-btn:hover { color: #111; }

.field-error {
  font-size: 0.7rem;
  color: #ba1a1a;
  font-weight: 600;
}

/* ── Actions ─────────────────────────────────── */
.form-actions {
  display: flex;
  gap: 12px;
  margin-top: 36px;
}

.btn-cancel {
  padding: 16px 28px;
  background: transparent;
  border: 2px solid #111;
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  cursor: pointer;
  font-family: inherit;
  transition: background 0.15s, color 0.15s;
}
.btn-cancel:hover { background: #111; color: #fff; }

.btn-submit {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  background: #111;
  color: #fff;
  border: none;
  padding: 16px 28px;
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
}
.btn-submit:hover { opacity: 0.8; }

/* ── Info Panel ──────────────────────────────── */
.info-panel {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.rules-card {
  background: #111;
  padding: 40px;
  color: #fff;
}

.rules-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 24px;
}

.rules-title {
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #fff;
  margin: 0;
}

.rules-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.rules-list li {
  font-size: 0.72rem;
  font-weight: 600;
  color: #aaa;
  padding-left: 16px;
  position: relative;
}

.rules-list li::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 6px;
  height: 6px;
  background: #555;
}

.security-card {
  background: #f3f3f3;
  padding: 40px;
  border-left: 4px solid #111;
}

.security-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.security-title {
  font-size: 0.75rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  margin: 0;
}

.security-text {
  font-size: 0.72rem;
  color: #666;
  line-height: 1.7;
  font-weight: 500;
  margin: 0;
}

/* ── Footer ──────────────────────────────────── */
.page-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 32px;
  border-top: 1px solid #e8e8e8;
}

.footer-copy {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
}

.footer-dots {
  display: flex;
  gap: 10px;
  align-items: center;
}

.dot-sm  { width: 10px; height: 10px; background: #e2e2e2; }
.dot-md  { width: 10px; height: 10px; background: #aaa; }
.dot-lg  { width: 10px; height: 10px; background: #111; }

@media (max-width: 900px) {
  .pwd-page { padding: 32px 24px; }
  .content-grid { grid-template-columns: 1fr; }
}
</style>
