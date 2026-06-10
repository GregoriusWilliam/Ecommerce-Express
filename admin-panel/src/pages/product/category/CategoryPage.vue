<template>
  <q-page class="cat-page">

    <!-- Page Header -->
    <div class="page-header">
      <div>
        <div class="page-eyebrow">Management</div>
        <h1 class="page-title">Product Category</h1>
      </div>
      <div class="page-actions">
        <button class="btn-primary" @click="showInsertModal = true">INSERT PRODUCT CATEGORY</button>
        <router-link :to="{ name: 'Product Category Sortable Page' }" class="btn-outline">
          <q-icon name="sort" size="1rem" />
          PRODUCT CATEGORY SORT
        </router-link>
      </div>
    </div>

    <!-- Table -->
    <div class="table-card">
      <div class="table-wrap">
        <table class="cat-table">
          <thead>
            <tr>
              <th>Name</th>
              <th>Show / Hide</th>
              <th class="th-right">Action</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="row in data" :key="row.id">
              <td class="td-name">
                <div class="name-cell">
                  <div class="name-icon"><q-icon name="category" size="1.1rem" /></div>
                  <span>{{ row.name }}</span>
                </div>
              </td>
              <td>
                <label class="toggle">
                  <input type="checkbox" :checked="row.show" @change="toggleShow(row)" />
                  <span class="toggle-track"></span>
                  <span class="toggle-label">{{ row.show ? 'SHOW' : 'HIDE' }}</span>
                </label>
              </td>
              <td class="td-action">
                <div class="action-wrap">
                  <button class="action-edit" @click="openEdit(row)">EDIT</button>
                  <button class="action-delete" @click="deleteData(row.id)">DELETE</button>
                </div>
              </td>
            </tr>
            <tr v-if="data.length === 0 && !loading">
              <td colspan="3" class="td-empty">No categories found.</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination Footer -->
      <div class="table-footer">
        <span class="footer-info">TOTAL {{ pagination.rowsNumber }} RECORDS</span>
        <div class="pagination-btns">
          <button class="pg-btn" :disabled="pagination.page <= 1" @click="changePage(pagination.page - 1)">
            <q-icon name="chevron_left" />
          </button>
          <button
            v-for="p in totalPages"
            :key="p"
            :class="['pg-btn', { 'pg-btn--active': p === pagination.page }]"
            @click="changePage(p)"
          >{{ p }}</button>
          <button class="pg-btn" :disabled="pagination.page >= totalPages" @click="changePage(pagination.page + 1)">
            <q-icon name="chevron_right" />
          </button>
        </div>
      </div>
    </div>

    <!-- Insert Modal -->
    <teleport to="body">
      <div v-if="showInsertModal" class="modal-overlay" @click.self="showInsertModal = false">
        <div class="modal-card">
          <div class="modal-header">
            <div>
              <h3 class="modal-title">Insert Product Category</h3>
              <p class="modal-sub">Add a new category to the catalog</p>
            </div>
            <button class="modal-close" @click="showInsertModal = false">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form class="modal-body" @submit.prevent="submitInsert">
            <div class="field-group">
              <label class="field-label">Category Title</label>
              <input v-model="insertForm.title" class="field-input" type="text" placeholder="e.g. Shoes" />
            </div>
            <div class="field-group">
              <label class="field-label">Visibility</label>
              <div class="radio-group">
                <label class="radio-option">
                  <input type="radio" v-model="insertForm.show" :value="true" />
                  <span>Show</span>
                </label>
                <label class="radio-option">
                  <input type="radio" v-model="insertForm.show" :value="false" />
                  <span>Hide</span>
                </label>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn-cancel" @click="showInsertModal = false">CANCEL</button>
              <button type="submit" class="btn-save">SAVE</button>
            </div>
          </form>
        </div>
      </div>
    </teleport>

    <!-- Edit Modal -->
    <teleport to="body">
      <div v-if="showEditModal" class="modal-overlay" @click.self="showEditModal = false">
        <div class="modal-card">
          <div class="modal-header">
            <div>
              <h3 class="modal-title">Edit Category</h3>
              <p class="modal-sub">Update category information</p>
            </div>
            <button class="modal-close" @click="showEditModal = false">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form class="modal-body" @submit.prevent="submitEdit">
            <div class="field-group">
              <label class="field-label">Category Title</label>
              <input v-model="editForm.title" class="field-input" type="text" placeholder="e.g. Shoes" />
            </div>
            <div class="field-group">
              <label class="field-label">Visibility</label>
              <div class="radio-group">
                <label class="radio-option">
                  <input type="radio" v-model="editForm.show" :value="true" />
                  <span>Show</span>
                </label>
                <label class="radio-option">
                  <input type="radio" v-model="editForm.show" :value="false" />
                  <span>Hide</span>
                </label>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn-cancel" @click="showEditModal = false">CANCEL</button>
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
const loading = ref(false)
const pagination = ref({ page: 1, rowsPerPage: 10, sortBy: '', descending: false, rowsNumber: 0 })
const filter = ref('')

