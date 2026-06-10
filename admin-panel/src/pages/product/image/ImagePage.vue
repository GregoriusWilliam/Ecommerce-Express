<template>
  <q-page class="img-page">

    <!-- Header -->
    <section class="page-header">
      <div>
        <div class="page-eyebrow">Products</div>
        <h1 class="page-title">Product Image</h1>
      </div>
      <div class="page-actions">
        <router-link :to="{ name: 'Product Page' }" class="btn-outline">
          <q-icon name="arrow_back" size="1rem" /> BACK TO PRODUCTS
        </router-link>
        <router-link :to="{ name: 'Product Image Sortable Page', params: { id: route.params.id } }" class="btn-outline">
          <q-icon name="swap_vert" size="1rem" /> SORT IMAGES
        </router-link>
        <button class="btn-primary" @click="openInsertDialog = true">
          <q-icon name="add" size="1rem" /> INSERT IMAGE
        </button>
      </div>
    </section>

    <!-- Insert Dialog -->
    <teleport to="body">
      <div v-if="openInsertDialog" class="dialog-overlay" @click.self="openInsertDialog = false">
        <div class="dialog-card">
          <div class="dialog-header">
            <div>
              <div class="dialog-eyebrow">Product Image</div>
              <h2 class="dialog-title">Insert Image</h2>
            </div>
            <button class="dialog-close" @click="openInsertDialog = false">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form @submit.prevent="submitInsert">
            <div class="dialog-body">

              <!-- File Zone -->
              <div class="field-group">
                <label class="field-label">Images</label>
                <label class="file-zone">
                  <input type="file" multiple accept="image/*" class="file-input" @change="handleInsertFiles" />
                  <q-icon name="upload_file" size="2rem" color="grey-4" />
                  <span class="file-zone-text">CLICK TO UPLOAD</span>
                  <span class="file-zone-hint">JPG, PNG, WEBP — multiple allowed</span>
                </label>
                <span v-if="insertError" class="field-error">{{ insertError }}</span>
              </div>

              <!-- Previews -->
              <div v-if="insertPreview.length > 0" class="preview-grid">
                <div v-for="(src, i) in insertPreview" :key="i" class="preview-item">
                  <img :src="src" alt="preview" class="preview-img" />
                </div>
              </div>

              <!-- Visibility -->
              <div class="field-group">
                <label class="field-label">Visibility</label>
                <div class="radio-group">
                  <label class="radio-option">
                    <input type="radio" v-model="insertShow" :value="true" /> <span>Show</span>
                  </label>
                  <label class="radio-option">
                    <input type="radio" v-model="insertShow" :value="false" /> <span>Hide</span>
                  </label>
                </div>
              </div>

            </div>
            <div class="dialog-footer">
              <button type="button" class="btn-cancel" @click="openInsertDialog = false">CANCEL</button>
              <button type="submit" class="btn-save">SAVE</button>
            </div>
          </form>
        </div>
      </div>
    </teleport>

    <!-- Update Image Dialog -->
    <teleport to="body">
      <div v-if="openUpdateDialog" class="dialog-overlay" @click.self="closeUpdateDialog">
        <div class="dialog-card">
          <div class="dialog-header">
            <div>
              <div class="dialog-eyebrow">Product Image</div>
              <h2 class="dialog-title">Update Image</h2>
            </div>
            <button class="dialog-close" @click="closeUpdateDialog">
              <q-icon name="close" size="1.2rem" />
            </button>
          </div>
          <form @submit.prevent="submitUpdate">
            <div class="dialog-body">

              <!-- Current Preview -->
              <div v-if="updPreview" class="field-group">
                <label class="field-label">Current Image</label>
                <div class="current-img-wrap">
                  <img :src="updPreview" alt="current" class="current-img" />
                </div>
              </div>

              <!-- New File -->
              <div class="field-group">
                <label class="field-label">Replace Image (optional)</label>
                <label class="file-zone">
                  <input type="file" accept="image/*" class="file-input" @change="handleUpdateFile" />
                  <q-icon name="upload_file" size="2rem" color="grey-4" />
                  <span class="file-zone-text">CLICK TO UPLOAD NEW</span>
                  <span class="file-zone-hint">Leave empty to keep current image</span>
                </label>
                <span v-if="updError" class="field-error">{{ updError }}</span>
              </div>

              <!-- New preview -->
              <div v-if="updNewPreview" class="field-group">
                <label class="field-label">New Preview</label>
                <div class="current-img-wrap">
                  <img :src="updNewPreview" alt="new preview" class="current-img" />
                </div>
              </div>

              <!-- Visibility -->
              <div class="field-group">
                <label class="field-label">Visibility</label>
                <div class="radio-group">
                  <label class="radio-option">
                    <input type="radio" v-model="updShow" :value="true" /> <span>Show</span>
                  </label>
                  <label class="radio-option">
                    <input type="radio" v-model="updShow" :value="false" /> <span>Hide</span>
                  </label>
                </div>
              </div>

            </div>
            <div class="dialog-footer">
              <button type="button" class="btn-cancel" @click="closeUpdateDialog">CANCEL</button>
              <button type="submit" class="btn-save">SAVE CHANGES</button>
            </div>
          </form>
        </div>
      </div>
    </teleport>

    <!-- Image Grid -->
    <div v-if="loading" class="img-loading">
      <q-spinner size="2.5rem" color="grey-5" />
    </div>

    <div v-else-if="data.length === 0" class="img-empty">
      <q-icon name="image_not_supported" size="3rem" color="grey-4" />
      <p>No images found</p>
    </div>

    <div v-else class="img-grid">
      <div v-for="row in data" :key="row.id" class="img-card">
        <div class="img-thumb">
          <img v-if="row.image" :src="row.image" :alt="'Image ' + row.id" class="img-photo" />
          <q-icon v-else name="image" size="2rem" color="grey-4" />
        </div>
        <div class="img-footer">
          <span :class="['vis-badge', row.show ? 'vis-show' : 'vis-hide']">
            {{ row.show ? 'VISIBLE' : 'HIDDEN' }}
          </span>
          <div class="img-actions">
            <button class="img-btn img-btn-edit" title="EDIT" @click="openUpdate(row.id)">
              <q-icon name="edit" size="1rem" />
            </button>
            <button class="img-btn img-btn-delete" title="DELETE" @click="deleteData(row.id)">
              <q-icon name="delete" size="1rem" />
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Pagination Footer -->
    <div v-if="!loading && data.length > 0" class="table-footer">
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

  </q-page>
