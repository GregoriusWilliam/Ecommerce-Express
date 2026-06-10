<template>
  <q-page class="sort-page">

    <!-- Header -->
    <div class="page-header">
      <div>
        <div class="page-eyebrow">Category</div>
        <h1 class="page-title">Sort Order</h1>
      </div>
      <router-link :to="{ name: 'Product Category Page' }" class="btn-outline">
        <q-icon name="arrow_back" size="1rem" />
        BACK TO CATEGORIES
      </router-link>
    </div>

    <div class="sort-hint">Drag items to reorder. Changes save automatically on drop.</div>

    <!-- Drag list -->
    <draggable
      v-model="data"
      group="product-category"
      @start="drag = true"
      @end="updateSortableData"
      item-key="id"
      class="sort-list"
    >
      <template #item="{ element, index }">
        <div class="sort-item">
          <div class="sort-index">{{ String(index + 1).padStart(2, '0') }}</div>
          <div class="sort-name">{{ element.title }}</div>
          <div class="sort-handle">
            <q-icon name="drag_indicator" size="1.4rem" color="grey-5" />
          </div>
        </div>
      </template>
    </draggable>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import draggable from 'vuedraggable'

const drag = ref(false)
const data = ref([])

const getData = () => {
  api.get('product-category/sortable-data')
    .then((response) => {
      data.value = response.data
    })
    .catch((error) => {
      console.error('Error fetching data:', error)
    })
}

const updateSortableData = () => {
  if (!drag.value) return
  drag.value = false

  const sortedData = data.value.map(item => ({ id: item.id }))

  api.put('/product-category/update-sortable', {
    data: JSON.stringify(sortedData)
  }).catch((error) => {
    console.error('Error updating sortable data:', error)
  })
}

getData()
</script>

<style scoped>
.sort-page {
  padding: 48px 56px;
  min-height: 100vh;
}

/* ── Header ──────────────────────────────────── */
.page-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 8px;
  gap: 24px;
  flex-wrap: wrap;
}

.page-eyebrow {
  font-size: 0.6rem;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: #aaa;
  margin-bottom: 8px;
}

.page-title {
  font-size: 2.8rem;
  font-weight: 900;
  letter-spacing: -2px;
  text-transform: uppercase;
  color: #111;
  margin: 0;
  line-height: 1;
}

.btn-outline {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  border: 2px solid #111;
  color: #111;
  padding: 12px 24px;
  font-size: 0.68rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  text-decoration: none;
  cursor: pointer;
  transition: background 0.15s, color 0.15s;
  white-space: nowrap;
}

.btn-outline:hover {
  background: #111;
  color: #fff;
}

.sort-hint {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #bbb;
  margin-bottom: 32px;
}

/* ── Drag List ───────────────────────────────── */
.sort-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.sort-item {
  background: #fff;
  border: 1px solid #ebebeb;
  padding: 20px 32px;
  display: flex;
  align-items: center;
  gap: 24px;
  cursor: grab;
  transition: box-shadow 0.15s, background 0.15s;
  user-select: none;
}

.sort-item:hover {
  border-color: #ccc;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
}

.sort-item:active { cursor: grabbing; }

.sort-index {
  font-size: 0.75rem;
  font-weight: 900;
  letter-spacing: 1px;
  color: #ccc;
  min-width: 28px;
  font-feature-settings: "tnum";
}

.sort-name {
  flex: 1;
  font-size: 1rem;
  font-weight: 800;
  letter-spacing: -0.5px;
  text-transform: uppercase;
  color: #111;
}

.sort-handle {
  flex-shrink: 0;
}
</style>
