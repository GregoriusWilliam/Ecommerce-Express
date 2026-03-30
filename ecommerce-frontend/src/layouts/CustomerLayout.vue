<template>
  <q-layout view="hHh lpR fFf">
    <q-header elevated class="bg-primary text-white">
      <q-toolbar>
        <q-toolbar-title class="text-weight-bold">
          <q-icon name="store" size="md" class="q-mr-sm" />
          ecommerce
        </q-toolbar-title>

        <q-space />

        <q-btn flat icon="home" label="Home" @click="router.push({ name: 'Customer Page' })" />
        <q-btn flat icon="history" label="History"  @click="router.push({ name: 'History Page' })"/>

        <q-btn flat icon="shopping_cart" label="Cart"  @click="router.push({ name: 'Cart Page' })"/>

        <q-btn flat icon="person" label="Profile">
          <q-menu>
            <q-list style="min-width: 160px">
              <q-item clickable v-close-popup @click="router.push({ name: 'Customer Profile Update Page' })">
                <q-item-section avatar><q-icon name="edit" /></q-item-section>
                <q-item-section>Update Profile</q-item-section>
              </q-item>
              <q-item clickable v-close-popup @click="router.push({ name: 'Customer Change Password Page' })">
                <q-item-section avatar><q-icon name="lock" /></q-item-section>
                <q-item-section>Change Password</q-item-section>
              </q-item>
            </q-list>
          </q-menu>
        </q-btn>

        <q-btn color="negative" label="Logout" @click="logout"></q-btn>
      </q-toolbar>
    </q-header>

    <q-page-container class="bg-grey-2">
      <router-view />
    </q-page-container>
  </q-layout>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { useRouter } from 'vue-router'

const $q = useQuasar()
const router = useRouter()

console.log('CustomerLayout loaded')
const prefix = process.env.SESSION_PREFIX || 'session_'

if (
  typeof localStorage.getItem(prefix + 'token') === 'undefined' ||
  localStorage.getItem(prefix + 'token') === null ||
  localStorage.getItem(prefix + 'token') === ''
) {
  $q.notify({
    position: 'top',
    type: 'negative',
    message: 'Please login to continue',
  })
  router.push({ name: 'Login Page' })
} 

else if (localStorage.getItem(prefix + 'role') === 'A') {
  $q.notify({
    position: 'top',
    type: 'info',
    message: 'Not an customer.',
  })
  router.push({ name: 'Admin Page' })
}


const logout = () => {
  $q.dialog({
    title: 'Logout',
    message: 'Are you sure you want to logout?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    $q.notify({
      position: 'top',
      type: 'positive',
      message: 'Logout successful',
    })
    localStorage.removeItem(prefix + 'token')
    localStorage.removeItem(prefix + 'role') 
    router.push({ name: 'Login Page' })
  })
}
</script>