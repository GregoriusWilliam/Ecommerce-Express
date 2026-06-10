<template>
  <q-page class="admin-page">

    <!-- Page Header -->
    <div class="page-header">
      <div>
        <div class="page-eyebrow">Management</div>
        <h1 class="page-title">User List</h1>
      </div>
      <div class="header-actions">
        <div class="search-wrap">
          <q-icon name="search" size="1rem" class="search-icon" />
          <input
            v-model="search"
            class="search-input"
            placeholder="Search users..."
          />
        </div>
        <button class="add-btn" @click="showModal = true">
          + ADD ADMIN
        </button>
      </div>
    </div>

    <!-- Table -->
    <div class="table-wrap">
      <table class="user-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Role</th>
            <th>Phone Number</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="row in paginatedData" :key="row.id">
            <td class="td-id">{{ String(row.id).substring(0, 8) }}...</td>
            <td class="td-name">{{ row.name }}</td>
            <td class="td-email">{{ row.email }}</td>
            <td>
              <span :class="['role-badge', row.role_code === 'A' ? 'role-admin' : 'role-member']">
                {{ row.role_code === 'A' ? 'Admin' : 'Customer' }}
              </span>
            </td>
            <td>{{ row.phone_number }}</td>
            <td class="td-action">
              <button class="action-btn action-edit" @click="openEditModal(row)">EDIT</button>
              <button class="action-btn action-delete" @click="deleteData(row.id)">DELETE</button>
            </td>
          </tr>
          <tr v-if="filteredData.length === 0">
            <td colspan="6" class="td-empty">No users found.</td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Pagination -->
    <div class="pagination-bar">
      <span class="pagination-info">
        Showing {{ filteredData.length === 0 ? 0 : (currentPage - 1) * pageSize + 1 }}–{{ Math.min(currentPage * pageSize, filteredData.length) }} of {{ filteredData.length }} Users
      </span>
      <div class="pagination-btns">
        <button
          v-for="page in totalPages"
          :key="page"
          :class="['page-btn', { 'page-btn--active': page === currentPage }]"
          @click="currentPage = page"
        >{{ page }}</button>
      </div>
    </div>

    <!-- Edit User Modal -->
    <teleport to="body">
      <div v-if="showEditModal" class="modal-overlay" @click.self="showEditModal = false">
        <div class="modal-card">

          <div class="modal-header">
            <div>
              <h3 class="modal-title">Edit User</h3>
              <p class="modal-sub">Update user information</p>
            </div>
            <button class="modal-close" @click="showEditModal = false">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>

          <form class="modal-body" @submit.prevent="submitEdit">

            <div class="field-group">
              <label class="field-label">Full Name</label>
              <input v-model="editForm.userName" class="field-input" type="text" placeholder="Full name" />
            </div>

            <div class="field-group">
              <label class="field-label">Email Address</label>
              <input v-model="editForm.userEmail" class="field-input" type="email" placeholder="Email" />
            </div>

            <div class="field-group">
              <label class="field-label">Role</label>
              <select v-model="editForm.roleId" class="field-input field-select">
                <option v-for="role in availableRoles" :key="role.role_id" :value="role.role_id">
                  {{ role.role_code === 'A' ? 'Admin' : 'Customer' }}
                </option>
              </select>
            </div>

            <div class="modal-footer">
              <button type="button" class="btn-cancel" @click="showEditModal = false">CANCEL</button>
              <button type="submit" class="btn-save">SAVE</button>
            </div>

          </form>
        </div>
      </div>
    </teleport>

    <!-- Add Admin Modal -->
    <teleport to="body">
      <div v-if="showModal" class="modal-overlay" @click.self="showModal = false">
        <div class="modal-card">

          <div class="modal-header">
            <div>
              <h3 class="modal-title">Add New Admin</h3>
              <p class="modal-sub">Provide administrative credentials</p>
            </div>
            <button class="modal-close" @click="showModal = false">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>

          <form class="modal-body" @submit.prevent="submitInsert">

            <div class="field-group">
              <label class="field-label">Full Name</label>
              <input v-model="form.userName" class="field-input" type="text" placeholder="e.g. Alexander Pierce" />
            </div>

            <div class="field-group">
              <label class="field-label">Email Address</label>
              <input v-model="form.userEmail" class="field-input" type="email" placeholder="admin@projecttraining.com" />
            </div>

            <div class="field-row">
              <div class="field-group">
                <label class="field-label">Password</label>
                <div class="field-input-wrap">
                  <input v-model="form.password" class="field-input" :type="showPassword ? 'text' : 'password'" placeholder="••••••••" />
                  <button type="button" class="field-eye" @click="showPassword = !showPassword">
                    <q-icon :name="showPassword ? 'visibility_off' : 'visibility'" size="1rem" />
                  </button>
                </div>
              </div>
              <div class="field-group">
                <label class="field-label">Phone Number</label>
                <input v-model="form.userPhonenumber" class="field-input" type="tel" placeholder="08xxxxxxxxxx" />
              </div>
            </div>

            <div class="field-group">
              <label class="field-label">Confirm Password</label>
              <div class="field-input-wrap">
                <input v-model="form.confirmPassword" class="field-input" :type="showConfirm ? 'text' : 'password'" placeholder="••••••••" />
                <button type="button" class="field-eye" @click="showConfirm = !showConfirm">
                  <q-icon :name="showConfirm ? 'visibility_off' : 'visibility'" size="1rem" />
                </button>
              </div>
            </div>

            <div class="modal-footer">
              <button type="button" class="btn-cancel" @click="showModal = false">CANCEL</button>
              <button type="submit" class="btn-save">SAVE</button>
            </div>

          </form>
        </div>
      </div>
    </teleport>

  </q-page>
