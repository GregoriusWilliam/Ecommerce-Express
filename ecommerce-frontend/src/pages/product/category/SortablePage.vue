<template>
  <q-page>
    <div class="row q-px-lg">
      <div class="col-12">
        <h3>Product Category Sortable</h3>
      </div>
      <div class="col-12 text-right q-mb-md">
        <q-btn color="primary" label="Back to Home" :to="{ name: 'Product Category Page' }" />
      </div>

      <div class="col-12">
        <draggable
          v-model="data"
          group="product-category"
          @start="drag = true"
          @end="updateSortableData"
          item-key="id"
        >
          <template #item="{ element }">
            <q-card>
              <q-card-section>
                <h6>{{ element.title }}</h6>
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
import { api } from 'boot/axios'
import draggable from 'vuedraggable' 

const drag = ref(false)
const data = ref([])

const getData = () => {
  api.get('product-category/sortable-data')
    .then((response) => {
      data.value = response.data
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

  api.put('/product-category/update-sortable', {
    data: JSON.stringify(sortedData)
  }).then(() => {
    console.log('Sortable data updated successfully!')
  }).catch((error) => {
    console.error('Error updating sortable data:', error)
  })
}

getData()
</script>