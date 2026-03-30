<template>
  <q-page>
    <div class="row q-px-md">
      <div class="col-12">
        <h3>Profile Update</h3>
      </div>
      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">
          
          <div class="col-12">
            <q-input
              outlined
              type="email"
              v-model="email"
              label="Email"
              :error="errorMessages.email.length > 0"
              :error-message="errorMessages.email"
            />
          </div>

          <div class="col-12">
            <q-input
              outlined
              v-model="name"
              label="Name"
              :error="errorMessages.name.length > 0"
              :error-message="errorMessages.name"
            />
          </div>

          <div class="col-12">
            <q-btn type="submit" color="primary" label="Submit"></q-btn>
          </div>

        </q-form>
      </div>
    </div>
  </q-page>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { ref } from 'vue'
import { api } from 'boot/axios'

const $q = useQuasar()

const email = ref('')
const name = ref('')

const errorMessages = ref({
  email: '',
  name: '',
})

const getData = () => {
  api
    .get('profile/detail-update')
    .then((response) => {
      email.value = response.data.email
      name.value = response.data.name
    })
    .catch((error) => {
      console.log(error)
    })
}

getData()

const submitData = () => {
  api
    .put('profile/update', {
      email: email.value,
      name: name.value,
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Update Profile success!',
      })
      errorMessages.value.email = ''
      errorMessages.value.name = ''
    })
    .catch((error) => {
      const errors = error.response?.data?.messages || {}
      errorMessages.value.email = errors.email || ''
      errorMessages.value.name = errors.name || ''
    })
}
</script>