</template>

<script setup>
import { ref, computed } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'

const $q = useQuasar()
const data = ref([])
const search = ref('')
const currentPage = ref(1)
const pageSize = 10

// ── Insert Modal ─────────────────────────────
const showModal = ref(false)
const showPassword = ref(false)
const showConfirm = ref(false)
const form = ref({ userName: '', userEmail: '', password: '', confirmPassword: '', userPhonenumber: '' })

// ── Edit Modal ────────────────────────────────
const showEditModal = ref(false)
const editForm = ref({ id: '', userName: '', userEmail: '', roleId: '' })
const availableRoles = computed(() => {
  const seen = new Set()
  return data.value.filter(row => {
    if (seen.has(row.role_id)) return false
    seen.add(row.role_id)
    return true
  }).map(row => ({ role_id: row.role_id, role_code: row.role_code }))
})

const openEditModal = (row) => {
  editForm.value = { id: row.id, userName: row.name, userEmail: row.email, roleId: row.role_id }
  showEditModal.value = true
}

const submitEdit = () => {
  api.put('/user/update/' + editForm.value.id, {
    userName: editForm.value.userName,
    userEmail: editForm.value.userEmail,
    roleId: editForm.value.roleId
  })
  .then(() => {
    $q.notify({ type: 'positive', position: 'top', message: 'User updated successfully!' })
    showEditModal.value = false
    getData()
  })
  .catch((error) => {
    const errors = error.messages || {}
    const messages = Object.values(errors).filter(Boolean)
    if (messages.length > 0) {
      messages.forEach(msg => $q.notify({ type: 'negative', position: 'top', message: msg }))
    } else {
      $q.notify({ type: 'negative', position: 'top', message: 'Failed to update user' })
    }
  })
}

const submitInsert = () => {
  api.post('user/insert', {
    userName: form.value.userName,
    userEmail: form.value.userEmail,
    userPassword: form.value.password,
    passwordConfirmation: form.value.confirmPassword,
    userPhonenumber: form.value.userPhonenumber
  })
  .then(() => {
    $q.notify({ type: 'positive', position: 'top', message: 'Admin inserted successfully!' })
    showModal.value = false
    form.value = { userName: '', userEmail: '', password: '', confirmPassword: '', userPhonenumber: '' }
    getData()
  })
  .catch((error) => {
    const errors = error.messages || {}
    const messages = Object.values(errors).filter(Boolean)
    if (messages.length > 0) {
      messages.forEach(msg => $q.notify({ type: 'negative', position: 'top', message: msg }))
    } else {
      $q.notify({ type: 'negative', position: 'top', message: 'Failed to insert admin' })
    }
  })
}

const getData = () => {
  api.get('/user/')
    .then(response => {
      data.value = response.data
    })
    .catch((error) => {
      console.error('error fetching data:', error)
    })
}
getData()

const filteredData = computed(() => {
  const q = search.value.toLowerCase()
  if (!q) return data.value
  return data.value.filter(row =>
    (row.name || '').toLowerCase().includes(q) ||
    (row.email || '').toLowerCase().includes(q) ||
    (row.phone_number || '').toLowerCase().includes(q)
  )
})

const totalPages = computed(() => Math.max(1, Math.ceil(filteredData.value.length / pageSize)))

