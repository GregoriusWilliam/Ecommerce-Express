<template>
  <q-page>
    <div class="row q-px-lg">
      <div class="col-12 text-center">
        <h3>Register Page</h3>
      </div>

      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row q-gutter-y-sm">

          <div class="col-12">
            <q-input 
              outlined 
              v-model="user_name" 
              label="Name" 
              :error="errorMessages.user_name.length > 0" 
              :error-message="errorMessages.user_name"
            />
          </div>

          <div class="col-12">
            <q-input 
              type="email" 
              outlined 
              v-model="user_email" 
              label="Email" 
              :error="errorMessages.user_email.length > 0" 
              :error-message="errorMessages.user_email"
            />
          </div>

          <div class="col-12">
            <q-input 
              outlined 
              v-model="user_phonenumber"
              label="Phone Number"
              :error="errorMessages.user_phonenumber.length > 0"
              :error-message="errorMessages.user_phonenumber"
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

          <div class="col-12 text-center q-mt-md">
            <q-btn label="Register" type="submit" color="primary" />
          </div>

          <div class="col-12 text-center q-mt-sm">
            <span>Already have an account? </span>
            <span 
              class="text-primary cursor-pointer text-weight-bold" 
              @click="router.push({ name: 'Login Page' })"
            >
              Login here
            </span>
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

const user_name = ref('')
const user_email = ref('')
const password = ref('')
const confirmPassword = ref('')
const user_phonenumber = ref('')

const errorMessages = ref({
  user_name: '',
  user_email: '',
  password: '',
  confirmPassword: '',
  user_phonenumber: ''
})

const submitData = () => {
  api.post('register', {
    userName: user_name.value,
    userEmail: user_email.value,
    userPassword: password.value,
    passwordConfirmation: confirmPassword.value,
    userPhonenumber: user_phonenumber.value
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Registration successful! Please login.'
    })
    router.push({ name: 'Login Page' })
  })
  .catch((error) => {
    const errors = error?.messages || {}
    console.log(errors)
    
    errorMessages.value.user_name = errors.userName || ''
    errorMessages.value.user_email = errors.userEmail || ''
    errorMessages.value.password = errors.userPassword || ''
    errorMessages.value.confirmPassword = errors.passwordConfirmation || ''
    errorMessages.value.user_phonenumber = errors.userPhonenumber || ''
  })
}
</script>