const totalPages = computed(() => Math.max(1, Math.ceil(pagination.value.rowsNumber / pagination.value.rowsPerPage)))

const getData = () => {
  loading.value = true
  api.get('/product-category', {
    params: {
      page: pagination.value.page,
      rowsPerPage: pagination.value.rowsPerPage,
      sortBy: pagination.value.sortBy,
      descending: pagination.value.descending,
      filter: filter.value,
    }
  }).then(response => {
    data.value = response.data
    pagination.value.rowsNumber = response.totalData
  }).catch(error => {
    console.error(error)
  }).finally(() => {
    loading.value = false
  })
}
getData()

const changePage = (page) => {
  pagination.value.page = page
  getData()
}

const toggleShow = (row) => {
  api.put('product-category/update/' + row.id, { title: row.name, show: !row.show })
    .then(() => { getData() })
    .catch(() => { $q.notify({ type: 'negative', position: 'top', message: 'Failed to update visibility' }) })
}

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to delete this product category?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`product-category/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Product Category deleted successfully!' })
        getData()
      })
      .catch(() => { $q.notify({ type: 'negative', message: 'Failed to delete Category' }) })
  })
}

// ── Insert Modal ─────────────────────────────────
const showInsertModal = ref(false)
const insertForm = ref({ title: '', show: true })

const submitInsert = () => {
  api.post('product-category/insert', { title: insertForm.value.title, show: insertForm.value.show })
    .then(() => {
      $q.notify({ type: 'positive', position: 'top', message: 'Product Category inserted successfully!' })
      showInsertModal.value = false
      insertForm.value = { title: '', show: true }
      getData()
    })
    .catch((error) => {
      const errors = error.messages || {}
      const messages = Object.values(errors).filter(Boolean)
      if (messages.length > 0) {
        messages.forEach(msg => $q.notify({ type: 'negative', position: 'top', message: msg }))
      } else {
        $q.notify({ type: 'negative', position: 'top', message: 'Failed to insert category' })
      }
    })
}

// ── Edit Modal ───────────────────────────────────
const showEditModal = ref(false)
const editForm = ref({ id: '', title: '', show: true })

const openEdit = (row) => {
  editForm.value = { id: row.id, title: row.name, show: row.show }
  showEditModal.value = true
}

const submitEdit = () => {
  api.put('product-category/update/' + editForm.value.id, { title: editForm.value.title, show: editForm.value.show })
    .then(() => {
      $q.notify({ type: 'positive', position: 'top', message: 'Product Category updated successfully!' })
      showEditModal.value = false
      getData()
    })
    .catch((error) => {
      const errors = error.messages || {}
      const messages = Object.values(errors).filter(Boolean)
      if (messages.length > 0) {
        messages.forEach(msg => $q.notify({ type: 'negative', position: 'top', message: msg }))
      } else {
        $q.notify({ type: 'negative', position: 'top', message: 'Failed to update category' })
      }
    })
}
</script>

<style scoped>
.cat-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ─────────────────────────────────── */
.page-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 40px;
  gap: 24px;
  flex-wrap: wrap;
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

.page-actions {
  display: flex;
  gap: 12px;
  align-items: center;
  flex-wrap: wrap;
}

.btn-primary {
  background: #111;
  color: #fff;
  border: none;
  padding: 14px 28px;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
  white-space: nowrap;
}

.btn-primary:hover { opacity: 0.8; }

.btn-outline {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  border: 2px solid #111;
  color: #111;
  padding: 12px 24px;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  text-decoration: none;
  cursor: pointer;
  transition: background 0.15s, color 0.15s;
  white-space: nowrap;
}

.btn-outline:hover {
  background: #111;
  color: #fff;
}

/* ── Table Card ─────────────────────────────── */
.table-card {
  background: #fff;
  border: 1px solid #ebebeb;
}

.table-wrap { overflow-x: auto; }

.cat-table {
  width: 100%;
  border-collapse: collapse;
}

.cat-table thead tr {
  background: #f9f9f9;
  border-bottom: 2px solid #111;
}

.cat-table th {
  padding: 16px 32px;
  text-align: left;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.th-right { text-align: right; }

.cat-table tbody tr {
  border-bottom: 1px solid #f3f3f3;
  transition: background 0.1s;
}

.cat-table tbody tr:hover { background: #fafafa; }

.cat-table td {
  padding: 28px 32px;
  font-size: 0.875rem;
  color: #333;
  vertical-align: middle;
}

.td-name { }

.name-cell {
  display: flex;
  align-items: center;
  gap: 16px;
}

.name-icon {
  width: 48px;
  height: 48px;
  background: #f3f3f3;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  color: #aaa;
}

.name-cell span {
  font-size: 1rem;
  font-weight: 800;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

/* ── Toggle ─────────────────────────────────── */
.toggle {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
}

.toggle input { display: none; }

.toggle-track {
  width: 44px;
  height: 24px;
  background: #ddd;
  position: relative;
  transition: background 0.2s;
  flex-shrink: 0;
}

.toggle-track::after {
  content: '';
  position: absolute;
  top: 2px;
  left: 2px;
  width: 20px;
  height: 20px;
  background: #fff;
  border: 1px solid #ccc;
  transition: transform 0.2s;
}

.toggle input:checked ~ .toggle-track {
  background: #22c55e;
}

.toggle input:checked ~ .toggle-track::after {
  transform: translateX(20px);
  border-color: #16a34a;
}

.toggle-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #555;
}

/* ── Action Buttons ─────────────────────────── */
.td-action {
  text-align: right;
  padding-right: 0 !important;
}

.action-wrap {
  display: inline-flex;
  align-items: center;
  justify-content: flex-end;
  gap: 10px;
  padding-right: 32px;
}

.action-edit,
.action-delete {
  padding: 8px 20px;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  cursor: pointer;
  font-family: inherit;
  transition: background 0.15s, color 0.15s;
}

.action-edit {
  background: transparent;
  border: 2px solid #111;
  color: #111;
}

.action-edit:hover {
  background: #111;
  color: #fff;
}

.action-delete {
  background: transparent;
  border: 2px solid #ba1a1a;
  color: #ba1a1a;
}

.action-delete:hover {
  background: #ba1a1a;
  color: #fff;
}

.td-empty {
  text-align: center;
  color: #bbb;
  padding: 48px !important;
  font-size: 0.75rem;
  letter-spacing: 2px;
  text-transform: uppercase;
}

/* ── Pagination Footer ───────────────────────── */
.table-footer {
  background: #f9f9f9;
  padding: 20px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-top: 1px solid #ebebeb;
  gap: 16px;
}

.footer-info {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
}

.pagination-btns {
  display: flex;
  gap: 4px;
}

.pg-btn {
  width: 40px;
  height: 40px;
  border: 1px solid #e0e0e0;
  background: #fff;
  font-size: 0.75rem;
  font-weight: 700;
  color: #555;
  cursor: pointer;
  font-family: inherit;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: background 0.1s;
}

.pg-btn:hover:not(:disabled) { background: #f3f3f3; }
.pg-btn:disabled { opacity: 0.3; cursor: default; }

.pg-btn--active {
  background: #111;
  color: #fff;
  border-color: #111;
}

/* ── Modals ─────────────────────────────────── */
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
  max-width: 480px;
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
  font-size: 1.3rem;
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
  font-family: inherit;
  transition: color 0.15s;
  flex-shrink: 0;
}

.modal-close:hover { color: #111; }

.modal-body {
  padding: 32px;
  display: flex;
  flex-direction: column;
  gap: 24px;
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

.field-input:focus { border-bottom-color: #111; }
.field-input::placeholder { color: #bbb; }

.radio-group {
  display: flex;
  gap: 24px;
}

.radio-option {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  font-size: 0.8rem;
  font-weight: 700;
  color: #555;
}

.radio-option input { cursor: pointer; accent-color: #111; }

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

.btn-cancel:hover { background: #111; color: #fff; }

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

.btn-save:hover { opacity: 0.8; }
</style>