const paginatedData = computed(() => {
  const start = (currentPage.value - 1) * pageSize
  return filteredData.value.slice(start, start + pageSize)
})

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to delete this user?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`user/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'User deleted successfully!' })
        getData()
      })
      .catch((error) => {
        $q.notify({ type: 'negative', message: 'Failed to delete user' })
        console.error(error)
      })
  })
}
</script>

<style scoped>
.admin-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Modal ─────────────────────────────────── */
.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(26, 28, 28, 0.45);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
  z-index: 1000;
}

.modal-card {
  background: #fff;
  width: 100%;
  max-width: 540px;
  box-shadow: 0 40px 60px -15px rgba(0, 0, 0, 0.25);
  position: relative;
}

.modal-header {
  padding: 32px 32px 24px;
  border-bottom: 1px solid #f3f3f3;
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
}

.modal-title {
  font-size: 1.4rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 4px;
}

.modal-sub {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
  margin: 0;
}

.modal-close {
  background: none;
  border: none;
  color: #aaa;
  cursor: pointer;
  transition: color 0.15s;
  font-family: inherit;
  flex-shrink: 0;
}

.modal-close:hover {
  color: #111;
}

.modal-body {
  padding: 32px;
  display: flex;
  flex-direction: column;
  gap: 20px;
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

.field-select {
  appearance: none;
  cursor: pointer;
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

.modal-footer {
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

/* ── Page Header ───────────────────────────── */
.page-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 40px;
  gap: 24px;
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
  margin: 0;
  line-height: 1;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 16px;
}

.search-wrap {
  display: flex;
  align-items: center;
  gap: 10px;
  background: #f3f3f3;
  padding: 10px 16px;
  border-bottom: 2px solid #e0e0e0;
  transition: border-color 0.15s;
}

.search-wrap:focus-within {
  border-bottom-color: #111;
}

.search-icon {
  color: #aaa;
}

.search-input {
  background: none;
  border: none;
  outline: none;
  font-size: 0.8rem;
  font-family: inherit;
  color: #111;
  width: 220px;
}

.search-input::placeholder {
  color: #bbb;
}

.add-btn {
  display: inline-block;
  background: #111;
  color: #fff;
  padding: 11px 24px;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  text-decoration: none;
  border: none;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
  white-space: nowrap;
}

.add-btn:hover {
  opacity: 0.8;
}

/* ── Table ─────────────────────────────────── */
.table-wrap {
  background: #fff;
  border: 1px solid #ebebeb;
  overflow-x: auto;
}

.user-table {
  width: 100%;
  border-collapse: collapse;
}

.user-table thead tr {
  border-bottom: 2px solid #111;
}

.user-table th {
  padding: 16px 20px;
  text-align: left;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #555;
}

.user-table tbody tr {
  border-bottom: 1px solid #f3f3f3;
  transition: background 0.1s;
}

.user-table tbody tr:hover {
  background: #fafafa;
}

.user-table td {
  padding: 16px 20px;
  font-size: 0.85rem;
  color: #333;
  vertical-align: middle;
}

.td-id {
  font-family: monospace;
  font-size: 0.75rem;
  color: #888;
}

.td-name {
  font-weight: 700;
  color: #111;
}

.td-email {
  color: #555;
}

.td-empty {
  text-align: center;
  color: #bbb;
  padding: 48px 20px !important;
  font-size: 0.8rem;
  letter-spacing: 2px;
  text-transform: uppercase;
}

/* ── Role Badges ───────────────────────────── */
.role-badge {
  display: inline-block;
  padding: 4px 10px;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 1.5px;
  text-transform: uppercase;
}

.role-admin {
  background: #111;
  color: #fff;
}

.role-member {
  background: transparent;
  color: #111;
  border: 1.5px solid #111;
}

/* ── Action Buttons ────────────────────────── */
.td-action {
  display: flex;
  gap: 8px;
}

.action-btn {
  padding: 6px 14px;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  cursor: pointer;
  border: none;
  font-family: inherit;
  text-decoration: none;
  display: inline-block;
  transition: opacity 0.15s;
}

.action-edit {
  background: #111;
  color: #fff;
}

.action-delete {
  background: transparent;
  color: #e00;
  border: 1.5px solid #e00;
}

.action-btn:hover {
  opacity: 0.7;
}

/* ── Pagination ────────────────────────────── */
.pagination-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 24px;
  padding: 0 4px;
}

.pagination-info {
  font-size: 0.7rem;
  color: #888;
  letter-spacing: 1px;
  text-transform: uppercase;
}

.pagination-btns {
  display: flex;
  gap: 4px;
}

.page-btn {
  width: 36px;
  height: 36px;
  background: #fff;
  border: 1px solid #ebebeb;
  font-size: 0.75rem;
  font-weight: 700;
  color: #555;
  cursor: pointer;
  font-family: inherit;
  transition: background 0.1s, color 0.1s;
}

.page-btn:hover {
  background: #f3f3f3;
}

.page-btn--active {
  background: #111;
  color: #fff;
  border-color: #111;
}
</style>
