<template>
  <q-page />
</template>

<script setup>
import { useRouter } from 'vue-router'
const router = useRouter()
router.replace({ name: 'Admin Page' })
</script>