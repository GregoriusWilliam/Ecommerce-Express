<template>
  <q-layout>
    <q-page-container>
      <router-view />
    </q-page-container>
  </q-layout>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { useRouter } from 'vue-router'

const $q = useQuasar()
const router = useRouter()

console.log('NonAuthLayout loaded')
const prefix = process.env.SESSION_PREFIX || 'session_'
const role = localStorage.getItem(prefix + 'role')


if (
  typeof localStorage.getItem(prefix + 'token') !== 'undefined' &&
  localStorage.getItem(prefix + 'token') !== null &&
  localStorage.getItem(prefix + 'token') !== ''
) {
  $q.notify({
    position: 'top',
    type: 'negative', 
    message: 'You are already logged in'
  })

  if (role === 'A') {
    router.push({ name: 'Admin Page' }) 
  } else {
    router.push({ name: 'Customer Page' }) 
  }
}
</script>