</template>

<script setup>
import { ref, computed } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { useRoute } from 'vue-router'

const route = useRoute()
const $q = useQuasar()

const data = ref([])
const loading = ref(false)
const pagination = ref({ page: 1, rowsPerPage: 12, rowsNumber: 0 })

const totalPages = computed(() => Math.max(1, Math.ceil(pagination.value.rowsNumber / pagination.value.rowsPerPage)))

const visiblePages = computed(() => {
  const total = totalPages.value
  const current = pagination.value.page
  const pages = []
  for (let i = Math.max(1, current - 2); i <= Math.min(total, current + 2); i++) pages.push(i)
  return pages
})

const showingFrom = computed(() => {
  if (pagination.value.rowsNumber === 0) return 0
  return (pagination.value.page - 1) * pagination.value.rowsPerPage + 1
})

const showingTo = computed(() =>
  Math.min(pagination.value.page * pagination.value.rowsPerPage, pagination.value.rowsNumber)
)

const getData = () => {
  loading.value = true
  api.get('/product/image/' + route.params.id, {
    params: { page: pagination.value.page, rowsPerPage: pagination.value.rowsPerPage }
  }).then(response => {
    data.value = response.data
    pagination.value.rowsNumber = response.totalData
    data.value.forEach(item => {
      api.get(`/product/image/load-image/${item.id}`, { responseType: 'blob' })
        .then(imageResponse => { item.image = URL.createObjectURL(imageResponse) })
        .catch(error => console.error('Error loading image:', error))
    })
  }).catch(error => {
    console.error('Error fetching data:', error)
  }).finally(() => {
    loading.value = false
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
    message: 'Are you sure you want to delete this image?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`product/image/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Image deleted successfully!' })
        getData()
      })
      .catch(() => {
        $q.notify({ type: 'negative', message: 'Failed to delete image' })
      })
  })
}

// ── Update Dialog ─────────────────────────────
const openUpdateDialog = ref(false)
const updId = ref(null)
const updPreview = ref('')
const updNewPreview = ref('')
const updFile = ref(null)
const updShow = ref(true)
const updError = ref('')

const openUpdate = (id) => {
  updId.value = id
  updFile.value = null
  updNewPreview.value = ''
  updError.value = ''
  api.get('product/image/detail-update/' + id)
    .then(response => {
      updShow.value = response.data.show
      return api.get('product/image/load-image/' + id, { responseType: 'blob' })
    })
    .then(imageResponse => {
      updPreview.value = URL.createObjectURL(imageResponse)
      openUpdateDialog.value = true
    })
    .catch(error => console.error(error))
}

const closeUpdateDialog = () => {
  openUpdateDialog.value = false
  updId.value = null
  updPreview.value = ''
  updNewPreview.value = ''
  updFile.value = null
}

const handleUpdateFile = (e) => {
  const file = e.target.files[0]
  if (!file) return
  updFile.value = file
  const reader = new FileReader()
  reader.onload = (ev) => { updNewPreview.value = ev.target.result }
  reader.readAsDataURL(file)
}

