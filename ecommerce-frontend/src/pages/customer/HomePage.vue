<template>
  <q-page class="customer-page">

    <!-- Hero Section -->
    <div class="hero-section">
      <video class="hero-video" autoplay muted loop playsinline>
        <source src="/video/hero.mp4" type="video/mp4" />
      </video>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <h1 class="hero-title">The Best Collection</h1>
        <p class="hero-subtitle">
          Premium quality products crafted<br />
          for a more energetic you.
        </p>
        <div class="hero-buttons">
          <q-btn unelevated rounded label="Shop now" class="hero-btn-solid" />
          <q-btn outline rounded label="Explore the collection" class="hero-btn-outline" />
        </div>
      </div>
    </div>

    <!-- Category Grid -->
    <div class="shop-section">
      <div class="shop-label">Shop</div>
      <div class="shop-grid">
        <div class="shop-item" v-for="cat in shopCategories" :key="cat.label"
          @click="$router.push({ name: 'Products Page', query: { category: cat.label } })">
          <img :src="cat.image" :alt="cat.label" class="shop-img" />
          <span class="shop-item-label">{{ cat.label }}</span>
        </div>
      </div>
    </div>

    <!-- Newest Collection -->
    <div class="newest-section">
      <div class="newest-header">
        <div class="newest-label">Our Newest Collection</div>
      </div>

      <div v-if="loadingNewest" class="text-center q-py-xl">
        <q-spinner color="grey-7" size="2.5em" />
      </div>

      <div v-else class="newest-grid">
        <div
          v-for="product in newestProducts"
          :key="product.id"
          class="newest-item"
          @click="$router.push({ name: 'purchase Page', params: { id: product.id } })"
        >
          <div class="newest-img-wrap">
            <img :src="product.image || '/image/placeholder.png'" :alt="product.title" class="newest-img" />
            <div class="newest-overlay">
              <span class="newest-cta">View Product</span>
            </div>
          </div>
          <div class="newest-info">
            <div class="newest-category">{{ product.category }}</div>
            <div class="newest-name ellipsis">{{ product.title }}</div>
            <div class="newest-price">
              <Money3Component
                :model-value="product.price"
                v-bind="money3Options"
                readonly
                class="newest-price-text"
              />
            </div>
          </div>
        </div>
      </div>
    </div>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { Money3Component } from 'v-money3'

const shopCategories = [
  { label: 'Shoes', image: '/image/shoes.png' },
  { label: 'Apparel', image: '/image/apparel.png' },
  { label: 'Accessories', image: '/image/accessories.png' },
]

const money3Options = {
  prefix: 'Rp ',
  suffix: '',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const newestProducts = ref([])
const loadingNewest = ref(false)

const loadProductImage = (item) => {
  const imageParams = { page: 1, rowsPerPage: 1, sortBy: '', descending: false, filter: '' }
  api.get('/product/image/' + item.id, { params: imageParams })
    .then((imageResponse) => {
      const imageList = imageResponse.data.data || imageResponse.data
      if (imageList && imageList.length > 0) {
        api.get(`/product/image/load-image/${imageList[0].id}`, { responseType: 'blob' })
          .then((blobResponse) => {
            item.image = URL.createObjectURL(blobResponse.data || blobResponse)
          })
          .catch(() => {})
      }
    })
    .catch(() => {})
}

const getNewestProducts = () => {
  loadingNewest.value = true
  api.get('/product/customer', {
    params: { page: 1, rowsPerPage: 8, sortBy: 'created_at', descending: true, filter: '', category: '' }
  })
    .then((response) => {
      newestProducts.value = response.data || []
      newestProducts.value.forEach(loadProductImage)
    })
    .catch((error) => {
      console.log(error)
    })
    .finally(() => {
      loadingNewest.value = false
    })
}

getNewestProducts()
</script>

<style scoped>
/* ── Page Background ────────────────────────── */
.customer-page {
  background: #ffffff;
  padding: 0 !important;
}

.hero-section {
  position: relative;
  height: 100vh;
  min-height: 480px;
  margin-top: -101px; /* tambah baris ini */
  overflow: hidden;
  display: flex;
  align-items: flex-end;
}

.hero-video {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
  transform: translateZ(0);
  backface-visibility: hidden;
  will-change: auto;
}

.hero-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(
    to top,
    rgba(0, 0, 0, 0.72) 0%,
    rgba(0, 0, 0, 0.18) 55%,
    transparent 100%
  );
}

