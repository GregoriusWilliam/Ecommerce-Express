<template>
  <q-page class="profile-page">

    <!-- Header -->
    <section class="page-header">
      <div class="eyebrow">Account Management</div>
      <h1 class="page-title">Profile Update</h1>
      <div class="title-bar"></div>
    </section>

    <!-- Content Grid -->
    <div class="content-grid">

      <!-- Left: Form Card -->
      <div class="form-card">
        <form @submit.prevent="submitData">

          <!-- Avatar -->
          <div class="avatar-section">
            <div class="avatar-circle">
              <q-icon name="account_circle" size="5rem" color="grey-4" />
            </div>
            <p class="avatar-hint">Profile Photo</p>
          </div>

          <!-- Name -->
          <div class="field-group">
            <label class="field-label">Full Administrator Name</label>
            <input v-model="name" type="text" class="field-input" placeholder="Enter name..." />
            <span v-if="errorMessages.name" class="field-error">{{ errorMessages.name }}</span>
          </div>

          <!-- Email -->
          <div class="field-group">
            <label class="field-label">Registered Email Address</label>
            <input v-model="email" type="email" class="field-input" placeholder="Enter email..." />
            <span v-if="errorMessages.email" class="field-error">{{ errorMessages.email }}</span>
          </div>

          <!-- Role (read-only) -->
          <div class="field-group">
            <label class="field-label">System Privilege</label>
            <div class="role-display">
              <span>{{ isAdmin ? 'Super Administrator' : 'Customer' }}</span>
              <q-icon name="verified_user" size="1rem" />
            </div>
          </div>

          <button type="submit" class="btn-submit">
            Update Identity
            <q-icon name="sync" size="1rem" />
          </button>
        </form>
      </div>

      <!-- Right: Info Panels -->
      <div class="info-panels">

        <!-- Stats Card -->
        <div class="stats-dark">
          <h3 class="stats-eyebrow">Activity Metrics</h3>
          <div class="stat-row">
            <div>
              <p class="stat-sub">Last Login</p>
              <p class="stat-val">Today</p>
            </div>
            <q-icon name="schedule" size="1.3rem" color="grey-7" />
          </div>
          <div class="stat-divider"></div>
          <div class="stat-row">
            <div>
              <p class="stat-sub">Account Status</p>
              <p class="stat-val">Active</p>
            </div>
            <q-icon name="check_circle" size="1.3rem" color="grey-7" />
          </div>
        </div>

        <!-- Security Banner -->
        <div class="security-card">
          <div class="security-header">
            <q-icon name="security" size="1.2rem" />
            <h4 class="security-title">Security Protocol</h4>
          </div>
          <p class="security-text">
            Your account is protected by 256-bit encryption. Ensure your password is changed every 90 days to maintain high-security compliance.
          </p>
          <router-link :to="{ name: isAdmin ? 'Change Password Page' : 'Customer Change Password Page' }" class="security-link">
            Change Password
          </router-link>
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
import { ref, computed } from 'vue'
import { api } from 'boot/axios'

const $q = useQuasar()
const prefix = process.env.SESSION_PREFIX || 'session_'
const isAdmin = computed(() => localStorage.getItem(prefix + 'role') === 'A')

const email = ref('')
const name = ref('')

const errorMessages = ref({
  email: '',
  name: '',
})

const getData = () => {
  api
    .get('profile/detail-update')
    .then((response) => {
      email.value = response.data.email
      name.value = response.data.name
    })
    .catch((error) => {
      console.log(error)
    })
}

getData()

const submitData = () => {
  api
    .put('profile/update', {
      email: email.value,
      name: name.value,
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Update Profile success!',
      })
      errorMessages.value.email = ''
      errorMessages.value.name = ''
    })
    .catch((error) => {
      errorMessages.value.email = error.messages?.email || ''
      errorMessages.value.name = error.messages?.name || ''
    })
}
</script>

<style scoped>
.profile-page {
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

/* ── Avatar ──────────────────────────────────── */
.avatar-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-bottom: 40px;
}

.avatar-circle {
  width: 128px;
  height: 128px;
  background: #e8e8e8;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  margin-bottom: 12px;
}

.avatar-hint {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
  margin: 0;
}

/* ── Fields ──────────────────────────────────── */
.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 24px;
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
  height: 52px;
  background: #f3f3f3;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 0 20px;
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

.field-error {
  font-size: 0.7rem;
  color: #ba1a1a;
  font-weight: 600;
}

.role-display {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #e2e2e2;
  padding: 0 20px;
  height: 52px;
  font-size: 0.75rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #666;
}

.btn-submit {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  background: #111;
  color: #fff;
  border: none;
  padding: 20px;
  font-size: 0.7rem;
  font-weight: 900;
  letter-spacing: 3px;
  text-transform: uppercase;
  cursor: pointer;
  font-family: inherit;
  margin-top: 32px;
  transition: opacity 0.15s;
}
.btn-submit:hover { opacity: 0.8; }

/* ── Info Panels ─────────────────────────────── */
.info-panels {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.stats-dark {
  background: #111;
  padding: 40px;
  color: #fff;
}

.stats-eyebrow {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #666;
  margin: 0 0 28px;
}

.stat-row {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
}

.stat-sub {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #555;
  margin: 0 0 6px;
}

.stat-val {
  font-size: 1.1rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #fff;
  margin: 0;
}

.stat-divider {
  height: 1px;
  background: #222;
  margin: 20px 0;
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
  margin: 0 0 20px;
}

.security-link {
  display: inline-block;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2.5px;
  text-transform: uppercase;
  color: #111;
  text-decoration: none;
  border-bottom: 2px solid #111;
  padding-bottom: 2px;
  transition: color 0.15s;
}
.security-link:hover { color: #555; }

/* ── Footer ──────────────────────────────────── */
.page-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 32px;
  border-top: 1px solid #e8e8e8;
  margin-top: 0;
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

.dot { background: #e2e2e2; }
.dot-sm  { width: 10px; height: 10px; background: #e2e2e2; }
.dot-md  { width: 10px; height: 10px; background: #aaa; }
.dot-lg  { width: 10px; height: 10px; background: #111; }

@media (max-width: 900px) {
  .profile-page { padding: 32px 24px; }
  .content-grid { grid-template-columns: 1fr; }
}
</style>
