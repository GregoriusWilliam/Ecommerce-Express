<template>
  <q-page class="q-pa-md">
    <div class="row q-mb-md">
      <div class="col-12">
        <h4>Transaction History</h4>
      </div>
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
          <template v-slot:body-cell-items="props">
            <q-td :props="props">
              <div v-for="(item, idx) in props.row.items" :key="idx" class="q-py-xs">
                 {{ item }}
              </div>
            </q-td>
          </template>

          <template v-slot:body-cell-orderStatus="props">
            <q-td :props="props">
              <q-badge :color="getStatusColor(props.value)" class="q-pa-xs">
                {{ props.value }}
              </q-badge>
            </q-td>
          </template>

          <template v-slot:body-cell-totalAmount="props">
            <q-td :props="props">
              <Money3Component
                :model-value="props.value"
                v-bind="money3Options"
                readonly
                style="border: none; background: transparent; outline: none; text-align: right;"
              />
            </q-td>
          </template>
        </q-table>
      </div>
    </div>
  </q-page>
</template>

<script setup>
import { ref } from 'vue'
import { api } from 'boot/axios'
import { Money3Component } from "v-money3"
import { useQuasar } from 'quasar'

const $q = useQuasar()
const transactions = ref([])

const money3Options = {
  decimal: ',',
  thousands: '.',
  prefix: 'Rp ',
  suffix: '',
  precision: 0,
  masked: false,
}

const columns = [
  {
    name: 'id',
    label: 'Order ID',
    align: 'left',
    field: row => row.id.substring(0, 8)
  },
  {
    name: 'items',
    label: 'Items Purchased',
    align: 'left',
    field: 'items'
  },
  {
    name: 'totalAmount',
    label: 'Total Payment',
    align: 'right',
    field: 'total_amount'
  },
  {
    name: 'orderStatus',
    label: 'Status',
    align: 'center',
    field: 'order_status'
  }
]

const getTransactions = () => {
  api.get('order/history')
    .then((response) => {
      transactions.value = response.data
    })
    .catch((error) => {
      console.log(error)
      $q.notify({
        type: 'negative',
        message: 'Failed to load transactions',
      })
    })
}
getTransactions()

const getStatusColor = (status) => {
  if (!status) return 'grey'
  const s = status.toLowerCase()
  if (s === 'pending') return 'warning'
  if (s === 'success') return 'positive'
  if (s === 'failed') return 'negative'
  return 'primary'
}
</script>