<template>
  <q-page-container>
    <q-page>
      <div class="row q-px-lg">
        
        <div class="col-12 q-mt-md">
          <h5 class="text-weight-bold">My Cart</h5>
        </div>
        
        <div class="col-12 text-right q-mb-md">
          <q-btn outline icon="arrow_back" label="Continue Shopping" color="primary" :to="{ name: 'Customer Page' }" />
        </div>
        
        <div class="col-12">
          <q-table 
            class="bg-transparent no-shadow"
            flat
            :rows="data"
            :columns="columns"
            row-key="cart_id"
            :loading="loading"
            hide-pagination
            :rows-per-page-options="[0]"
          >
            <template v-slot:body-cell-price="props">
              <q-td :props="props">
                <Money3Component
                  :model-value="props.row.price"
                  v-bind="money3Options"
                  readonly
                  class="text-right full-width text-body2"
                  style="border: none; background: transparent; outline: none;"
                />
              </q-td>
            </template>

            <template v-slot:body-cell-quantity="props">
              <q-td :props="props">
                <div class="row items-center justify-center no-wrap">
                  <q-btn 
                    flat round dense 
                    icon="remove" color="primary" size="sm" 
                    @click="updateQty(props.row, -1)" 
                  />
                  
                  <q-input 
                    v-model.number="props.row.quantity" 
                    type="number" dense outlined
                    class="q-mx-sm text-center" style="width: 70px"
                    @update:model-value="setQty( props.row.cart_id, props.row.quantity)"
                  />

                  <q-btn 
                    flat round dense 
                    icon="add" color="primary" size="sm" 
                    @click="updateQty(props.row, 1)" 
                  />
                </div>
              </q-td>
            </template>

            <template v-slot:body-cell-subtotal="props">
              <q-td :props="props" class="text-weight-bold">
                <Money3Component
                  :model-value="props.row.price * props.row.quantity"
                  v-bind="money3Options"
                  readonly
                  class="text-right full-width text-body2 text-weight-bold text-primary"
                  style="border: none; background: transparent; outline: none;"
                />
              </q-td>
            </template>

            <template v-slot:body-cell-action="props">
              <q-td :props="props">
                <q-btn 
                  flat round dense
                  color="negative" icon="delete"
                  @click="deleteData(props.row.cart_id)"
                >
                  <q-tooltip>Remove Item</q-tooltip>
                </q-btn>
              </q-td>
            </template>
          </q-table>
        </div>

        <div class="col-12 text-right q-mt-xl" v-if="data.length > 0">
          <div class="text-h6 inline-block q-mr-md">
            Total: 
            <Money3Component
              :model-value="totalCartPrice"
              v-bind="money3Options"
              readonly
              class="text-h5 text-primary text-weight-bolder"
              style="border: none; background: transparent; outline: none; width: 180px; text-align: right;"
            />
          </div>
          <q-btn color="primary" label="Checkout Now" icon="shopping_cart_checkout" size="lg" class="q-ml-md" :to="{ name: 'Checkout Page' }" />
        </div>

      </div>
    </q-page>
  </q-page-container>
</template>

<script setup>
import { ref } from 'vue' 
import { api } from 'boot/axios'
import { useQuasar } from 'quasar'
// import { useRouter } from 'vue-router'
import { Money3Component } from "v-money3"

const $q = useQuasar()


const money3Options = {
  prefix: 'Rp ',
  thousands: '.',
  decimal: ',',
  precision: 0,
  masked: false
}

const columns = ref([
  { name: 'title', label: 'Product Name', field: 'title', align: 'left', sortable: true },
  { name: 'price', label: 'Unit Price', field: 'price', align: 'right', sortable: true },
  { name: 'quantity', label: 'Qty', field: 'quantity', align: 'center', sortable: false },
  { name: 'subtotal', label: 'Subtotal', field: row => row.price * row.quantity, align: 'right', sortable: false },
  { name: 'action', label: 'Remove', field: 'action', align: 'center' }
])

const loading = ref(false)
const data = ref([])


const totalCartPrice = ref(0)


const calculateTotal = () => {
  let total = 0
  data.value.forEach((item) => {
    total += (item.price * item.quantity)
  })
  totalCartPrice.value = total
}


const getData = () => {
  loading.value = true
  api.get('/cart')
    .then(response => {
   
      data.value = response.data
      calculateTotal() 
    })
    .catch((error) => {
      console.error(error)
      $q.notify({ type: 'negative', message: 'Failed to load cart data' })
    })
    .finally(() => {
      loading.value = false
    })
}


getData()

const updateQty = (row, qty) => {
  let newQty = row.quantity + qty
  
  if (newQty < 1) newQty = 1
  if (newQty > row.stock) newQty = row.stock

  row.quantity = newQty

  api.put(`cart/update-qty/${row.cart_id}`, { qty: row.quantity })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to update quantity' })
    }).finally(() => { 
      calculateTotal() 
    })
}

const setQty = (id, qty) => {
  api.put(`cart/update-qty/${id}`, { qty: qty })
    .catch((error) => {
      console.log(error)
      $q.notify({ type: 'negative', message: 'Failed to update quantity' })
    }).finally(() => { 
      calculateTotal() 
    })
}

const deleteData = (id) => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to remove this item?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    api.delete(`cart/delete/${id}`)
      .then(() => {
        $q.notify({ type: 'positive', message: 'Item removed!' })
        getData()
      })
      .catch((error) => {
        console.error(error)
        $q.notify({ type: 'negative', message: 'Failed to remove item' })
      })
  })
}
</script>