.hero-content {
  position: relative;
  z-index: 1;
  padding: 0 56px 72px;
  color: #fff;
  max-width: 520px;
}

@media (max-width: 599px) {
  .hero-content {
    padding: 0 24px 40px;
    max-width: 100%;
  }
  .hero-title {
    font-size: 1.8rem;
  }
}

.hero-title {
  font-size: 2.6rem;
  font-weight: 700;
  margin: 0 0 10px;
  line-height: 1.15;
  letter-spacing: -0.5px;
}

.hero-subtitle {
  font-size: 1rem;
  margin: 0 0 28px;
  line-height: 1.55;
  opacity: 0.92;
}

.hero-buttons {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.hero-btn-solid {
  background: #fff !important;
  color: #111 !important;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.2px;
  padding: 0 28px;
  height: 44px;
}

.hero-btn-outline {
  border: 2px solid rgba(255, 255, 255, 0.85) !important;
  color: #fff !important;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.2px;
  padding: 0 28px;
  height: 44px;
  background: transparent !important;
}

/* ── Shop Section ───────────────────────────── */
.shop-section {
  padding: 64px 24px 0;
}

.shop-label {
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #111;
  padding: 0 0 14px 0;
}

.shop-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}

.shop-item {
  position: relative;
  overflow: hidden;
  cursor: pointer;
  aspect-ratio: 2 / 3;
  border-radius: 6px;
}

.shop-item:hover .shop-img {
  transform: scale(1.03);
}

.shop-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center top;
  display: block;
  transition: transform 0.4s ease;
}

.shop-item-label {
  position: absolute;
  bottom: 20px;
  left: 20px;
  color: #fff;
  font-size: 0.85rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  text-shadow: 0 1px 4px rgba(0,0,0,0.4);
}

/* ── Newest Collection ──────────────────────── */
.newest-section {
  padding: 72px 24px 80px;
}

.newest-header {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-bottom: 24px;
}

.newest-label {
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.5px;
  color: #111;
}

.newest-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  align-items: start;
}

@media (max-width: 1023px) {
  .newest-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 599px) {
  .newest-grid {
    grid-template-columns: repeat(2, 1fr);
    gap: 12px;
  }
}

.newest-item {
  cursor: pointer;
}

.newest-img-wrap {
  position: relative;
  overflow: hidden;
  border-radius: 6px;
  width: 100%;
  height: 0;
  padding-bottom: 133%;
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
}

.newest-img {
  position: absolute;
  inset: 12px;
  width: calc(100% - 24px);
  height: calc(100% - 24px);
  object-fit: cover;
  object-position: center;
  display: block;
  transition: transform 0.4s ease;
}

.newest-item:hover .newest-img {
  transform: scale(1.04);
}

.newest-overlay {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.18);
  display: flex;
  align-items: flex-end;
  justify-content: center;
  padding-bottom: 20px;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.newest-item:hover .newest-overlay {
  opacity: 1;
}

.newest-cta {
  background: #fff;
  color: #111;
  font-size: 0.8rem;
  font-weight: 700;
  letter-spacing: 0.5px;
  padding: 10px 24px;
  border-radius: 40px;
  text-transform: uppercase;
}

.newest-info {
  padding: 12px 2px 0;
}

.newest-category {
  font-size: 0.7rem;
  font-weight: 600;
  letter-spacing: 1.2px;
  text-transform: uppercase;
  color: #888;
  margin-bottom: 4px;
}

.newest-name {
  font-size: 0.95rem;
  font-weight: 600;
  color: #111;
  margin-bottom: 6px;
}

.newest-price-text {
  font-size: 0.9rem;
  font-weight: 500;
  color: #333;
  border: none;
  background: transparent;
  padding: 0;
  width: 100%;
}
</style>