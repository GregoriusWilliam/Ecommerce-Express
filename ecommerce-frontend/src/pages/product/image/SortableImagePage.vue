<template>
  <q-page>
    <div class="row q-px-lg">
      <div class="col-12">
        <h3>Product Image Sortable</h3>
      </div>
      <div class="col-12 text-right q-mb-md">
        <q-btn color="primary" label="Back to Home" 
        :to="{ name: 'Product Image Page', params: {id : route.params.id} }" />
      </div>

      <div class="col-12">
        <draggable
          v-model="data"
          group="product-image"
          @start="drag = true"
          @end="updateSortableData"
          item-key="id"
        >
          <template #item="{ element }">
            <q-card>
              <q-card-section>
              <div class= "row">
                <div class="col-6">
                  <q-img :src="element.image" style="width: 100px; height: 100px;"></q-img>
                </div>
              <div class="col-6" v-text="element.showLabel"></div>
              </div>
              </q-card-section>
            </q-card>
          </template>
        </draggable>
      </div>
    </div>
  </q-page>
</template>
<script setup>
import { ref } from 'vue'
import { useRoute } from 'vue-router'
import { api } from 'boot/axios'
import draggable from 'vuedraggable' 

const drag = ref(false)
const data = ref([])
const route = useRoute()

const getData = () => {
  
  api.get('product/image/sortable-data/' + route.params.id)
    .then((response) => {
      data.value = response.data

      data.value.forEach((item) => {
        api
          .get(`/product/image/load-image/${item.id}`, {
            responseType: 'blob', 
          })
          .then((imageResponse) => {
            const imageUrl = URL.createObjectURL(imageResponse)
        
            item.image = imageUrl
          })
          .catch((error) => {
            console.error(`Error loading image for ID ${item.id}:`, error)
          })
      })
    })
    .catch((error) => {
      console.error('Error fetching data:', error)
    })
}

const updateSortableData = () => {
  if (!drag.value) return
  drag.value = false
  
  const sortedData = []
  data.value.forEach((item) => {
    sortedData.push({
      id: item.id
    })
  })

  api.put('/product/image/update-sortable', {
    data: JSON.stringify(sortedData)
  }).then(() => {
    console.log('Sortable data updated successfully!')
  }).catch((error) => {
    console.error('Error updating sortable data:', error)
  })
}

getData()
</script>