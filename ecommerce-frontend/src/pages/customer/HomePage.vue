<template>
  <q-page-container>
    <q-page>
      <div class="row q-px-lg">
        
        <div class="col-12 q-mb-md q-mt-md">
          <q-carousel
            v-model="slide"
            transition-prev="scale"
            transition-next="scale"
            swipeable
            animated
            control-color="white"
            navigation
            padding
            arrows
            height="300px"
            class="bg-primary text-white shadow-1 rounded-borders"

          >
            <q-carousel-slide name="1" img-src="/image/banner/banner1.png" />
            <q-carousel-slide name="2" img-src="/image/banner/banner2.png" />
            <q-carousel-slide name="3" img-src="/image/banner/banner3.png" />
          </q-carousel>
        </div>

        <div class="col-12 q-mb-md q-mt-md">
          <h5>Our Products</h5>
        </div>

        <div class="col-12 q-mb-md">
          <div class="row justify-end q-gutter-sm">
            <q-select
              outlined
              dense
              v-model="selectedCategory"
              :options="categoryOptions"
              emit-value
              map-options
              label="Category"
              clearable
              style="min-width: 180px"
              @update:model-value="searchData"
            />
            <form @submit.prevent="searchData">
              <q-input
                outlined
                dense
                v-model="filter"
                placeholder="Search products..."
                style="min-width: 250px"
              >
                <template v-slot:append>
                  <q-icon name="search" class="cursor-pointer" @click="searchData" />
                </template>
              </q-input>
            </form>
          </div>
        </div>

        <div class="col-12" v-if="loading">
          <div class="text-center q-my-lg">
            <q-spinner color="primary" size="3em" />
          </div>
        </div>

        <div class="col-12" v-else>
          <div class="row q-col-gutter-md">
            <div class="col-12 col-sm-6 col-md-4 col-lg-3" v-for="product in data" :key="product.id">
              
              <q-card class="column full-height">
                <q-img 
                  :src="product.image" 
                  style="height: 200px;"
                  fit="cover"
                />
                
                <q-card-section class="col">
                  <div class="text-overline text-orange-9">{{ product.category }}</div>
                  <div class="text-h6 q-my-xs ellipsis">{{ product.title }}</div>
                  
                  <div class="text-caption text-grey-8 ellipsis-2-lines q-mb-md">
                    {{ product.description }}
                  </div>
                  
                  <q-field
                     borderless
                    dense
                    label="Price"
                    stack-label
                  >
                    <template v-slot:control="{ id, floatingLabel }">
                      <Money3Component
                        :id="id" 
                        class="q-field__input" 
                        :model-value="product.price" 
                        
                        v-bind="money3Options" 
                        v-show="floatingLabel"
                        readonly
                      />
                    </template>
                  </q-field>

                  <div class="text-subtitle2 q-mt-sm text-grey-8">Stock: {{ product.quantity }}</div>
                </q-card-section>

                <q-card-actions class="q-mt-auto">
                  <q-btn 
                    outline 
                    color="primary" 
                    icon="shopping_cart" 
                    label="Buy"  
                     :to="{ name: 'purchase Page', params: { id: product.id }}" 
                  />
                </q-card-actions>
              </q-card>

            </div>
          </div>
        </div>

        <!-- <div class="col-12 flex flex-center q-mt-xl q-mb-lg" v-if="pagination.rowsNumber > 0">
          <q-pagination
            v-model="pagination.page"
            :max="Math.ceil(pagination.rowsNumber / pagination.rowsPerPage)"
            :max-pages="5"
            boundary-numbers
            color="primary"
            @update:model-value="ChangePage"
          />
        </div> -->

      </div>
    </q-page>
  </q-page-container>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { Money3Component } from "v-money3"

const money3Options = {
  prefix: 'Rp ',
  suffix: '',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}
const slide = ref('1')

const filter = ref('')
const loading = ref(false)
const selectedCategory = ref(null)
const categoryOptions = ref([])
const pagination = ref({
  sortBy: '',
  descending: false,
  page: 1,
  rowsPerPage: 8,
  rowsNumber: 10
})

const data = ref([])

const getData = (props) => {
  const { page, rowsPerPage, sortBy, descending } = props.pagination
  const filterValue = props.filter
  
  loading.value = true
  
  const params = {
    page,
    rowsPerPage,
    sortBy,
    descending,
    filter: filterValue,
    category: selectedCategory.value || '',
  }

  api.get('/product/customer', { params }) 
    .then((response) => {
      data.value = response.data || []
      
      data.value.forEach((item) => {
        
 
        const imageParams = {
          page: 1,
          rowsPerPage: 5,
          sortBy: '',
          descending: false,
          filter: ''
        }

        api.get('/product/image/' + item.id, { params: imageParams })
          .then((imageResponse) => {
            const imageList = imageResponse.data.data || imageResponse.data;
            
            if (imageList && imageList.length > 0) {
              const firstImageId = imageList[0].id;

              api.get(`/product/image/load-image/${firstImageId}`, { responseType: 'blob' })
                .then((blobResponse) => {
                  const imageUrl = URL.createObjectURL(blobResponse.data || blobResponse);
                  item.image = imageUrl; 
                })
                .catch((error) => {
                  console.error('Error loading image:', error)
                })
            }
          })
          .catch((error) => {
            console.error('No image:', error)
          })
      })
      
      pagination.value.rowsNumber = response.totalData
    })
    .catch((error) => {
      console.error('Error fetching data:', error)
    })
    .finally(() => {
      pagination.value.page = page
      pagination.value.rowsPerPage = rowsPerPage
      pagination.value.sortBy = sortBy
      pagination.value.descending = descending
      loading.value = false
    })
}


const getCategories = () => {
  api.get('/product-category/select')
    .then((response) => {
      categoryOptions.value = response.data
    })
    .catch((error) => {
      console.error('Error fetching categories:', error)
    })
}

const searchData = () => {
  pagination.value.page = 1
  getData({
    pagination: pagination.value,
    filter: filter.value,
  })
}

getCategories()
getData({
  pagination: pagination.value,
  filter: filter.value,
})

// const ChangePage = (newPage) => {
//   pagination.value.page = newPage
//   getData({
//     pagination: pagination.value,
//     filter: filter.value
//   })
// }





</script>