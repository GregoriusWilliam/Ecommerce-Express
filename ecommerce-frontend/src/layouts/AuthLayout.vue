<template>
  <q-layout view="lHh Lpr lFf">
    <q-header elevated>
      <q-toolbar>
        <q-btn
          flat
          dense
          round
          icon="menu"
          aria-label="Menu"
          @click="toggleLeftDrawer"
        />

        <q-toolbar-title> Project Training </q-toolbar-title>

        <q-btn color="negative" label="Logout" @click="logout"></q-btn>
      </q-toolbar>
    </q-header>

    <q-drawer v-model="leftDrawerOpen" show-if-above bordered>
      <q-list>
        <q-item-label header> Menu </q-item-label>

        <q-item
          clickable
          v-for="(menuRow, index) in menuData"
          :key="index"
          @click="router.push({ name: menuRow.routeName })"
        >
          <q-item-section v-if="menuRow.icon" avatar>
            <q-icon :name="menuRow.icon" />
          </q-item-section>

          <q-item-section>
            <q-item-label>{{ menuRow.title }}</q-item-label>
          </q-item-section>
        </q-item>
      </q-list>
    </q-drawer>

    <q-page-container>
      <router-view />
    </q-page-container>
  </q-layout>
</template>

<script setup>
import { ref } from 'vue'
import { useQuasar } from 'quasar'
import { useRouter } from 'vue-router'

const $q = useQuasar()
const router = useRouter()


const leftDrawerOpen = ref(false)

const toggleLeftDrawer = () => {
  leftDrawerOpen.value = !leftDrawerOpen.value
}

const menuData = ref([
  {
    title: 'User',
    routeName: 'Admin Page', 
    icon: 'people'
  },
   {
    title: 'Product Category',
    routeName: 'Product Category Page', 
    icon: 'category'
  },
  {
    title: 'Product',
    routeName: 'Product Page', 
    icon: 'shopping_cart'
  },
  {
    title: 'Profile Page',
    routeName: 'Profile Update Page', 
    icon: 'person'
  },
  {
    title: 'Change Password',
    routeName: 'Change Password Page', 
    icon: 'lock'
  },
  {
    title: 'Manage Transaction',
    routeName: 'Manage Order Page', 
    icon: 'sheet'
  }


])

console.log('AuthLayout loaded')
const prefix = process.env.SESSION_PREFIX || 'session_'
console.log(localStorage.getItem(prefix + 'token'))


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
}else if (localStorage.getItem(prefix + 'role') !== 'A') {
  $q.notify({
    position: 'top',
    type: 'negative',
    message: 'Not Admin',
  })
  router.push({ name: 'Customer Page' })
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
    router.push({ name: 'Login Page' })
  })
}
</script>