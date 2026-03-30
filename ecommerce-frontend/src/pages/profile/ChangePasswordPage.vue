<template>
  <q-page>
    <div class="row q-px-md">
      <div class="col-12">
        <h5>Change Password Page</h5>
      </div>

      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">

          <div class="col-12">
            <q-input 
              type="password" 
              outlined 
              v-model="oldPassword" 
              label="Old Password"
              :error="errorMessages.oldPassword.length > 0"
              :error-message="errorMessages.oldPassword"
            />
          </div>

          <div class="col-12">
            <q-input 
              type="password" 
              outlined 
              v-model="password" 
              label="Password"
              :error="errorMessages.password.length > 0"
              :error-message="errorMessages.password"
            />
          </div>

          <div class="col-12">
            <q-input 
              type="password" 
              outlined 
              v-model="confirmPassword" 
              label="Confirm Password"
              :error="errorMessages.confirmPassword.length > 0"
              :error-message="errorMessages.confirmPassword"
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
import { useRouter } from 'vue-router'
import { api } from 'boot/axios'

const prefix = process.env.SESSION_PREFIX || 'session_'
const isAdmin = localStorage.getItem(prefix + 'role') === 'A'

const $q = useQuasar()
const router = useRouter()

const password = ref('')
const confirmPassword = ref('')
const oldPassword = ref('')

const errorMessages = ref({
  oldPassword: '',
  password: '',
  confirmPassword: '',
})

const cancel = () => {
  $q.dialog({
    title: 'Cancel Insertion',
    message: 'Are you sure you want to cancel?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    router.push({ name: 'Customer Page' })
  })
}

const submitData = () => {
  api.put('profile/change-password', {
    oldPassword: oldPassword.value,
    password: password.value,
    passwordConfirmation: confirmPassword.value,
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Change Password success!'
    })
    oldPassword.value = ''
    password.value = ''
    confirmPassword.value = ''
    router.push({ name: isAdmin ? 'Admin Page' : 'Customer Page' })
  })
  .catch((error) => {
    const errors = error.response?.data?.messages || {}
    errorMessages.value.oldPassword = errors.oldPassword || ''
    errorMessages.value.password = errors.password || ''
    errorMessages.value.confirmPassword = errors.passwordConfirmation || ''
  })
}
</script>