<template>
  <q-page>
    <div class="row q-px-md">
      <div class="col-12">
        <h4>Insert Category Page</h4>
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
            <q-radio v-model="show" :val="true" label="Show" />
            <q-radio v-model="show" :val="false" label="Hide" />
          </div>

          <div class="col-12">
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

const $q = useQuasar()
const router = useRouter()

const title = ref('')
const show = ref(true) 

const errorMessages = ref({
  title: ''
})

const submitData = () => {
  api.post('product-category/insert', {
    title: title.value,
    show: show.value
  })
  .then(() => {
    $q.notify({
      type: 'positive',
      message: 'Product Category inserted successfully!',
    })
    router.push({ name: 'Product Category Page' })
  })
  .catch((error) => {
    console.log(error)
    if (error.response && error.response.data && error.response.data.messages) {
       errorMessages.value.title = error.response.data.messages.title || ''
    }
  })
}

const cancel = () => {
  $q.dialog({
    title: 'Cancel Insertion',
    message: 'Are you sure you want to cancel the insertion?',
    cancel: true,
    persistent: true,
  }).onOk(() => {
    router.push({ name: 'Product Category Page' })
  })
}
</script>