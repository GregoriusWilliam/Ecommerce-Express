<template>
  <q-layout view="hHh Lpr lFf" class="admin-layout">

    <!-- Sidebar -->
    <q-drawer
      v-model="leftDrawerOpen"
      show-if-above
      :width="256"
      :breakpoint="768"
      class="admin-sidebar"
    >
      <div class="sidebar-inner">
        <div class="sidebar-brand">
          <div class="sidebar-brand-title">Admin Console</div>
          <div class="sidebar-brand-sub">System Management</div>
        </div>
        <nav class="sidebar-nav">
          <router-link
            v-for="(menuRow, index) in menuData"
            :key="index"
            :to="{ name: menuRow.routeName }"
            class="sidebar-link"
            active-class="sidebar-link--active"
          >
            <q-icon :name="menuRow.icon" size="1.1rem" />
            {{ menuRow.title }}
          </router-link>
        </nav>
        <div class="sidebar-footer">
          <div class="sidebar-avatar">AD</div>
          <div>
            <div class="sidebar-admin-name">Admin User</div>
            <div class="sidebar-admin-role">Super Administrator</div>
          </div>
        </div>
      </div>
    </q-drawer>

    <!-- Top Bar -->
    <q-header class="admin-header">
      <div class="header-inner">
        <div class="header-left">
          <q-btn flat dense round icon="menu" class="header-menu-btn" @click="toggleLeftDrawer" />
          <span class="header-title">Admin Panel</span>
        </div>
        <div class="header-right">
          <q-icon name="notifications" size="1.3rem" class="header-icon" />
          <q-icon name="settings" size="1.3rem" class="header-icon" />
          <button class="logout-btn" @click="logout">LOGOUT</button>
        </div>
      </div>
    </q-header>

    <!-- Content -->
    <q-page-container class="admin-content">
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
  { title: 'Dashboard',          routeName: 'Dashboard Page',          icon: 'dashboard' },
  { title: 'User',               routeName: 'Admin Page',              icon: 'person' },
  { title: 'Product Category',   routeName: 'Product Category Page',   icon: 'category' },
  { title: 'Product',            routeName: 'Product Page',            icon: 'inventory_2' },
  { title: 'Profile Page',       routeName: 'Profile Update Page',     icon: 'account_circle' },
  { title: 'Change Password',    routeName: 'Change Password Page',    icon: 'lock_reset' },
  { title: 'Manage Transaction', routeName: 'Manage Order Page',       icon: 'receipt_long' },
])

const prefix = process.env.SESSION_PREFIX || 'session_'

if (
  typeof localStorage.getItem(prefix + 'token') === 'undefined' ||
  localStorage.getItem(prefix + 'token') === null ||
  localStorage.getItem(prefix + 'token') === ''
) {
  $q.notify({ position: 'top', type: 'negative', message: 'Please login to continue' })
  router.push({ name: 'Login Page' })
} else if (localStorage.getItem(prefix + 'role') !== 'A') {
  $q.notify({ position: 'top', type: 'negative', message: 'Not Admin' })
  router.push({ name: 'Login Page' })
}

const logout = () => {
  $q.dialog({
    title: 'Logout',
    message: 'Are you sure you want to logout?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    $q.notify({ position: 'top', type: 'positive', message: 'Logout successful' })
    localStorage.removeItem(prefix + 'token')
    router.push({ name: 'Login Page' })
  })
}
</script>

<style scoped>
/* ── Layout ───────────────────────────────── */
.admin-layout {
  background: #f9f9f9;
}

/* ── Sidebar ──────────────────────────────── */
:deep(.admin-sidebar .q-drawer) {
  background: #fafafa !important;
  border-right: 1px solid #ebebeb !important;
}

.sidebar-inner {
  display: flex;
  flex-direction: column;
  height: 100%;
  padding: 32px 0;
}

.sidebar-brand {
  padding: 0 24px 40px;
}

.sidebar-brand-title {
  font-size: 1.05rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  color: #111;
  text-transform: uppercase;
  margin-bottom: 4px;
}

.sidebar-brand-sub {
  font-size: 0.58rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #aaa;
}

.sidebar-nav {
  display: flex;
  flex-direction: column;
  flex: 1;
}

.sidebar-link {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 14px 24px;
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #888;
  text-decoration: none;
  transition: color 0.15s, background 0.15s;
  border-left: 3px solid transparent;
}

.sidebar-link:hover {
  color: #111;
  background: #f0f0f0;
}

.sidebar-link--active {
  color: #111 !important;
  background: #f0f0f0 !important;
  border-left-color: #111 !important;
}

.sidebar-footer {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 24px;
  border-top: 1px solid #ebebeb;
  margin-top: auto;
}

.sidebar-avatar {
  width: 32px;
  height: 32px;
  background: #111;
  color: #fff;
  font-size: 0.6rem;
  font-weight: 900;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.sidebar-admin-name {
  font-size: 0.65rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #111;
}

.sidebar-admin-role {
  font-size: 0.58rem;
  color: #aaa;
  margin-top: 2px;
}

/* ── Header ───────────────────────────────── */
:deep(.admin-header) {
  background: #fff !important;
  border-bottom: 1px solid #ebebeb !important;
  box-shadow: none !important;
  height: 72px !important;
}

.header-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 40px;
  height: 72px;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 12px;
}

.header-menu-btn {
  color: #111 !important;
}

.header-title {
  font-size: 1.2rem;
  font-weight: 900;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 24px;
}

.header-icon {
  color: #888;
  cursor: pointer;
  transition: color 0.15s;
}

.header-icon:hover {
  color: #111;
}

.logout-btn {
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #111;
  background: none;
  border: none;
  cursor: pointer;
  font-family: inherit;
  transition: opacity 0.15s;
}

.logout-btn:hover {
  opacity: 0.6;
}

/* ── Content ──────────────────────────────── */
:deep(.admin-content) {
  background: #f9f9f9;
}
</style>