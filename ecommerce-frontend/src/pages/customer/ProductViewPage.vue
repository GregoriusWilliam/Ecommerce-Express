<template>
  <q-page padding>
    <div class="row q-col-gutter-lg justify-center">
      
      <div class="col-12 col-md-6">
        <q-carousel
          v-model="currentSlide"
          swipeable
          animated
          arrows
          thumbnails
          infinite
          height="500px"
          class="bg-grey-2 rounded-borders shadow-1"
        >
          <q-carousel-slide
            v-for="(imgUrl, index) in productImages"
            :key="index"
            :name="index"
            :img-src="imgUrl"
          />

          <q-carousel-slide 
            v-if="productImages.length === 0" 
            name="empty" 
            class="flex flex-center"
          >
            <div class="text-grey-6">No image available</div>
          </q-carousel-slide>
        </q-carousel>
      </div>

      <div class="col-12 col-md-5">
        <div class="column q-gutter-y-sm">
          <div class="text-overline text-orange-9">{{ categoryName }}</div>
          <div class="text-h4 text-weight-bolder">{{ title }}</div>

          <q-field borderless label="Price" stack-label readonly>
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
          <div class="text-body1 text-grey-8" style="white-space: pre-wrap;">
            {{ description }}
          </div>

          <q-separator class="q-my-md" />

          <div class="row items-center q-gutter-x-md">
            <div class="text-subtitle2">Quantity</div>
            <q-input
              v-model.number="Quantity"
              type="number"
              outlined
              dense
              class="text-center"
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
      qty: Quantity.value      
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


