<template>
  <q-page class="products-page">

    <!-- Hero Title -->
    <section class="products-hero">
      <h1 class="products-hero-title">PRODUCTS</h1>
    </section>

    <!-- Filter & Sort Bar -->
    <section class="filter-bar">
      <div class="filter-tabs">
        <button
          class="filter-tab"
          :class="{ active: selectedCategory === null }"
          @click="setCategory(null)"
        >All</button>
        <button
          v-for="cat in categoryOptions"
          :key="cat.value"
          class="filter-tab"
          :class="{ active: selectedCategory === cat.value }"
          @click="setCategory(cat.value)"
        >{{ cat.label }}</button>
      </div>

      <div class="filter-actions">
        <!-- Search Input -->
        <div class="search-wrap">
          <q-icon name="search" class="search-icon" />
          <input
            v-model="searchQuery"
            class="search-input"
            placeholder="Search products..."
            @input="onSearch"
          />
        </div>

        <div class="sort-wrap">
          <q-select
            v-model="sortOption"
            :options="sortOptions"
            dense
            borderless
            emit-value
            map-options
            @update:model-value="searchData"
            style="min-width: 160px"
          >
            <template v-slot:prepend>
              <span class="sort-label">Sort By</span>
            </template>
          </q-select>
        </div>
      </div>
    </section>

    <!-- Product Grid -->
    <section class="products-grid-section">
      <div v-if="loading" class="text-center q-py-xl">
        <q-spinner color="grey-8" size="2.5em" />
      </div>

      <div v-else-if="data.length === 0" class="empty-state">
        No products found.
      </div>

      <div v-else class="products-grid">
        <div
          v-for="product in data"
          :key="product.id"
          class="product-card"
          @click="$router.push({ name: 'purchase Page', params: { id: product.id } })"
        >
          <div class="product-img-wrap">
            <img
              :src="product.image || ''"
              :alt="product.title"
              class="product-img"
            />
            <!-- Add to Cart overlay -->
            <div class="product-overlay">
              <button
                class="add-to-cart-btn"
                @click.stop="addToCart(product)"
              >Add to Cart</button>
            </div>
          </div>
          <div class="product-meta">
            <div class="product-name">{{ product.title }}</div>
            <div class="product-category-label">{{ product.category }}</div>
            <div class="product-price">
              <Money3Component
                :model-value="product.price"
                v-bind="money3Options"
                readonly
                class="price-value"
              />
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Pagination -->
    <section v-if="pagination.rowsNumber > pagination.rowsPerPage" class="products-pagination">
      <button
        class="page-btn"
        :disabled="pagination.page === 1"
        @click="changePage(pagination.page - 1)"
      >
        <q-icon name="chevron_left" size="1.4rem" />
      </button>
      <span class="page-info">
        Page {{ String(pagination.page).padStart(2, '0') }} / {{ String(Math.ceil(pagination.rowsNumber / pagination.rowsPerPage)).padStart(2, '0') }}
      </span>
      <button
        class="page-btn"
        :disabled="pagination.page >= Math.ceil(pagination.rowsNumber / pagination.rowsPerPage)"
        @click="changePage(pagination.page + 1)"
      >
        <q-icon name="chevron_right" size="1.4rem" />
      </button>
    </section>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { useRoute } from 'vue-router'
import { Money3Component } from "v-money3"

const $route = useRoute()

const $q = useQuasar()

const money3Options = {
  prefix: 'Rp ',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const sortOptions = [
  { label: 'Newest', value: 'newest' },
  { label: 'Price Low → High', value: 'price_asc' },
  { label: 'Price High → Low', value: 'price_desc' },
]

const data = ref([])
const loading = ref(false)
const selectedCategory = ref(null)
const categoryOptions = ref([])
const sortOption = ref('newest')
const searchQuery = ref('')

let searchTimer = null
const onSearch = () => {
  clearTimeout(searchTimer)
  searchTimer = setTimeout(() => {
    pagination.value.page = 1
    getData()
  }, 300)
}

const pagination = ref({
  page: 1,
  rowsPerPage: 8,
  rowsNumber: 0,
})

const getSortParams = () => {
  if (sortOption.value === 'price_asc') return { sortBy: 'product_price', descending: false }
  if (sortOption.value === 'price_desc') return { sortBy: 'product_price', descending: true }
  return { sortBy: 'created_at', descending: true }
}

const loadProductImage = (item) => {
  api.get('/product/image/' + item.id, { params: { page: 1, rowsPerPage: 1, sortBy: '', descending: false, filter: '' } })
    .then((imageResponse) => {
      const imageList = imageResponse.data || imageResponse
      if (imageList && imageList.length > 0) {
        api.get(`/product/image/load-image/${imageList[0].id}`, { responseType: 'blob' })
          .then((blobResponse) => {
            item.image = URL.createObjectURL(blobResponse)
          })
          .catch(() => {})
      }
    })
    .catch(() => {})
}

const getData = () => {
  loading.value = true
  const { sortBy, descending } = getSortParams()
  api.get('/product/customer', {
    params: {
      page: pagination.value.page,
      rowsPerPage: pagination.value.rowsPerPage,
      sortBy,
      descending,
      filter: searchQuery.value || '',
      category: selectedCategory.value || '',
    }
  })
    .then((response) => {
      data.value = response.data || []
      pagination.value.rowsNumber = response.totalData || 0
      data.value.forEach(loadProductImage)
    })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to load products' })
    })
    .finally(() => {
      loading.value = false
    })
}

