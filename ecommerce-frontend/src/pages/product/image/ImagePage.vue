<template>
  <q-page>
    <div class="row q-px-lg">
      <div class="col-12">
        <h3>Product Image</h3>
      </div>
      <div class="col-12 text-right q-mb-md">
        <q-btn
          color="primary"
          label="Sort Product Image"
          :to="{ name: 'Product Image Sortable Page' }"
          class="q-mr-sm"
        />
        <q-btn
          color="primary"
          label="Insert Product Image"
          :to="{ name: 'Product Image Insert Page' }"
        />
      </div>
      
      <div class="col-12">
        <q-table
          :rows="data"
          :columns="columns"
          row-key="id"
          v-model:pagination="pagination"
          :loading="loading"
          :filter="filter"
          @request="getData"
        >
          <template v-slot:body-cell-image="props">
            <q-td :props="props">
              <img
                :src="props.row.image"
                alt="Product Image"
                style="max-width: 100px; max-height: 100px"
              />
            </q-td>
          </template>

          <template v-slot:body-cell-action="props">
            <q-td :props="props">
              <q-btn
              size="sm" color="primary" label="Edit" class="q-mr-xs"
              :to="{ name: 'Product Image Update Page', params: { id: props.row.id, productId: route.params.id} }"
              />
            <q-btn
              size="sm" color="negative" label="Delete"
              @click="deleteData(props.row.id)"
              />
            </q-td>
          </template>
        </q-table>
      </div>
    </div>
  </q-page>
</template>

  <script setup>
  import { ref } from 'vue'
  import { api } from 'boot/axios';
  import { useQuasar } from 'quasar'
  import { useRoute } from 'vue-router'

  const route = useRoute()
  const $q = useQuasar()
  const columns = ref([
      { name: 'image', label: 'image', field: 'image', align: 'left' , sortable:true },
      { name: 'show', label: 'show/hide', field: 'showLabel', align: 'left' , sortable:true },
      { name: 'action', label: 'Action', field: 'action', align: 'left' , sortable:true}
  ])

  const filter = ref('')
      const loading = ref(false)
      const pagination = ref({
        sortBy: '',
        descending: false,
        page: 1,
        rowsPerPage: 3,
        rowsNumber: 10
      })

  const data = ref([])

const getData = (props) => {
  const { page, rowsPerPage, sortBy, descending } = props.pagination
  const filter = props.filter
  
  const params = {
    page,
    rowsPerPage,
    sortBy,
    descending,
    filter,
  }

  api.get('/product/image/' + route.params.id, { params }) 
    .then((response) => {
      data.value = response.data
      
      data.value.forEach((item) => {
        console.log('Image URL debugging')
        
      
        api
          .get(`/product/image/load-image/${item.id}`, { 
            responseType: 'blob', 
          })
          .then((imageResponse) => {
            console.log(imageResponse) 
            
            
            const imageUrl = URL.createObjectURL(imageResponse)
            item.image = imageUrl
          })
          .catch((error) => {
            console.error('Error loading image:', error)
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
  getData({
    pagination: pagination.value,
    filter: filter.value,
  });

  const deleteData = (id) => {
    $q.dialog({
      title: 'Confirm',
      message: `Are you sure you want to delete this product image?`,
      cancel: true,
      persistent: true,
    }).onOk(() => {
      api.delete(`product/image/delete/${id}`)
        .then(() => {
          $q.notify({
            type: 'positive',
            message: 'Product Category deleted successfully!'
          })
          getData({pagination: pagination.value,
    filter: filter.value}) 
        })
        .catch((error) => {
          $q.notify({
            type: 'negative',
            message: 'Failed to delete image'
          })
          console.error(error)
        })
    })
  }

  </script>