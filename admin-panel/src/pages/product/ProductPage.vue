<template>
  <q-page class="prod-page">

    <!-- Header -->
    <section class="page-header">
      <div>
        <h1 class="page-title">Product</h1>
        <div class="page-sub">
          <span>Inventory Management</span>
          <span class="sub-divider"></span>
          <span>{{ pagination.rowsNumber }} Total Items</span>
        </div>
      </div>
      <div class="header-controls">
        <div class="search-wrap">
          <q-icon name="search" class="search-icon" />
          <input
            v-model="filter"
            type="text"
            class="search-input"
            placeholder="Search product..."
            @input="onSearch"
          />
        </div>
        <button class="btn-primary" @click="openInsertDialog = true">
          INSERT PRODUCT
        </button>
      </div>
    </section>

    <!-- Insert Product Dialog -->
    <teleport to="body">
      <div v-if="openInsertDialog" class="dialog-overlay" @click.self="closeInsertDialog">
        <div class="dialog-card">
          <div class="dialog-header">
            <div>
              <div class="dialog-eyebrow">Products</div>
              <h2 class="dialog-title">Insert Product</h2>
            </div>
            <button class="dialog-close" @click="closeInsertDialog">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form @submit.prevent="submitInsert">
            <div class="dialog-body">

              <!-- Title -->
              <div class="field-group">
                <label class="field-label">Title</label>
                <input v-model="ins.title" type="text" class="field-input" placeholder="Product title..." />
                <span v-if="ins.errors.title" class="field-error">{{ ins.errors.title }}</span>
              </div>

              <!-- Description -->
              <div class="field-group">
                <label class="field-label">Description</label>
                <textarea v-model="ins.description" class="field-textarea" rows="3" placeholder="Product description..."></textarea>
                <span v-if="ins.errors.description" class="field-error">{{ ins.errors.description }}</span>
              </div>

              <!-- Category -->
              <div class="field-group">
                <label class="field-label">Category</label>
                <select v-model="ins.category" class="field-select">
                  <option value="">Select a category...</option>
                  <option v-for="opt in categoryOptions" :key="opt.value" :value="opt.value">{{ opt.label }}</option>
                </select>
                <span v-if="ins.errors.category" class="field-error">{{ ins.errors.category }}</span>
              </div>

              <!-- Quantity + Price -->
              <div class="field-row">
                <div class="field-group">
                  <label class="field-label">Quantity</label>
                  <Money3Component v-model="ins.quantity" v-bind="money3NumberOptions" class="field-input" />
                  <span v-if="ins.errors.quantity" class="field-error">{{ ins.errors.quantity }}</span>
                </div>
                <div class="field-group">
                  <label class="field-label">Price</label>
                  <Money3Component v-model="ins.price" v-bind="money3Options" class="field-input" />
                  <span v-if="ins.errors.price" class="field-error">{{ ins.errors.price }}</span>
                </div>
              </div>

              <!-- Images -->
              <div class="field-group">
                <label class="field-label">Product Images</label>
                <label class="file-zone">
                  <input type="file" multiple accept="image/*" class="file-input" @change="handleInsertFiles" />
                  <q-icon name="upload_file" size="2rem" color="grey-4" />
                  <span class="file-zone-text">CLICK TO UPLOAD</span>
                  <span class="file-zone-hint">JPG, PNG, WEBP — multiple allowed</span>
                </label>
              </div>

              <!-- Previews -->
              <div v-if="ins.preview.length > 0" class="preview-grid">
                <div v-for="(src, i) in ins.preview" :key="i" class="preview-item">
                  <img :src="src" alt="preview" class="preview-img" />
                </div>
              </div>

              <!-- Attributes -->
              <div class="field-group">
                <div class="attr-header">
                  <label class="field-label">Attributes <span class="attr-hint">(opsional)</span></label>
                  <button type="button" class="btn-add-attr" @click="ins.attributes.push({ key: '', value: '' })">+ ADD</button>
                </div>
                <div v-for="(attr, i) in ins.attributes" :key="i" class="attr-row">
                  <input v-model="attr.key" type="text" class="field-input attr-key" placeholder="Nama (e.g. ukuran)" />
                  <input v-model="attr.value" type="text" class="field-input attr-val" placeholder="Nilai (e.g. 39,40,41 atau mesh)" />
                  <button type="button" class="btn-remove-attr" @click="ins.attributes.splice(i, 1)"><q-icon name="close" size="0.9rem" /></button>
                </div>
                <div v-if="ins.attributes.length === 0" class="attr-empty">Belum ada atribut. Klik ADD untuk menambah.</div>
              </div>

              <!-- Visibility -->
              <div class="field-group">
                <label class="field-label">Visibility</label>
                <div class="radio-group">
                  <label class="radio-option">
                    <input type="radio" v-model="ins.show" :value="true" /> <span>Show</span>
                  </label>
                  <label class="radio-option">
                    <input type="radio" v-model="ins.show" :value="false" /> <span>Hide</span>
                  </label>
                </div>
              </div>

            </div>
            <div class="dialog-footer">
              <button type="button" class="btn-cancel-dialog" @click="closeInsertDialog">CANCEL</button>
              <button type="submit" class="btn-save">SAVE PRODUCT</button>
            </div>
          </form>
        </div>
      </div>
    </teleport>

    <!-- Update Product Dialog -->
    <teleport to="body">
      <div v-if="openUpdateDialog" class="dialog-overlay" @click.self="closeUpdateDialog">
        <div class="dialog-card">
          <div class="dialog-header">
            <div>
              <div class="dialog-eyebrow">Products</div>
              <h2 class="dialog-title">Update Product</h2>
            </div>
            <button class="dialog-close" @click="closeUpdateDialog">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form @submit.prevent="submitUpdate">
            <div class="dialog-body">

              <!-- Title -->
              <div class="field-group">
                <label class="field-label">Title</label>
                <input v-model="upd.title" type="text" class="field-input" placeholder="Product title..." />
                <span v-if="upd.errors.title" class="field-error">{{ upd.errors.title }}</span>
              </div>

              <!-- Description -->
              <div class="field-group">
                <label class="field-label">Description</label>
                <textarea v-model="upd.description" class="field-textarea" rows="3" placeholder="Product description..."></textarea>
                <span v-if="upd.errors.description" class="field-error">{{ upd.errors.description }}</span>
              </div>

              <!-- Category -->
              <div class="field-group">
                <label class="field-label">Category</label>
                <select v-model="upd.category" class="field-select">
                  <option value="">Select a category...</option>
                  <option v-for="opt in categoryOptions" :key="opt.value" :value="opt.value">{{ opt.label }}</option>
                </select>
                <span v-if="upd.errors.category" class="field-error">{{ upd.errors.category }}</span>
              </div>

              <!-- Quantity + Price -->
              <div class="field-row">
                <div class="field-group">
                  <label class="field-label">Quantity</label>
                  <Money3Component v-model="upd.quantity" v-bind="money3NumberOptions" class="field-input" />
                  <span v-if="upd.errors.quantity" class="field-error">{{ upd.errors.quantity }}</span>
                </div>
                <div class="field-group">
                  <label class="field-label">Price</label>
                  <Money3Component v-model="upd.price" v-bind="money3Options" class="field-input" />
                  <span v-if="upd.errors.price" class="field-error">{{ upd.errors.price }}</span>
                </div>
              </div>

              <!-- Attributes -->
              <div class="field-group">
                <div class="attr-header">
                  <label class="field-label">Attributes <span class="attr-hint">(opsional)</span></label>
                  <button type="button" class="btn-add-attr" @click="upd.attributes.push({ key: '', value: '' })">+ ADD</button>
                </div>
                <div v-for="(attr, i) in upd.attributes" :key="i" class="attr-row">
                  <input v-model="attr.key" type="text" class="field-input attr-key" placeholder="Nama (e.g. ukuran)" />
                  <input v-model="attr.value" type="text" class="field-input attr-val" placeholder="Nilai (e.g. 39,40,41 atau mesh)" />
                  <button type="button" class="btn-remove-attr" @click="upd.attributes.splice(i, 1)"><q-icon name="close" size="0.9rem" /></button>
                </div>
                <div v-if="upd.attributes.length === 0" class="attr-empty">Belum ada atribut. Klik ADD untuk menambah.</div>
              </div>

              <!-- Visibility -->
              <div class="field-group">
                <label class="field-label">Visibility</label>
                <div class="radio-group">
                  <label class="radio-option">
                    <input type="radio" v-model="upd.show" :value="true" /> <span>Show</span>
                  </label>
                  <label class="radio-option">
                    <input type="radio" v-model="upd.show" :value="false" /> <span>Hide</span>
                  </label>
                </div>
              </div>

            </div>
            <div class="dialog-footer">
              <button type="button" class="btn-cancel-dialog" @click="closeUpdateDialog">CANCEL</button>
              <button type="submit" class="btn-save">SAVE CHANGES</button>
            </div>
          </form>
        </div>
      </div>
    </teleport>

    <!-- Stats -->
    <section class="stats-grid">
      <div class="stat-card">
        <p class="stat-label">Total Products</p>
        <h3 class="stat-value">{{ pagination.rowsNumber }}</h3>
      </div>
      <div class="stat-card">
        <p class="stat-label">Visible</p>
        <h3 class="stat-value">{{ visibleCount }}</h3>
      </div>
      <div class="stat-card">
        <p class="stat-label">Hidden</p>
        <h3 class="stat-value">{{ hiddenCount }}</h3>
      </div>
      <div class="stat-card">
        <p class="stat-label">Categories</p>
        <h3 class="stat-value">{{ categoryCount }}</h3>
      </div>
    </section>

    <!-- Table Card -->
    <div class="table-card">
      <div class="table-wrap">
        <table class="prod-table">
          <thead>
            <tr>
              <th>Title</th>
              <th>Category</th>
              <th>Show / Hide</th>
              <th class="th-right">Action</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="loading">
              <td colspan="4" class="td-loading">
                <q-spinner size="2rem" color="grey-6" />
              </td>
            </tr>
            <tr v-for="row in data" :key="row.id">
              <td class="td-title">
                <div class="title-cell">
                  <div class="title-thumb">
                    <img v-if="thumbnails[row.id]" :src="thumbnails[row.id]" alt="thumb" class="thumb-img" />
                    <q-icon v-else name="inventory_2" size="1.3rem" color="grey-5" />
                  </div>
                  <div>
                    <div class="title-name">{{ row.title }}</div>
                  </div>
                </div>
              </td>
              <td>
                <span class="cat-badge">{{ row.category }}</span>
              </td>
              <td>
                <label class="toggle">
                  <input type="checkbox" :checked="row.show" disabled />
                  <span class="toggle-track"></span>
                  <span class="toggle-label">{{ row.show ? 'SHOW' : 'HIDE' }}</span>
                </label>
              </td>
              <td class="td-action">
                <div class="action-wrap">
                  <router-link
                    :to="{ name: 'Product Image Page', params: { id: row.id } }"
                    class="action-icon action-image"
                    title="IMAGE"
                  >
                    <q-icon name="image" size="1.1rem" />
                  </router-link>
                  <button class="action-icon action-edit" title="EDIT" @click="openUpdate(row.id)">
                    <q-icon name="edit" size="1.1rem" />
                  </button>
                  <button class="action-icon action-delete" title="DELETE" @click="deleteData(row.id)">
                    <q-icon name="delete" size="1.1rem" />
                  </button>
                </div>
              </td>
            </tr>
            <tr v-if="!loading && data.length === 0">
              <td colspan="4" class="td-empty">No products found.</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination Footer -->
      <div class="table-footer">
        <div class="footer-info">
          Showing <strong>{{ showingFrom }}–{{ showingTo }}</strong> of {{ pagination.rowsNumber }} items
        </div>
        <div class="pagination-btns">
          <button class="pg-btn" :disabled="pagination.page <= 1" @click="changePage(pagination.page - 1)">
            <q-icon name="chevron_left" />
          </button>
          <button
            v-for="p in visiblePages"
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

  </q-page>
