<template>
  <q-page class="product-page">
    <div class="product-container">

      <!-- Image Carousel -->
      <div class="product-gallery">
        <q-carousel
          v-model="currentSlide"
          swipeable
          animated
          arrows
          thumbnails
          infinite
          class="product-carousel bg-grey-2 rounded-borders shadow-1"
        >
          <q-carousel-slide
            v-for="(imgUrl, index) in productImages"
            :key="index"
            :name="index"
            class="slide-custom"
          >
            <img :src="imgUrl" class="slide-img" />
          </q-carousel-slide>
          <q-carousel-slide
            v-if="productImages.length === 0"
            name="empty"
            class="flex flex-center"
          >
            <div class="text-grey-6">No image available</div>
          </q-carousel-slide>
        </q-carousel>
      </div>

      <!-- Product Info -->
      <div class="product-info">
        <div class="text-overline text-orange-9">{{ categoryName }}</div>
        <h1 class="product-title">{{ title }}</h1>

        <q-field borderless label="Price" stack-label readonly class="price-field">
          <template v-slot:control="{ id, floatingLabel }">
            <Money3Component
              :id="id"
              class="q-field__input text-h5 text-primary text-weight-bold"
              :model-value="price"
              v-bind="money3Options"
              v-show="floatingLabel"
              readonly
            />
          </template>
        </q-field>

        <q-separator class="q-my-md" />

        <div class="text-subtitle1 text-weight-bold">Description</div>
        <div class="text-body1 text-grey-8 q-mt-xs" style="white-space: pre-wrap;">
          {{ description }}
        </div>

        <template v-if="attributes && Object.keys(attributes).length > 0">
          <q-separator class="q-my-md" />
          <div class="text-subtitle1 text-weight-bold q-mb-sm">Specifications</div>
          <div class="column q-gutter-y-sm">
            <div v-for="(value, key) in attributes" :key="key">
              <div class="text-caption text-grey-6 text-uppercase text-weight-bold q-mb-xs">{{ key }}</div>
              <template v-if="Array.isArray(value)">
                <div class="row q-gutter-xs">
                  <button
                    v-for="v in value"
                    :key="v"
                    type="button"
                    class="attr-btn"
                    :class="{ 'attr-btn--active': selectedAttrs[key] === v }"
                    @click="selectedAttrs[key] = selectedAttrs[key] === v ? null : v"
                  >{{ v }}</button>
                </div>
              </template>
              <span v-else class="text-body2">{{ value }}</span>
            </div>
          </div>
        </template>

        <q-separator class="q-my-md" />

        <div class="row items-center q-gutter-x-md">
          <div class="text-subtitle2">Quantity</div>
          <q-input
            v-model.number="Quantity"
            type="number"
            outlined
            dense
            style="width: 140px"
          >
            <template v-slot:prepend>
              <q-btn flat round dense icon="remove" @click="decreaseQty" />
            </template>
            <template v-slot:append>
              <q-btn flat round dense icon="add" @click="increaseQty" />
            </template>
          </q-input>
          <div class="text-caption text-grey-7">
            Stock: <strong>{{ stock }}</strong>
          </div>
        </div>

        <div class="q-mt-lg">
          <q-btn
            color="primary"
            size="lg"
            class="full-width"
            icon="shopping_cart"
            label="Add to Cart"
            :disable="stock <= 0"
            @click="addToCart"
          />
        </div>
      </div>

    </div>
  </q-page>
</template>
<script setup>
import { ref, } from 'vue'
import { useRoute } from 'vue-router'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from "v-money3"

const route = useRoute()
const $q = useQuasar()

