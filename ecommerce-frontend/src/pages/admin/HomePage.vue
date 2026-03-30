<template>
<q-page-container>
<q-page>
<div class="row q-px-lg">
    <div class="col-12">
        <h5>User List Page</h5>
    </div>
    <div class="col-12 text-right q-mb-md">
        <q-btn label="Add Admin" color="primary" :to="{ name: 'Insert Admin Page' }" />

    </div>
    <div class="col-12">
    <q-table title="User List" :rows="data" :columns="columns" row-key="id" >
     <template v-slot:body-cell-action="props">
  <q-td :props="props">
    <q-btn size="sm" color="primary" label="Edit" :to="{ name: 'User Update Page', params: { id: props.row.id } }"
    />
    <q-btn size="sm" color="negative" label="Delete" @click="deleteData(props.row.id)"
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
  { name: 'id', label: 'ID', field: 'id', align: 'left' },
  { name: 'name', label: 'Name', field: 'name', align: 'left' },
  { name: 'email', label: 'Email', field: 'email', align: 'left' },
  { name: 'role', label: 'Role', field: 'role_id', align: 'left' },
  { name: 'phoneNumber', label: 'Phone Number', field: 'phone_number', align: 'left' },
  { name: 'action', label: 'Action', field: 'action', align: 'left' }
])
const data = ref([])

const getData = () => {
    api.get('/user/').
    then(response => {
        data.value = response.data 
    })
    .catch((error) => {
        console.error('error fetching data:', error );
    });
}
getData();

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: `Are you sure you want to delete this user?`,
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`user/delete/${id}`)
      .then(() => {
        $q.notify({
          type: 'positive',
          message: 'User deleted successfully!'
        })
        getData() 
      })
      .catch((error) => {
        $q.notify({
          type: 'negative',
          message: 'Failed to delete user'
        })
        console.error(error)
      })
  })
}

</script>