<template>
  <q-page>
    <div class="row">
      <div class="col-12">
        <h5>Insert Admin Page</h5>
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

          <div class="col-12">
            <q-input 
              outlined 
              v-model="userPhonenumber"
              label="Phone Number"
              :error="errorMessages.userPhonenumber.length > 0"
              :error-message="errorMessages.userPhonenumber"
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

const $q = useQuasar()
const router = useRouter()

const userName = ref('')
const userEmail = ref('')
const password = ref('')
const confirmPassword = ref('')
const userPhonenumber = ref('')

const errorMessages = ref({
  userName: '',
  userEmail: '',
  password: '',
  confirmPassword: '',
  userPhonenumber: ''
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
  api.post('user/insert', {
    userName: userName.value,
    userEmail: userEmail.value,
    userPassword: password.value,
    passwordConfirmation: confirmPassword.value,
    userPhonenumber: userPhonenumber.value
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Admin inserted successfully!'
    })
    router.push({ name: 'Admin Page' })
  })
  .catch((error) => {
    const errors = error.messages || {}
    console.log(errors)
    errorMessages.value.userName = errors.userName || ''
    errorMessages.value.userEmail = errors.userEmail || ''
    errorMessages.value.password = errors.userPassword || ''
    errorMessages.value.confirmPassword = errors.passwordConfirmation || ''
    errorMessages.value.userPhonenumber = errors.userPhonenumber || ''
  })
}
</script>