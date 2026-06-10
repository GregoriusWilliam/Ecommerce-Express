<template>
  <q-page class="insert-page">

    <!-- Page Header -->
    <div class="page-header">
      <div>
        <div class="page-eyebrow">User Management</div>
        <h1 class="page-title">Add New Admin</h1>
        <div class="page-title-bar"></div>
      </div>
    </div>

    <!-- Form Card -->
    <div class="form-card">

      <!-- Card Header -->
      <div class="card-header">
        <h3 class="card-title">Add New Admin</h3>
        <p class="card-sub">Provide administrative credentials</p>
        <button class="card-close" @click="cancel">
          <q-icon name="close" size="1.2rem" />
        </button>
      </div>

      <!-- Card Body -->
      <form class="card-body" @submit.prevent="submitData">

        <!-- Full Name -->
        <div class="field-group">
          <label class="field-label">Full Name</label>
          <input
            v-model="userName"
            class="field-input"
            type="text"
            placeholder="e.g. Alexander Pierce"
          />
        </div>

        <!-- Email -->
        <div class="field-group">
          <label class="field-label">Email Address</label>
          <input
            v-model="userEmail"
            class="field-input"
            type="email"
            placeholder="admin@projecttraining.com"
          />
        </div>

        <!-- Password + Phone (2-col) -->
        <div class="field-row">
          <div class="field-group">
            <label class="field-label">Password</label>
            <div class="field-input-wrap">
              <input
                v-model="password"
                class="field-input"
                :type="showPassword ? 'text' : 'password'"
                placeholder="••••••••"
              />
              <button type="button" class="field-eye" @click="showPassword = !showPassword">
                <q-icon :name="showPassword ? 'visibility_off' : 'visibility'" size="1rem" />
              </button>
            </div>
          </div>

          <div class="field-group">
            <label class="field-label">Phone Number</label>
            <input
              v-model="userPhonenumber"
              class="field-input"
              type="tel"
              placeholder="08xxxxxxxxxx"
            />
          </div>
        </div>

        <!-- Confirm Password -->
        <div class="field-group">
          <label class="field-label">Confirm Password</label>
          <div class="field-input-wrap">
            <input
              v-model="confirmPassword"
              class="field-input"
              :type="showConfirm ? 'text' : 'password'"
              placeholder="••••••••"
            />
            <button type="button" class="field-eye" @click="showConfirm = !showConfirm">
              <q-icon :name="showConfirm ? 'visibility_off' : 'visibility'" size="1rem" />
            </button>
          </div>
        </div>

        <!-- Footer -->
        <div class="card-footer">
          <button type="button" class="btn-cancel" @click="cancel">CANCEL</button>
          <button type="submit" class="btn-save">SAVE</button>
        </div>

      </form>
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

const userName = ref('')
const userEmail = ref('')
const password = ref('')
const confirmPassword = ref('')
const userPhonenumber = ref('')
const showPassword = ref(false)
const showConfirm = ref(false)

const cancel = () => {
  $q.dialog({
    title: 'Cancel Insertion',
    message: 'Are you sure you want to cancel?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    router.push({ name: 'Admin Page' })
  })
}

const submitData = () => {
  api.post('user/insert', {
    userName: userName.value,
    userEmail: userEmail.value,
    userPassword: password.value,
    passwordConfirmation: confirmPassword.value,
    userPhonenumber: userPhonenumber.value
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Admin inserted successfully!'
    })
    router.push({ name: 'Admin Page' })
  })
  .catch((error) => {
    const errors = error.messages || {}
    const messages = Object.values(errors).filter(Boolean)
    if (messages.length > 0) {
      messages.forEach(msg => {
        $q.notify({ type: 'negative', position: 'top', message: msg })
      })
    } else {
      $q.notify({ type: 'negative', position: 'top', message: 'Failed to insert admin' })
    }
  })
}
</script>

<style scoped>
.insert-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Page Header ───────────────────────────── */
.page-header {
  margin-bottom: 40px;
}

.page-eyebrow {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
  margin-bottom: 8px;
}

.page-title {
  font-size: 2.8rem;
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 12px;
  line-height: 1;
}

.page-title-bar {
  width: 96px;
  height: 8px;
  background: #111;
}

/* ── Form Card ─────────────────────────────── */
.form-card {
  background: #fff;
  max-width: 560px;
  box-shadow: 0 40px 60px -15px rgba(0, 0, 0, 0.15);
  position: relative;
}

.card-header {
  padding: 32px 32px 24px;
  border-bottom: 1px solid #f3f3f3;
}

.card-title {
  font-size: 1.4rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 4px;
}

.card-sub {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
  margin: 0;
}

.card-close {
  position: absolute;
  top: 28px;
  right: 28px;
  background: none;
  border: none;
  color: #aaa;
  cursor: pointer;
  transition: color 0.15s;
  font-family: inherit;
}

.card-close:hover {
  color: #111;
}

/* ── Card Body ─────────────────────────────── */
.card-body {
  padding: 32px;
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.field-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
}

.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.field-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.field-input-wrap {
  position: relative;
}

.field-input-wrap .field-input {
  width: 100%;
  padding-right: 40px;
}

.field-input {
  width: 100%;
  height: 48px;
  background: #f3f3f3;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 0 16px;
  font-size: 0.875rem;
  font-family: inherit;
  color: #111;
  outline: none;
  transition: border-color 0.15s;
  box-sizing: border-box;
}

.field-input:focus {
  border-bottom-color: #111;
}

.field-input::placeholder {
  color: #bbb;
}

.field-eye {
  position: absolute;
  right: 12px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #aaa;
  cursor: pointer;
  transition: color 0.15s;
}

.field-eye:hover {
  color: #111;
}

/* ── Card Footer ───────────────────────────── */
.card-footer {
  background: #f3f3f3;
  margin: 8px -32px -32px;
  padding: 24px 32px;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

.btn-cancel {
  padding: 12px 28px;
  background: transparent;
  border: 2px solid #111;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
  cursor: pointer;
  font-family: inherit;
  transition: background 0.15s, color 0.15s;
}

.btn-cancel:hover {
  background: #111;
  color: #fff;
}

.btn-save {
  padding: 12px 36px;
  background: #111;
  border: none;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #fff;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
}

.btn-save:hover {
  opacity: 0.8;
}
</style>