const money3Options = {
  prefix: 'Rp ',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const title = ref('')
const description = ref('')
const categoryName = ref('')
const price = ref(0)
const stock = ref(0)
const attributes = ref(null)
const selectedAttrs = ref({})

const productImages = ref([])
const currentSlide = ref(0)
const Quantity = ref(1) 


const getData = () => {
  $q.loading.show({
    delay: 400 
  })
 
  api.get('product/purchase-detail/' + route.params.id)
    .then((response) => {
      title.value = response.data.title
      description.value = response.data.description
      categoryName.value = response.data.category
      price.value = response.data.price
      stock.value = response.data.quantity
      attributes.value = response.data.attributes || null
      if (response.data.attributes) {
        const initial = {}
        Object.entries(response.data.attributes).forEach(([key, value]) => {
          if (Array.isArray(value)) initial[key] = null
        })
        selectedAttrs.value = initial
      }

      return api.get('product/image/customer/' + route.params.id)
    })
    .then((imageResponse) => {
      const imageList =  imageResponse.data
      
      if (imageList && imageList.length > 0) {
        productImages.value = [] 
        
       
        imageList.forEach((item) => {
          api.get(`/product/image/load-image/${item.id}`, { 
            responseType: 'blob' 
          })
          .then((blobRes) => {
           
            const blobData = blobRes
            
            if (blobData instanceof Blob) {
              const imageUrl = URL.createObjectURL(blobData)
              productImages.value.push(imageUrl)
            }
          })
          .catch((err) => {
            console.error('Error load blob:', err)
          })
        })
      }
    })
    .catch((error) => {
      console.error('Error fetching data:', error)
    })
    .finally(() => {
      $q.loading.hide()
    })
}

const increaseQty = () => {
  if (Quantity.value < stock.value) {
    Quantity.value++
  }
}

const decreaseQty = () => {
  if (Quantity.value > 1) {
    Quantity.value--
  }
}

const addToCart = () => {
  api
    .post('cart/insert', {
      product_uuid: route.params.id, 
      qty: Quantity.value,
      attributes: Object.keys(selectedAttrs.value).length > 0 ? JSON.stringify(selectedAttrs.value) : null
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Product added to cart successfully!',
      })
      Quantity.value = 1 
    })
    .catch(() => {
      $q.notify({
        type: 'negative',
        message: ('Failed add to cart'),
      })
    })
}

getData()

</script>

<style scoped>
/* ── Layout ────────────────────────────────── */
.product-page {
  padding: 24px 16px;
}

.product-container {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 40px;
  max-width: 1200px;
  margin: 0 auto;
  align-items: start;
}

/* Tablet */
@media (max-width: 900px) {
  .product-container {
    grid-template-columns: 1fr;
    gap: 24px;
  }
}

/* ── Carousel ──────────────────────────────── */
.product-gallery {
  position: sticky;
  top: 80px;
}

.product-carousel {
  width: 100%;
  aspect-ratio: 1 / 1;
  height: auto !important;
}

/* Override Quasar slide padding */
.product-carousel :deep(.q-carousel__slide) {
  padding: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f5f5f5;
}

.slide-custom {
  padding: 0 !important;
}

.slide-img {
  width: 100%;
  height: 100%;
  object-fit: contain;
  object-position: center;
  display: block;
}

/* Mobile: carousel tidak terlalu tinggi */
@media (max-width: 600px) {
  .product-gallery {
    position: static;
  }
}

/* ── Info ──────────────────────────────────── */
.product-info {
  min-width: 0;
}

.product-title {
  font-size: clamp(1.4rem, 3vw, 2rem);
  font-weight: 800;
  margin: 4px 0 0;
  line-height: 1.25;
}

.price-field {
  margin-top: -8px;
}

/* ── Attribute buttons ─────────────────────── */
.attr-btn {
  min-width: 44px;
  padding: 6px 14px;
  border: 1.5px solid #bdbdbd;
  background: #fff;
  color: #555;
  font-size: 0.85rem;
  font-weight: 600;
  cursor: pointer;
  border-radius: 4px;
  transition: all 0.15s;
}
.attr-btn:hover {
  border-color: #1976d2;
  color: #1976d2;
}
.attr-btn--active {
  background: #1976d2;
  border-color: #1976d2;
  color: #fff;
}
</style>
