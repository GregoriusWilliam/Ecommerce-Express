<template>
  <q-page>
    <div class="row q-px-md">
      <div class="col-12">
        <h4>Checkout</h4>
      </div>
      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">
          
          <div class="col-12">
            <q-input
              outlined
              v-model="province"
              label="Province"
              :error="errorMessages.province.length > 0"
              :error-message="errorMessages.province"
            />
          </div>

          <div class="col-12">
            <q-input
              outlined
              v-model="city"
              label="City"
              :error="errorMessages.city.length > 0"
              :error-message="errorMessages.city"
            />
          </div>

          <div class="col-12">
            <q-input
              outlined
              v-model="district"
              label="District"
              :error="errorMessages.district.length > 0"
              :error-message="errorMessages.district"
            />
          </div>

          <div class="col-12">
            <q-input
              outlined
              type="textarea"
              v-model="addressDetail"
              label="Address Detail"
              :error="errorMessages.addressDetail.length > 0"
              :error-message="errorMessages.addressDetail"
            />
          </div>

          <div class="col-12">
            <q-file
              accept="image/*"
              outlined
              label="Payment Proof Image"
              v-model="paymentProof"
              :error="errorMessages.paymentProof.length > 0"
              :error-message="errorMessages.paymentProof"
              @update:model-value="setPreviewImage"
            >
            </q-file>
          </div>

          <div class='col-12' v-if="previewImage !== ''">
            <div class="row">
              <div class="col-12">
                <q-img :src="previewImage" style="width: 200px; height: 100px;"></q-img>
              </div>
            </div>
          </div>

          <div class="col-12 q-mt-md">
            <q-card flat bordered class="q-pa-md bg-grey-1">
              <div class="text-h6 q-mb-md">Order Summary</div>
              <div v-for="item in cartData" :key="item.cart_id" class="row q-mb-sm">
                <div class="col-7">{{ item.title }} (x{{ item.quantity }})</div>
                <div class="col-5 text-right">
                  <Money3Component
                    :model-value="item.price * item.quantity"
                    v-bind="money3Options"
                    readonly
                    class="text-right full-width"
                    style="border: none; background: transparent; outline: none;"
                  />
                </div>
              </div>
              <q-separator class="q-my-md" />
              <div class="row text-weight-bold">
                <div class="col-6 text-h6">Total:</div>
                <div class="col-6 text-right">
                  <Money3Component
                    :model-value="totalAmount"
                    v-bind="money3Options"
                    readonly
                    class="text-right full-width text-h6 text-primary"
                    style="border: none; background: transparent; outline: none;"
                  />
                </div>
              </div>
            </q-card>
          </div>

          <div class="col-12 q-mt-md q-mb-xl">
            <q-btn type="submit" color="primary" label="Confirm & Pay" />
            <q-btn color="negative" @click="cancel()" label="Cancel" class="q-ml-sm" />
          </div>

        </q-form>
      </div>
    </div>
  </q-page>
</template>

<script setup>
import { useQuasar } from 'quasar'
import { ref } from 'vue'
import { api } from 'boot/axios'
import { useRouter } from 'vue-router'
import { Money3Component } from "v-money3"

const $q = useQuasar()
const router = useRouter()

const money3Options = {
  decimal: ',',
  thousands: '.',
  prefix: 'Rp ',
  suffix: '',
  precision: 0,
  masked: false,
}

const province = ref('')
const city = ref('')
const district = ref('')
const addressDetail = ref('')
const paymentProof = ref(null)
const previewImage = ref('')

const cartData = ref([])
const totalAmount = ref(0)

const errorMessages = ref({
  province: '',
  city: '',
  district: '',
  addressDetail: '',
  paymentProof: ''
})

const setPreviewImage = (file) => {
  if (file) {
    const reader = new FileReader()
    reader.onload = (e) => {
      previewImage.value = e.target.result
    }
    reader.readAsDataURL(file)
  } else {
    previewImage.value = ''
  }
}

const getCartData = () => {
  api
    .get('cart')
    .then((response) => {
      cartData.value = response.data
      calculateTotal()
    })
    .catch((error) => {
      console.log(error)
    })
}
getCartData()

const calculateTotal = () => {
  let total = 0
  cartData.value.forEach((item) => {
    total += item.price * item.quantity
  })
  totalAmount.value = total
}

const submitData = () => {
  api
    .post('checkout/process', {
      province: province.value,
      city: city.value,
      district: district.value,
      addressDetail: addressDetail.value,
      totalAmount: totalAmount.value,
      paymentProof: paymentProof.value
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Order created successfully!',
      })
      router.push({ name: 'Cart Page' })
    })
    .catch((error) => {
      errorMessages.value.province = error.messages.province || ''
      errorMessages.value.city = error.messages.city || ''
      errorMessages.value.district = error.messages.district || ''
      errorMessages.value.addressDetail = error.messages.addressDetail || ''
      errorMessages.value.paymentProof = error.messages.paymentProof || ''
    })
}

const cancel = () => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to cancel?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    router.push({ name: 'Cart Page' })
  })
}
</script>