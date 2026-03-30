<template>
  <q-page>
    <div class="row">
      <div class="col-12">
        <h3>Insert Product Image</h3>
      </div>
    </div>
    <div class="col-12">
      <q-form @submit.prevent="submitData" class="row">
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
          <q-radio v-model="show" :val="true" label="Show"></q-radio>
          <q-radio v-model="show" :val="false" label="Hide"></q-radio>
        </div>
        <div class="col-12">
          <q-btn type="submit" color="primary" label="Submit"></q-btn>
          <q-btn color="negative" @click="cancel()" label="Cancel"></q-btn>
        </div>
      </q-form>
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
const previewImage = ref([])

const image = ref(null)
const show = ref(true)
const errorMessages = ref({
  image: ''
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
const submitData = () => {
  api
    .post('product/image/insert/' + route.params.id, {
      image: image.value,
      show: show.value
    })
    .then(() => {
      $q.notify({
        type: 'positive',
        message: 'Product Image inserted successfully!'
      })
      router.push({ name: 'Product Image Page' })
    })
    .catch((error) => {
      console.log(error)
      errorMessages.value.image = error.messages.image || ''
    })
}

const cancel = () => {
  $q.dialog({
    title: 'Cancel Insertion',
    message: 'Are you sure you want to cancel the insertion?',
    cancel: true,
    persistent: true
  }).onOk(() => {
    router.push({ 
      name: 'Product Image Page', 
      params: { id: route.params.id } 
    })
  })
}
</script>