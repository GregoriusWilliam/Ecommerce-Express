<template>
  <q-page>
    <div class="row q-px-md">
      <div class="col-12">
        <h4>Insert Product</h4>
      </div>
      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">
          
          <div class="col-12">
            <q-input
              outlined
              v-model="title"
              label="Title"
              :error="errorMessages.title.length > 0"
              :error-message="errorMessages.title"
            />
          </div>

          <div class="col-12">
            <q-input
              outlined
              type="textarea"
              v-model="description"
              label="Description"
              :error="errorMessages.description.length > 0"
              :error-message="errorMessages.description"
            />
          </div>

          <div class="col-12">
            <q-select
              outlined
              label="Category"
              :options="categoryOptions"
              v-model="category"
              emit-value
              map-options
              :error="errorMessages.category.length > 0"
              :error-message="errorMessages.category"
            />
          </div>
          
       
          <div class="col-12">
            <q-field
              outlined
              v-model="quantity"
              label="Quantity"
              stack-label
              :error="errorMessages.quantity.length > 0"
              :error-message="errorMessages.quantity"
            >
          <template v-slot:control="{ id, floatingLabel, modelValue, emitValue }">
            <Money3Component
              :id="id" class="q-field__input " :model-value="modelValue" @update:model-value="emitValue" 
              v-bind="money3NumberOptions" v-show="floatingLabel"
            />
           </template>
          </q-field>
          </div>

          <div class="col-12">
            <q-field
              outlined
              v-model="price"
              label="Price"
              stack-label
              :error="errorMessages.price.length > 0"
              :error-message="errorMessages.price"
            >
          <template v-slot:control="{ id, floatingLabel, modelValue, emitValue }">
            <Money3Component
              :id="id" class="q-field__input " :model-value="modelValue" @update:model-value="emitValue" 
              v-bind="money3Options" v-show="floatingLabel"
            />
           </template>
          </q-field>
          </div>
            <div class="col-12">
          <q-file
            multiple
            accept="image/*"
            outlined
            label="Image"
            v-model="image"
            :error="errorMessages.image.length > 0"
            :error-message="errorMessages.image"
            @update:model-value="setPreviewImage"
          >
          </q-file>
        </div>
          <div class='col-12' v-if="previewImage !== ''">
          <div class="class row">
            <div class="col-12" v-for="(previewImageRow, index) in previewImage" :key="index">
              <q-img :src="previewImageRow" style="width: 200px; height: 100px;"></q-img>
            </div>
          </div>
        </div>
          <div class="col-12">
            <q-radio v-model="show" :val="true" label="Show" />
            <q-radio v-model="show" :val="false" label="Hide" />
          </div>

          <div class="col-12 q-mt-md">
            <q-btn type="submit" color="primary" label="Submit" />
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

const money3NumberOptions = {
    decimal: ',',
    thousands: '.',
    prefix: '',
    suffix: '',
    precision: 0,
    masked: false,
}
const title = ref('')
const description = ref('')
const category = ref('')
const quantity = ref(0)
const price = ref(0)
const image = ref(null)
const previewImage = ref([])
const show = ref(true)
const errorMessages = ref({
  title: '',
  description: '',
  category: '',
  quantity: '',
  image: '',
  price: ''
})

const setPreviewImage = (files) => {
 
  if (files.length > 0) {
    files.forEach((file) => {
       const reader = new FileReader()
    reader.onload = (e) => {
      previewImage.value.push(e.target.result)
    }
    reader.readAsDataURL(file)
  })
  } else {
    previewImage.value = ''
  }
}

const categoryOptions = ref([])

const getCategoryOptions = () => {
  api
    .get('product-category/select')
    .then((response) => {
     
      categoryOptions.value = response.data
    })
    .catch((error) => {
      console.log(error)
    })
}
getCategoryOptions()

const submitData = () => {
  api
    .post('product/insert', {
      title: title.value,
      description: description.value,
      category: category.value,
      quantity: quantity.value,
      price: price.value,
      image: image.value,
      show: show.value
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Product inserted successfully!',
      })
      router.push({ name: 'Product Page' })
    })
    .catch((error) => {
      errorMessages.value.title = error.messages.title || ''
      errorMessages.value.description = error.messages.description || ''
      errorMessages.value.category = error.messages.category || ''
      errorMessages.value.quantity = error.messages.quantity || ''
      errorMessages.value.price = error.messages.price || ''
    })
}

const cancel = () => {
  $q.dialog({
    title: 'Confirm',
    message: 'Are you sure you want to cancel?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    router.push({ name: 'Product Page' })
  })
}
</script>