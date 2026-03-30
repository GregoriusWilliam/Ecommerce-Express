<template>
  <q-page-container>
    <q-page>
      <div class="row q-px-lg">
        <div class="col-12">
          <h5>Product Page</h5>
        </div>
        <div class="col-12 text-right q-mb-md">
          <q-btn label="Insert Product" color="primary" :to="{ name: 'Product Insert Page' }" />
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
            <template v-slot:body-cell-action="props">
              
              <q-td :props="props">
                <q-btn 
                  size="sm" 
                  color="primary" 
                  label="Image" 
                  :to="{ name: 'Product Image Page', params: { id: props.row.id } }"
                  class="q-mr-xs"
                />
                <q-btn 
                  size="sm" 
                  color="primary" 
                  label="Edit" 
                  :to="{ name: 'Product Update Page', params: { id: props.row.id } }"
                  class="q-mr-xs"
                />
                <q-btn 
                  size="sm" 
                  color="negative" 
                  label="Delete" 
                  @click="deleteData(props.row.id)"
                />
              </q-td>
            </template>
          </q-table>
        </div>
      </div>
    </q-page>
  </q-page-container>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios';
import { useQuasar } from 'quasar'

const $q = useQuasar()

const columns = ref([
  { 
    name: 'title', 
    label: 'Title', 
    field: 'title', 
    align: 'left', 
    sortable: true 
  },
  { 
    name: 'category', 
    label: 'Category', 
    field: 'category', 
    align: 'left', 
    sortable: false
  },
  { 
    name: 'show', 
    label: 'Show / Hide', 
    field: 'showLabel', 
    align: 'left', 
    sortable: false 
  },
  { 
    name: 'action', 
    label: 'Actions', 
    field: 'action', 
    align: 'left' 
  }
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
  const filterValue = props.filter
  
  loading.value = true
  
  api.get('/product', {
    params: {
      page,
      rowsPerPage,
      sortBy,
      descending,
      filter: filterValue,
    }
  }).then(response => {
    data.value = response.data
    pagination.value.rowsNumber = response.totalData
  })
  .catch((error) => {
    console.error('Error fetching product data:', error);
  })
  .finally(() => {
    pagination.value.page = page
    pagination.value.rowsPerPage = rowsPerPage
    pagination.value.sortBy = sortBy
    pagination.value.descending = descending
    loading.value = false
  });
}

getData({
  pagination: pagination.value,
  filter: filter.value,
});

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to delete this product?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`product/delete/${id}`)
      .then(() => {
        $q.notify({
          type: 'positive',
          message: 'Product deleted successfully!'
        })
        getData({
          pagination: pagination.value,
          filter: filter.value
        }) 
      })
      .catch((error) => {
        $q.notify({
          type: 'negative',
          message: 'Failed to delete Product'
        })
        console.error(error)
      })
  })
}
</script>