const submitUpdate = () => {
  updError.value = ''
  const formData = new FormData()
  if (updFile.value) formData.append('image', updFile.value)
  formData.append('show', updShow.value)
  api.post('product/image/update/' + updId.value, formData)
    .then(() => {
      $q.notify({ type: 'positive', message: 'Image updated successfully!' })
      closeUpdateDialog()
      getData()
    })
    .catch(error => {
      updError.value = error.messages?.image || 'Failed to update image'
    })
}

// ── Insert Dialog ─────────────────────────────
const openInsertDialog = ref(false)
const insertImage = ref([])
const insertPreview = ref([])
const insertShow = ref(true)
const insertError = ref('')

const handleInsertFiles = (e) => {
  const files = Array.from(e.target.files)
  insertImage.value = files
  insertPreview.value = []
  files.forEach(file => {
    const reader = new FileReader()
    reader.onload = (ev) => insertPreview.value.push(ev.target.result)
    reader.readAsDataURL(file)
  })
}

const submitInsert = () => {
  insertError.value = ''
  const formData = new FormData()
  insertImage.value.forEach(file => formData.append('image[]', file))
  formData.append('show', insertShow.value)
  api.post('product/image/insert/' + route.params.id, formData)
    .then(() => {
      $q.notify({ type: 'positive', message: 'Image inserted successfully!' })
      openInsertDialog.value = false
      insertImage.value = []
      insertPreview.value = []
      insertShow.value = true
      getData()
    })
    .catch(error => {
      insertError.value = error.messages?.image || 'Failed to insert image'
    })
}
</script>

<style scoped>
.img-page {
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
  display: inline-flex;
  align-items: center;
  gap: 8px;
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
  white-space: nowrap;
  transition: background 0.15s, color 0.15s;
}
.btn-outline:hover { background: #111; color: #fff; }

/* ── Loading / Empty ─────────────────────────── */
.img-loading {
  display: flex;
  justify-content: center;
  padding: 80px 0;
}

.img-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 80px 0;
  color: #ccc;
}

.img-empty p {
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  margin: 0;
}

/* ── Image Grid ──────────────────────────────── */
.img-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
  gap: 8px;
  margin-bottom: 8px;
}

.img-card {
  background: #fff;
  border: 1px solid #ebebeb;
  overflow: hidden;
  transition: box-shadow 0.15s;
}
.img-card:hover { box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08); }

.img-thumb {
  width: 100%;
  aspect-ratio: 1 / 1;
  background: #f3f3f3;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.img-photo {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.img-footer {
  padding: 12px 16px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-top: 1px solid #f3f3f3;
  background: #fafafa;
}

.vis-badge {
  font-size: 0.55rem;
  font-weight: 900;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  padding: 3px 8px;
}

.vis-show { background: #dcfce7; color: #16a34a; }
.vis-hide { background: #f3f3f3; color: #888; }

.img-actions { display: flex; gap: 6px; }

.img-btn {
  width: 32px;
  height: 32px;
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

.img-btn-edit { border-color: #111; color: #111; }
.img-btn-edit:hover { background: #111; color: #fff; }

.img-btn-delete { border-color: #ba1a1a; color: #ba1a1a; }
.img-btn-delete:hover { background: #ba1a1a; color: #fff; }

/* ── Pagination Footer ───────────────────────── */
.table-footer {
  background: #f9f9f9;
  border: 1px solid #ebebeb;
  padding: 20px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.footer-info {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
}

.footer-info strong { color: #111; }

.pagination-btns { display: flex; gap: 4px; }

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

/* ── Dialog ──────────────────────────────────── */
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
  max-width: 520px;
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

.dialog-body {
  padding: 24px 32px;
  flex: 1;
}

.field-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 24px;
}

.field-label {
  font-size: 0.6rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
}

.field-error {
  font-size: 0.7rem;
  color: #ba1a1a;
  font-weight: 600;
}

/* File Zone */
.file-zone {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 6px;
  border: 2px dashed #ccc;
  padding: 32px;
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

/* Preview */
.preview-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
  gap: 6px;
  margin-bottom: 24px;
}

.preview-item {
  aspect-ratio: 1 / 1;
  overflow: hidden;
  background: #f3f3f3;
}

.preview-img { width: 100%; height: 100%; object-fit: cover; }

/* Radio */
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

/* Dialog Footer */
.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding: 20px 32px;
  border-top: 1px solid #f3f3f3;
}

.btn-cancel {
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
.btn-cancel:hover { background: #111; color: #fff; }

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

/* ── Current Image Preview ───────────────────── */
.current-img-wrap {
  width: 160px;
  height: 160px;
  overflow: hidden;
  background: #f3f3f3;
  border: 1px solid #ebebeb;
}

.current-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
</style>
