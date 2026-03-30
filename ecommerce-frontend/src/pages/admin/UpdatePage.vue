<template>
  <q-page>
    <div class="row">
      <div class="col-12">
        <h5>Update User Page</h5>
      </div>

      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">

          <div class="col-12">
            <q-input 
              outlined 
              v-model="userName" 
              label="Name" 
              :error="errorMessages.userName.length > 0" 
              :error-message="errorMessages.userName"
            />
          </div>

          <div class="col-12">
            <q-input 
              type="email" 
              outlined 
              v-model="userEmail" 
              label="Email" 
              :error="errorMessages.userEmail.length > 0" 
              :error-message="errorMessages.userEmail"
            />
          </div>

          <div class="col-12">
            <q-input 
              outlined 
              v-model="roleId" 
              label="Role ID"
              :error="errorMessages.roleId.length > 0"
              :error-message="errorMessages.roleId"
            />
          </div>

          <div class="col-12 q-mt-md">
            <q-btn label="Submit" type="submit" color="primary" />
            <q-btn color="negative" @click="cancel()" label="Cancel" />
          </div>

        </q-form>
      </div>
    </div>
  </q-page>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { api } from 'boot/axios'

const $q = useQuasar()
const router = useRouter()
const route = useRoute()

const userName = ref('')
const userEmail = ref('')
const roleId = ref('')

const getDetailData = () => {
  api
    .get(`/user/detail-update/${route.params.id}`)
    .then(response => {
      userName.value = response.data.name
      userEmail.value = response.data.email
      roleId.value = response.data.role_id
    })
    .catch(() => {
      $q.notify({
        type: 'negative',
        message: 'Failed to load data'
      })
      router.push({ name: 'Customer Page' })
    })
}
getDetailData()

const errorMessages = ref({
  userName: '',
  userEmail: '',
  roleId: '',
})

const cancel = () => {
  $q.dialog({
    title: 'Cancel Insertion',
    message: 'Are you sure you want to cancel?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    router.push({ name: 'Admin Page' })
  })
}

const submitData = () => {
  api.put('/user/update/' + route.params.id, {
    userName: userName.value,
    userEmail: userEmail.value,
    roleId: roleId.value
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'User Updated successfully!'
    })
    router.push({ name: 'Admin Page' })
  })
  .catch((error) => {
    const errors = error.messages || {}
    console.log(errors)
    errorMessages.value.userName = errors.userName || ''
    errorMessages.value.userEmail = errors.userEmail || ''
    errorMessages.value.roleId = errors.roleId || ''
  })
}
</script>