<template>
  <q-page class="q-pa-md">
    <div class="row q-mb-md">
      <div class="col-12 text-h4 text-primary text-weight-bold">Manage Transactions</div>
    </div>

    <div class="row">
      <div class="col-12">
        <q-table
          flat
          bordered
          :rows="transactions"
          :columns="columns"
          row-key="id"
        >
          <template v-slot:body-cell-customerName="props">
            <q-td :props="props">
              <div class="text-weight-bold">{{ props.row.customer_name }}</div>
              <div class="text-caption text-grey">{{ props.row.customer_info }}</div>
            </q-td>
          </template>

          <template v-slot:body-cell-address="props">
            <q-td :props="props" style="max-width: 250px; white-space: normal;">
              {{ props.value }}
            </q-td>
          </template>

          <template v-slot:body-cell-items="props">
            <q-td :props="props">
              <div v-for="(item, i) in props.value" :key="i" class="text-caption">
                • {{ item }}
              </div>
            </q-td>
          </template>

          <template v-slot:body-cell-orderStatus="props">
            <q-td :props="props" class="text-center">
              <q-badge :color="getStatusColor(props.value)">
                {{ props.value }}
              </q-badge>
            </q-td>
          </template>

          <template v-slot:body-cell-totalAmount="props">
            <q-td :props="props">
              <Money3Component
                v-model="props.row.total_amount"
                v-bind="money3Options"
                readonly
                style="border: none; outline: none; background: transparent; width: 120px;"
              />
            </q-td>
          </template>

          <template v-slot:body-cell-action="props">
            <q-td :props="props" class="text-center q-gutter-x-sm">
              <q-btn 
                v-if="props.row.payment_proof"
                icon="image" 
                color="secondary" 
                flat 
                dense 
                @click="viewProof(props.row.id)" 
              />
              
              <q-btn-dropdown color="primary" label="Action" flat dense>
                <q-list style="min-width: 100px">
                  <q-item clickable v-close-popup @click="updateStatus(props.row.id, 'SUCCESS')">
                    <q-item-section class="text-positive text-weight-bold">SUCCESS</q-item-section>
                  </q-item>
                  <q-item clickable v-close-popup @click="updateStatus(props.row.id, 'FAILED')">
                    <q-item-section class="text-negative text-weight-bold">FAILED</q-item-section>
                  </q-item>
                </q-list>
              </q-btn-dropdown>
            </q-td>
          </template>
        </q-table>
      </div>
    </div>

    <q-dialog v-model="proofDialog">
      <q-card style="width: 450px">
        <q-card-section class="row items-center">
          <div class="text-h6">Payment Proof</div>
          <q-space />
          <q-btn icon="close" flat round v-close-popup />
        </q-card-section>
        <q-card-section>
          <q-img :src="selectedImage" class="rounded-borders shadow-1" />
        </q-card-section>
      </q-card>
    </q-dialog>

  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
import { Money3Component } from "v-money3"

const $q = useQuasar()
const transactions = ref([])
const proofDialog = ref(false)
const selectedImage = ref('')

const money3Options = {
  decimal: ',',
  thousands: '.',
  prefix: 'Rp ',
  suffix: '',
  precision: 0,
  masked: false,
}

const columns = [
  { name: 'createdAt', label: 'Date', align: 'left', field: 'created_at', sortable: true },
  { name: 'customerName', label: 'Customer', align: 'left', field: 'customer_name' },
  { name: 'address', label: 'Shipping Address', align: 'left', field: 'address' },
  { name: 'items', label: 'Purchased Items', align: 'left', field: 'items' },
  { name: 'totalAmount', label: 'Total Payment', align: 'right', field: 'total_amount' },
  { name: 'orderStatus', label: 'Status', align: 'center', field: 'order_status' },
  { name: 'action', label: 'Action', align: 'center' }
]

const getData = () => {
  api.get('order/admin').then((res) => {
    transactions.value = res.data 
  })
}
getData()

const viewProof = (uuid) => {
  selectedImage.value = ''
  proofDialog.value = true
  api.get(`order/load-image/${uuid}`, { responseType: 'blob' })
    .then((res) => {
      selectedImage.value = URL.createObjectURL(res)
    })
}

const updateStatus = (id, status) => {
  api.post('order/update-status', { id: id, status: status })
    .then(() => {
      $q.notify({ type: 'positive', message: 'Status updated to ' + status })
      getData()
    })
}

const getStatusColor = (status) => {
  const s = status?.toUpperCase()
  if (s === 'SUCCESS') return 'positive'
  if (s === 'FAILED') return 'negative'
  return 'warning'
}
</script>