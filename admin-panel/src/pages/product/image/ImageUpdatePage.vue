<template>
  <q-page>
    <div class="row">
      <div class="col-12">
        <h3>Update Product Image</h3>
      </div>
      <div class="col-12">
        <q-form @submit.prevent="submitData" class="row">
          <div class="col-12">
            <q-file
              outlined
              label="Image"
              v-model="image"
              :error="errorMessages.image.length > 0"
              :error-message="errorMessages.image"
              @update:model-value="setPreviewImage"
            >
            </q-file>
          </div>

          <div class="col-12">
            <q-img 
              :src="previewImage" 
              style="max-width: 100px; max-height: 100px"
            ></q-img>
          </div>

          <div class="col-12">
            <q-radio v-model="show" :val="true" label="Show"></q-radio>
            <q-radio v-model="show" :val="false" label="Hide"></q-radio>
          </div>

          <div class="col-12">
            <q-btn type="submit" color="primary" label="Submit"></q-btn>
            <q-btn color="negative" @click="cancel()" label="Cancel"></q-btn>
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
import { useRouter, useRoute } from 'vue-router'

const $q = useQuasar()
const router = useRouter()
const route = useRoute()

const image = ref(null)
const previewImage = ref([])
const show = ref(true)
const errorMessages = ref({
  image: ''
})


const setPreviewImage = (files) => {
  const reader = new FileReader()
  reader.onload = (e) => {
    previewImage.value = e.target.result
  }
  reader.readAsDataURL(files)
}

const getData = () => {
  
  api
    .get('product/image/detail-update/' + route.params.id)
    .then((response) => {
      show.value = response.data.show
      
      api
        .get(`product/image/load-image/${route.params.id}`, {
          responseType: 'blob', 
        })
        .then((imageResponse) => {
       
          const imageUrl = URL.createObjectURL(imageResponse)
          previewImage.value = imageUrl
        })
        .catch((error) => {
          console.error('Error loading preview image:', error)
        })
    })
    .catch((error) => {
      console.log('Error fetching detail:', error)
    })
}

getData()

const submitData = () => {
  api
    .post('product/image/update/' + route.params.id, {
      image: image.value,
      show: show.value,
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Product Image update successfully!'
      })
      router.push({
        name: 'Product Image Page',
        params: {
          id: route.params.productId
        }
      })
    })
    .catch((error) => {
      console.log(error)
      errorMessages.value.image = error.messages.image || ''
    })
}

const cancel = () => {
  $q.dialog({
    name: 'Cancel Update',
    message: 'Are you sure you want to cancel the update?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    router.push({
      name: 'Product Image Page',
      params: {
        id: route.params.productId
      }
    })
  })
}
</script>