</template>

<script setup>
import { ref, computed } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from 'v-money3'

const $q = useQuasar()

const money3Options = {
  decimal: ',', thousands: '.', prefix: 'Rp ', suffix: '', precision: 0, masked: false,
}
const money3NumberOptions = {
  decimal: ',', thousands: '.', prefix: '', suffix: '', precision: 0, masked: false,
}

const data = ref([])
const loading = ref(false)
const filter = ref('')
const thumbnails = ref({})
const pagination = ref({
  sortBy: '',
  descending: false,
  page: 1,
  rowsPerPage: 10,
  rowsNumber: 0,
})

let searchTimer = null
const onSearch = () => {
  clearTimeout(searchTimer)
  searchTimer = setTimeout(() => {
    pagination.value.page = 1
    getData()
  }, 400)
}

const totalPages = computed(() => Math.max(1, Math.ceil(pagination.value.rowsNumber / pagination.value.rowsPerPage)))

const visiblePages = computed(() => {
  const total = totalPages.value
  const current = pagination.value.page
  const pages = []
  for (let i = Math.max(1, current - 2); i <= Math.min(total, current + 2); i++) {
    pages.push(i)
  }
  return pages
})

const showingFrom = computed(() => {
  if (pagination.value.rowsNumber === 0) return 0
  return (pagination.value.page - 1) * pagination.value.rowsPerPage + 1
})

