<template>
  <q-page>
    <div class="row q-px-lg">
      <div class="col-12 text-center">
        <h3>Login Page</h3>
      </div>
      <div class="col-12">
        <q-form class="row q-gutter-y-sm" @submit.prevent="submitData">
          <div class="col-12">
            <q-input
              type="email"
              v-model="email"
              label="Email"
              outlined
              :error="errorMessages.email.length > 0"
              :error-message="errorMessages.email"
            />
          </div>
          <div class="col-12">
            <q-input
              type="password"
              v-model="password"
              label="Password"
              outlined
              :error="errorMessages.password.length > 0"
              :error-message="errorMessages.password"
            />
          </div>
          
          <div class="col-12 text-center q-mt-md">
            <q-btn color="primary" label="Login" type="submit"></q-btn>
          </div>

          <div class="col-12 text-center q-mt-sm">
            <span>Don't have an account? </span>
            <span 
              class="text-primary cursor-pointer text-weight-bold" 
              @click="router.push({ name: 'Register Page' })"
            >
              Register here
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

const email = ref('')
const password = ref('')
const errorMessages = ref({
  email: '',
  password: ''
})

const submitData = () => {
  console.log('sending:', { email: email.value, password: password.value })
  api
    .post('login', {
      
      email: email.value,
      password: password.value,
    })
    .then((response) => {
      $q.notify({
        type: 'positive',
        message: 'Login successful',
      })
      
     const prefix = process.env.SESSION_PREFIX || 'session_'
      localStorage.setItem(prefix + 'token', response.token)
      const userRole = response.data.role_code || 'M' 
      localStorage.setItem(prefix + 'role', userRole)
      if (userRole === 'A') {
        router.push({ name: 'Admin Page' }) 
      } else {
        router.push({ name: 'Customer Page' }) 
      }
    })
    
    .catch((error) => {
      errorMessages.value.email = error.messages.email || ''
      errorMessages.value.password = error.messages.password || ''
    })
}
</script>