const getCategories = () => {
  api.get('/product-category/select')
    .then((response) => {
      categoryOptions.value = response.data
      // Jika ada query param category dari HomePage, apply filter
      if ($route.query.category) {
        const match = categoryOptions.value.find(
          c => c.label.toLowerCase() === String($route.query.category).toLowerCase()
        )
        if (match) {
          selectedCategory.value = match.value
          getData()
        }
      }
    })
    .catch((error) => {
      console.log(error)
    })
}

const setCategory = (value) => {
  selectedCategory.value = value
  pagination.value.page = 1
  getData()
}

const searchData = () => {
  pagination.value.page = 1
  getData()
}

const changePage = (page) => {
  pagination.value.page = page
  getData()
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

const addToCart = (product) => {
  api.post('cart/insert', { product_uuid: product.id, qty: 1 })
    .then(() => {
      $q.notify({ type: 'positive', message: product.title + ' added to cart!' })
    })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to add to cart' })
    })
}

// getCategories akan memanggil getData() setelah selesai (dan apply filter jika ada query param)
// getData() dipanggil di sini untuk case tanpa query param category
getCategories()
if (!$route.query.category) {
  getData()
}
</script>

<style scoped>
.products-page {
  background: #fff;
  padding: 0 !important;
}

/* ── Hero Title ─────────────────────────────── */
.products-hero {
  padding: 64px 40px 0;
}

.products-hero-title {
  font-size: clamp(3.5rem, 8vw, 7rem);
  font-weight: 900;
  letter-spacing: -2px;
  color: #111;
  margin: 0;
  line-height: 1;
  text-transform: uppercase;
}

/* ── Filter Bar ─────────────────────────────── */
.filter-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 32px 40px 24px;
  border-bottom: 1px solid #e5e5e5;
  gap: 16px;
  flex-wrap: wrap;
}

.filter-tabs {
  display: flex;
  gap: 32px;
  align-items: center;
}

.filter-actions {
  display: flex;
  align-items: center;
  gap: 16px;
}

/* ── Search Input ──────────────────────────── */
.search-wrap {
  position: relative;
  display: flex;
  align-items: center;
}

.search-icon {
  position: absolute;
  left: 10px;
  font-size: 1rem;
  color: #999;
  pointer-events: none;
}

.search-input {
  padding: 8px 12px 8px 32px;
  font-size: 0.8rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  outline: none;
  width: 180px;
  transition: border-color 0.2s;
}

.search-input:focus {
  border-color: #111;
}

.filter-tab {
  font-size: 0.75rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #888;
  background: none;
  border: none;
  border-bottom: 2px solid transparent;
  padding: 4px 0;
  cursor: pointer;
  transition: color 0.2s, border-color 0.2s;
}

.filter-tab.active,
.filter-tab:hover {
  color: #111;
  border-bottom-color: #111;
}

.sort-label {
  font-size: 0.7rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #888;
  margin-right: 6px;
}

/* ── Product Grid ───────────────────────────── */
.products-grid-section {
  padding: 48px 40px;
}

.products-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 40px 24px;
}

@media (max-width: 1023px) {
  .products-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 599px) {
  .products-grid {
    grid-template-columns: repeat(2, 1fr);
    gap: 20px 12px;
  }
}

.product-card {
  cursor: pointer;
  display: flex;
  flex-direction: column;
}

.product-img-wrap {
  position: relative;
  overflow: hidden;
  background: #fff;
  aspect-ratio: 1 / 1;
}

.product-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
  display: block;
  filter: grayscale(100%);
  transition: filter 0.5s ease;
}

.product-card:hover .product-img {
  filter: grayscale(0%);
}

.product-overlay {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 0 16px 16px;
  transform: translateY(8px);
  opacity: 0;
  transition: opacity 0.3s ease, transform 0.3s ease;
}

.product-card:hover .product-overlay {
  opacity: 1;
  transform: translateY(0);
}

.add-to-cart-btn {
  width: 100%;
  background: #111;
  color: #fff;
  font-size: 0.7rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  padding: 14px;
  border: none;
  cursor: pointer;
  transition: transform 0.15s ease;
}

.add-to-cart-btn:active {
  transform: scale(0.97);
}

.product-meta {
  padding: 16px 0 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.product-name {
  font-size: 0.85rem;
  font-weight: 700;
  letter-spacing: 0.5px;
  text-transform: uppercase;
  color: #111;
}

.product-category-label {
  font-size: 0.7rem;
  font-weight: 600;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #888;
}

.price-value {
  font-size: 0.85rem;
  font-weight: 800;
  color: #111;
  border: none;
  background: transparent;
  padding: 0;
  width: 100%;
  margin-top: 4px;
}

.empty-state {
  text-align: center;
  padding: 80px 0;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: #aaa;
}

/* ── Pagination ─────────────────────────────── */
.products-pagination {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 20px;
  padding: 40px 0 80px;
}

.page-btn {
  width: 48px;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  border: 1px solid #e0e0e0;
  background: none;
  cursor: pointer;
  transition: border-color 0.2s;
}

.page-btn:hover:not(:disabled) {
  border-color: #111;
}

.page-btn:disabled {
  opacity: 0.3;
  cursor: default;
}

.page-info {
  font-size: 0.7rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
}
</style>