const showingTo = computed(() => {
  return Math.min(pagination.value.page * pagination.value.rowsPerPage, pagination.value.rowsNumber)
})

const visibleCount = computed(() => data.value.filter(r => r.show).length)
const hiddenCount = computed(() => data.value.filter(r => !r.show).length)
const categoryCount = computed(() => new Set(data.value.map(r => r.category).filter(Boolean)).size)

const getData = () => {
  loading.value = true
  api.get('/product', {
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
    loadThumbnails(response.data)
  }).catch(error => {
    console.error('Error fetching product data:', error)
  }).finally(() => {
    loading.value = false
  })
}

const loadThumbnails = (rows) => {
  rows.forEach(row => {
    if (thumbnails.value[row.id]) return
    api.get(`product/image/${row.id}`, { params: { page: 1, rowsPerPage: 1 } })
      .then(res => {
        const first = (res.data || [])[0]
        if (!first) return
        api.get(`product/image/load-image/${first.id}`, { responseType: 'blob' })
          .then(blob => {
            thumbnails.value[row.id] = URL.createObjectURL(blob)
          })
          .catch(() => {})
      })
      .catch(() => {})
  })
}
getData()

const changePage = (page) => {
  pagination.value.page = page
  getData()
}

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to delete this product?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`product/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Product deleted successfully!' })
        getData()
      })
      .catch(() => {
        $q.notify({ type: 'negative', message: 'Failed to delete Product' })
      })
  })
}

// ── Insert Dialog ─────────────────────────────
const openInsertDialog = ref(false)
const categoryOptions = ref([])

const ins = ref({
  title: '', description: '', category: '', quantity: 0, price: 0,
  image: [], preview: [], show: true,
  attributes: [],
  errors: { title: '', description: '', category: '', quantity: '', price: '' },
})

const getCategoryOptions = () => {
  api.get('product-category/select')
    .then(response => { categoryOptions.value = response.data })
    .catch(error => console.log(error))
}
getCategoryOptions()

const handleInsertFiles = (e) => {
  const files = Array.from(e.target.files)
  ins.value.image = files
  ins.value.preview = []
  files.forEach(file => {
    const reader = new FileReader()
    reader.onload = (ev) => ins.value.preview.push(ev.target.result)
    reader.readAsDataURL(file)
  })
}

const closeInsertDialog = () => {
  openInsertDialog.value = false
  ins.value = {
    title: '', description: '', category: '', quantity: 0, price: 0,
    image: [], preview: [], show: true,
    attributes: [],
    errors: { title: '', description: '', category: '', quantity: '', price: '' },
  }
}

// ── Update Dialog ─────────────────────────────
const openUpdateDialog = ref(false)
const updId = ref(null)

const upd = ref({
  title: '', description: '', category: '', quantity: 0, price: 0, show: true,
  attributes: [],
  errors: { title: '', description: '', category: '', quantity: '', price: '' },
})

const openUpdate = (id) => {
  updId.value = id
  upd.value.errors = { title: '', description: '', category: '', quantity: '', price: '' }
  api.get('product/detail-update/' + id)
    .then(response => {
      const p = response.data
      upd.value.title = p.title
      upd.value.description = p.description
      upd.value.category = p.category
      upd.value.quantity = p.quantity
      upd.value.price = p.price
      upd.value.show = p.show
      upd.value.attributes = p.attributes
        ? Object.entries(p.attributes).map(([key, value]) => ({ key, value: Array.isArray(value) ? value.join(', ') : String(value) }))
        : []
      openUpdateDialog.value = true
    })
    .catch(error => console.log(error))
}

const closeUpdateDialog = () => {
  openUpdateDialog.value = false
  updId.value = null
}

const buildAttributesObject = (rows) => {
  if (!rows || rows.length === 0) return null
  const obj = {}
  rows.forEach(row => {
    if (!row.key.trim()) return
    const val = row.value.trim()
    if (val.includes(',')) {
      obj[row.key.trim()] = val.split(',').map(v => v.trim()).filter(Boolean)
    } else {
      obj[row.key.trim()] = val
    }
  })
  return Object.keys(obj).length ? obj : null
}

const submitUpdate = () => {
  api.put('product/update/' + updId.value, {
    title: upd.value.title,
    description: upd.value.description,
    category: upd.value.category,
    quantity: upd.value.quantity,
    price: upd.value.price,
    show: upd.value.show,
    attributes: JSON.stringify(buildAttributesObject(upd.value.attributes)),
  })
    .then(() => {
      $q.notify({ type: 'positive', message: 'Product updated successfully!' })
      closeUpdateDialog()
      getData()
    })
    .catch(error => {
      upd.value.errors.title = error.messages?.title || ''
      upd.value.errors.description = error.messages?.description || ''
      upd.value.errors.category = error.messages?.category || ''
      upd.value.errors.quantity = error.messages?.quantity || ''
      upd.value.errors.price = error.messages?.price || ''
    })
}

const submitInsert = () => {
  api.post('product/insert', {
    title: ins.value.title,
    description: ins.value.description,
    category: ins.value.category,
    quantity: ins.value.quantity,
    price: ins.value.price,
    show: ins.value.show,
    image: ins.value.image,
    attributes: JSON.stringify(buildAttributesObject(ins.value.attributes)),
  })
    .then(() => {
      $q.notify({ type: 'positive', message: 'Product inserted successfully!' })
      closeInsertDialog()
      getData()
    })
    .catch(error => {
      ins.value.errors.title = error.messages?.title || ''
      ins.value.errors.description = error.messages?.description || ''
      ins.value.errors.category = error.messages?.category || ''
      ins.value.errors.quantity = error.messages?.quantity || ''
      ins.value.errors.price = error.messages?.price || ''
    })
}
</script>

<style scoped>
.prod-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ──────────────────────────────────── */
.page-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 40px;
  gap: 24px;
  flex-wrap: wrap;
}

.page-title {
  font-size: 3.5rem;
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0 0 10px;
  line-height: 1;
}

.page-sub {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #999;
}

.sub-divider {
  width: 32px;
  height: 1px;
  background: #ccc;
}

.header-controls {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.search-wrap {
  position: relative;
  width: 280px;
}

.search-icon {
  position: absolute;
  left: 14px;
  top: 50%;
  transform: translateY(-50%);
  color: #aaa;
  font-size: 1.1rem;
}

.search-input {
  width: 100%;
  height: 52px;
  background: #fff;
  border: 2px solid #e8e8e8;
  padding: 0 16px 0 44px;
  font-size: 0.8rem;
  font-weight: 600;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #111;
  font-family: inherit;
  outline: none;
  transition: border-color 0.15s;
  box-sizing: border-box;
}

.search-input:focus { border-color: #111; }
.search-input::placeholder { color: #bbb; font-weight: 500; text-transform: uppercase; }

.btn-primary {
  display: inline-flex;
  align-items: center;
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
  text-decoration: none;
  white-space: nowrap;
  transition: opacity 0.15s;
}
.btn-primary:hover { opacity: 0.8; }

/* ── Stats ───────────────────────────────────── */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 4px;
  margin-bottom: 40px;
}

.stat-card {
  background: #f3f3f3;
  padding: 28px 32px;
}

.stat-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #999;
  margin: 0 0 8px;
}

.stat-value {
  font-size: 2rem;
  font-weight: 900;
  letter-spacing: -1px;
  color: #111;
  margin: 0;
}

/* ── Table Card ──────────────────────────────── */
.table-card {
  background: #fff;
  border-top: 8px solid #111;
  border-left: 1px solid #ebebeb;
  border-right: 1px solid #ebebeb;
  border-bottom: 1px solid #ebebeb;
}

.table-wrap { overflow-x: auto; }

.prod-table {
  width: 100%;
  border-collapse: collapse;
}

.prod-table thead tr {
  background: #f9f9f9;
  border-bottom: 1px solid #e8e8e8;
}

.prod-table th {
  padding: 18px 32px;
  text-align: left;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.th-right { text-align: right; }

.prod-table tbody tr {
  border-bottom: 1px solid #f3f3f3;
  transition: background 0.1s;
}

.prod-table tbody tr:hover { background: #ffffff; }

.prod-table td {
  padding: 24px 32px;
  font-size: 0.875rem;
  color: #333;
  vertical-align: middle;
}

/* ── Title Cell ──────────────────────────────── */
.title-cell {
  display: flex;
  align-items: center;
  gap: 16px;
}

.title-thumb {
  width: 52px;
  height: 52px;
  background: #f3f3f3;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  overflow: hidden;
}

.thumb-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.title-name {
  font-size: 0.875rem;
  font-weight: 800;
  letter-spacing: -0.3px;
  text-transform: uppercase;
  color: #111;
}

/* ── Category Badge ──────────────────────────── */
.cat-badge {
  display: inline-block;
  padding: 4px 12px;
  background: #e8e8e8;
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #444;
}

/* ── Toggle (display only) ───────────────────── */
.toggle {
  display: inline-flex;
  align-items: center;
  gap: 10px;
}

.toggle input { display: none; }

.toggle-track {
  width: 44px;
  height: 24px;
  background: #ddd;
  position: relative;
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

.toggle input:checked ~ .toggle-track { background: #22c55e; }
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

/* ── Action Buttons ──────────────────────────── */
.td-action {
  text-align: right;
  padding-right: 0 !important;
}

.action-wrap {
  display: inline-flex;
  align-items: center;
  justify-content: flex-end;
  gap: 6px;
  padding-right: 32px;
}

.action-icon {
  width: 36px;
  height: 36px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border: 1.5px solid;
  background: transparent;
  cursor: pointer;
  font-family: inherit;
  text-decoration: none;
  transition: background 0.15s, color 0.15s;
}

.action-image {
  border-color: #3b82f6;
  color: #3b82f6;
}
.action-image:hover { background: #3b82f6; color: #fff; }

.action-edit {
  border-color: #111;
  color: #111;
}
.action-edit:hover { background: #111; color: #fff; }

.action-delete {
  border-color: #ba1a1a;
  color: #ba1a1a;
}
.action-delete:hover { background: #ba1a1a; color: #fff; }

/* Loading / Empty */
.td-loading,
.td-empty {
  text-align: center;
  padding: 48px !important;
  color: #bbb;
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
  flex-wrap: wrap;
}

.footer-info {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #aaa;
}

.footer-info strong { color: #111; }

.pagination-btns {
  display: flex;
  gap: 4px;
}

.pg-btn {
  min-width: 40px;
  height: 40px;
  padding: 0 8px;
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
.pg-btn--active { background: #111; color: #fff; border-color: #111; }

@media (max-width: 768px) {
  .prod-page { padding: 32px 24px; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
  .search-wrap { width: 100%; }
}

/* ── Insert Dialog ───────────────────────────── */
.dialog-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.45);
  backdrop-filter: blur(2px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 9999;
  padding: 24px;
}

.dialog-card {
  background: #fff;
  width: 100%;
  max-width: 640px;
  max-height: 90vh;
  overflow-y: auto;
  display: flex;
  flex-direction: column;
}

.dialog-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  padding: 28px 32px 20px;
  border-bottom: 1px solid #f3f3f3;
  position: sticky;
  top: 0;
  background: #fff;
  z-index: 1;
}

.dialog-eyebrow {
  font-size: 0.55rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
  margin-bottom: 6px;
}

.dialog-title {
  font-size: 1.6rem;
  font-weight: 900;
  letter-spacing: -1px;
  text-transform: uppercase;
  color: #111;
  margin: 0;
}

.dialog-close {
  background: transparent;
  border: none;
  cursor: pointer;
  color: #aaa;
  padding: 4px;
  display: flex;
  align-items: center;
  transition: color 0.15s;
}
.dialog-close:hover { color: #111; }

.dialog-body { padding: 24px 32px; flex: 1; }

.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 24px;
}

.field-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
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

.field-textarea {
  width: 100%;
  background: #f3f3f3;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 12px 16px;
  font-size: 0.875rem;
  font-family: inherit;
  color: #111;
  outline: none;
  resize: vertical;
  transition: border-color 0.15s;
  box-sizing: border-box;
}
.field-textarea:focus { border-bottom-color: #111; }

.field-select {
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
  appearance: none;
  cursor: pointer;
  transition: border-color 0.15s;
  box-sizing: border-box;
}
.field-select:focus { border-bottom-color: #111; }

.field-error { font-size: 0.7rem; color: #ba1a1a; font-weight: 600; }

.attr-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
}
.attr-hint { font-size: 0.65rem; color: #aaa; font-weight: 400; text-transform: none; letter-spacing: 0; margin-left: 4px; }
.btn-add-attr {
  font-size: 0.65rem;
  font-weight: 800;
  letter-spacing: 1px;
  background: #111;
  color: #fff;
  border: none;
  padding: 4px 10px;
  cursor: pointer;
}
.attr-row {
  display: flex;
  gap: 8px;
  align-items: center;
  margin-bottom: 6px;
}
.attr-key { flex: 0 0 38%; }
.attr-val { flex: 1; }
.btn-remove-attr {
  background: none;
  border: 1px solid #ddd;
  padding: 4px 6px;
  cursor: pointer;
  display: flex;
  align-items: center;
  color: #999;
  flex-shrink: 0;
}
.btn-remove-attr:hover { border-color: #ba1a1a; color: #ba1a1a; }
.attr-empty { font-size: 0.72rem; color: #bbb; font-style: italic; padding: 4px 0; }

.file-zone {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 6px;
  border: 2px dashed #ccc;
  padding: 28px;
  cursor: pointer;
  text-align: center;
  transition: border-color 0.15s, background 0.15s;
}
.file-zone:hover { border-color: #111; background: #fafafa; }

.file-input { display: none; }

.file-zone-text {
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #555;
}
.file-zone-hint { font-size: 0.6rem; color: #aaa; }

.preview-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
  gap: 6px;
  margin-bottom: 24px;
}
.preview-item { aspect-ratio: 1 / 1; overflow: hidden; background: #f3f3f3; }
.preview-img { width: 100%; height: 100%; object-fit: cover; }

.radio-group { display: flex; gap: 24px; }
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

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding: 20px 32px;
  border-top: 1px solid #f3f3f3;
  position: sticky;
  bottom: 0;
  background: #fff;
}

.btn-cancel-dialog {
  padding: 12px 24px;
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
.btn-cancel-dialog:hover { background: #111; color: #fff; }

.btn-save {
  padding: 12px 32px;
  background: #111;
  border: none;
  font-size: 0.65rem;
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


