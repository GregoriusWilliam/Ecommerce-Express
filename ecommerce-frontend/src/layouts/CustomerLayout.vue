<template>
  <q-layout view="hHh lpR fFf">
    <q-header
      flat
      class="customer-header"
      :style="isHomePage
        ? 'background: transparent !important; box-shadow: none !important;'
        : 'background: #fff !important; box-shadow: 0 1px 4px rgba(0,0,0,0.08) !important;'"
    >
      <!-- Announcement Bar: homepage only -->
      <div v-if="isHomePage" class="announcement-bar">
        <div class="marquee-track">
          <span v-for="n in 8" :key="n" class="marquee-item">
            DISCOVER OUR BEST SELLERS &nbsp;&bull;&nbsp;
            <span class="marquee-link">SHOP NOW</span>
            &nbsp;&bull;&nbsp;
          </span>
        </div>
      </div>

      <q-toolbar class="customer-toolbar">
        <q-space />

        <!-- Center: Nav Links (absolutely centered) -->
        <div class="nav-links">
          <q-btn flat no-caps :class="['nav-link', isHomePage ? 'nav-link-light' : 'nav-link-dark']" label="Home" @click="router.push({ name: 'Customer Page' })" />
          <q-btn flat no-caps :class="['nav-link', isHomePage ? 'nav-link-light' : 'nav-link-dark']" label="Products" @click="router.push({ name: 'Products Page' })" />
          <q-btn flat no-caps :class="['nav-link', isHomePage ? 'nav-link-light' : 'nav-link-dark']" label="History" @click="router.push({ name: 'History Page' })" />

        </div>

        <q-space />

        <!-- Right: Icons -->
        <q-btn flat round icon="shopping_bag" :class="['nav-icon-btn', isHomePage ? 'nav-icon-light' : 'nav-icon-dark']" @click="router.push({ name: 'Cart Page' })" />

        <q-btn flat round icon="person_outline" :class="['nav-icon-btn', isHomePage ? 'nav-icon-light' : 'nav-icon-dark']">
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
              <q-separator />
              <q-item clickable v-close-popup @click="logout">
                <q-item-section avatar><q-icon name="logout" /></q-item-section>
                <q-item-section>Logout</q-item-section>
              </q-item>
            </q-list>
          </q-menu>
        </q-btn>
      </q-toolbar>
    </q-header>

    <q-page-container :style="isHomePage ? 'padding-top: 0 !important' : ''">
      <router-view />
    </q-page-container>

    <q-btn
      fab
      color="primary"
      icon="chat"
      label="AI Chatbot"
      class="fixed-bottom-left q-mb-lg q-ml-lg shadow-4 chatbot-fab"
      style="z-index:9999;"
      @click="router.push({ path: '/chat' })"
    />
  </q-layout>
</template>

<script setup>
import { computed } from 'vue'
import { useQuasar } from 'quasar'
import { useRouter, useRoute } from 'vue-router'

const $q = useQuasar()
const router = useRouter()
const route = useRoute()

const isHomePage = computed(() => route.name === 'Customer Page')

const prefix = process.env.SESSION_PREFIX || 'session_'

if (
  typeof localStorage.getItem(prefix + 'token') === 'undefined' ||
  localStorage.getItem(prefix + 'token') === null ||
  localStorage.getItem(prefix + 'token') === ''
) {
  $q.notify({ position: 'top', type: 'negative', message: 'Please login to continue' })
  router.push({ name: 'Login Page' })
}

const logout = () => {
  $q.dialog({
    title: 'Logout',
    message: 'Are you sure you want to logout?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    $q.notify({ position: 'top', type: 'positive', message: 'Logout successful' })
    localStorage.removeItem(prefix + 'token')
    localStorage.removeItem(prefix + 'role')
    router.push({ name: 'Login Page' })
  })
}
</script>

<style scoped>
.customer-toolbar {
  min-height: 64px;
  padding: 0 32px;
  position: relative;
}

.customer-logo {
  font-size: 1.1rem;
  font-weight: 700;
  letter-spacing: -0.3px;
  color: #fff;
  cursor: pointer;
  flex: 0 0 auto;
  max-width: fit-content;
}

.nav-links {
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 4px;
}

.nav-link {
  font-size: 0.95rem;
  font-weight: 500;
  padding: 6px 14px;
  border-radius: 4px;
}

.nav-link-light {
  color: #fff !important;
}

.nav-link-light:hover {
  background: rgba(255, 255, 255, 0.12);
}

.nav-link-dark {
  color: #111 !important;
}

.nav-link-dark:hover {
  background: rgba(0, 0, 0, 0.06);
}

.nav-icon-btn {
  margin-left: 4px;
}

.nav-icon-light {
  color: #fff !important;
}

.nav-icon-dark {
  color: #111 !important;
}

.announcement-bar {
  background: #111;
  color: #fff;
  padding: 9px 0;
  overflow: hidden;
  white-space: nowrap;
}

.marquee-track {
  display: inline-block;
  animation: marquee 35s linear infinite;
}

.marquee-item {
  font-size: 10px;
  font-weight: 700;
  letter-spacing: 1.8px;
  text-transform: uppercase;
  padding: 0 20px;
}

.marquee-link {
  text-decoration: underline;
  cursor: pointer;
}

@keyframes marquee {
  0%   { transform: translateX(0); }
  100% { transform: translateX(-50%); }
}
</style>

<style>
/* Header background handled by inline :style binding */

.q-layout {
  background: #fff;
}
</style>