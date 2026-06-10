<template>
  <q-page class="sort-page">

    <!-- Header -->
    <div class="page-header">
      <div>
        <div class="page-eyebrow">Product Images</div>
        <h1 class="page-title">Sort Order</h1>
      </div>
      <router-link
        :to="{ name: 'Product Image Page', params: { id: route.params.id } }"
        class="btn-outline"
      >
        <q-icon name="arrow_back" size="1rem" />
        BACK TO IMAGES
      </router-link>
    </div>

    <div class="sort-hint">Drag items to reorder. Changes save automatically on drop.</div>

    <!-- Loading -->
    <div v-if="loading" class="sort-loading">
      <q-spinner size="2rem" color="grey-6" />
    </div>

    <!-- Drag List -->
    <draggable
      v-else
      v-model="data"
      group="product-image"
      @start="drag = true"
      @end="updateSortableData"
      item-key="id"
      class="sort-list"
    >
      <template #item="{ element, index }">
        <div class="sort-item">
          <div class="sort-index">{{ String(index + 1).padStart(2, '0') }}</div>
          <div class="sort-thumb">
            <img
              v-if="element.image"
              :src="element.image"
              alt="product image"
              class="sort-img"
            />
            <q-icon v-else name="image" size="1.4rem" color="grey-4" />
          </div>
          <div class="sort-meta">
            <div class="sort-label">Image {{ index + 1 }}</div>
            <div class="sort-visibility" :class="element.show ? 'vis-show' : 'vis-hide'">
              {{ element.show ? 'VISIBLE' : 'HIDDEN' }}
            </div>
          </div>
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
import { useRoute } from 'vue-router'
import { api } from 'boot/axios'
import draggable from 'vuedraggable'

const route = useRoute()
const drag = ref(false)
const data = ref([])
const loading = ref(false)

const getData = () => {
  loading.value = true
  api.get('product/image/sortable-data/' + route.params.id)
    .then((response) => {
      data.value = response.data
      data.value.forEach((item) => {
        api.get(`/product/image/load-image/${item.id}`, { responseType: 'blob' })
          .then((imageResponse) => {
            item.image = URL.createObjectURL(imageResponse)
          })
          .catch((error) => {
            console.error(`Error loading image for ID ${item.id}:`, error)
          })
      })
    })
    .catch((error) => {
      console.error('Error fetching data:', error)
    })
    .finally(() => {
      loading.value = false
    })
}

const updateSortableData = () => {
  if (!drag.value) return
  drag.value = false
  const sortedData = data.value.map(item => ({ id: item.id }))
  api.put('/product/image/update-sortable', { data: JSON.stringify(sortedData) })
    .catch((error) => {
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
  transition: background 0.15s, color 0.15s;
  white-space: nowrap;
}
.btn-outline:hover { background: #111; color: #fff; }

.sort-hint {
  font-size: 0.65rem;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: #bbb;
  margin-bottom: 32px;
}

.sort-loading {
  display: flex;
  justify-content: center;
  padding: 64px 0;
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
  padding: 16px 24px;
  display: flex;
  align-items: center;
  gap: 20px;
  cursor: grab;
  transition: box-shadow 0.15s;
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

.sort-thumb {
  width: 72px;
  height: 72px;
  background: #f3f3f3;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  overflow: hidden;
}

.sort-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.sort-meta {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.sort-label {
  font-size: 0.875rem;
  font-weight: 800;
  letter-spacing: -0.3px;
  text-transform: uppercase;
  color: #111;
}

.sort-visibility {
  display: inline-block;
  font-size: 0.55rem;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  padding: 3px 10px;
}

.vis-show {
  background: #dcfce7;
  color: #16a34a;
}

.vis-hide {
  background: #f3f3f3;
  color: #999;
}

.sort-handle { flex-shrink: 0; }
</style>