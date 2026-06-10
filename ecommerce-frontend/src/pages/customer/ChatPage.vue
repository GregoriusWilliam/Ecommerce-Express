<template>
  <q-page class="q-pa-md bg-grey-2" style="height:100vh;display:flex;flex-direction:column;">
    <div class="q-mb-md text-h5 text-primary">AI Chatbot</div>
    <q-scroll-area 
      ref="scrollArea" 
      class="chat-area bg-white shadow-1" 
      style="flex:1;max-width:600px;width:100%;margin:auto;border-radius:12px;">
      <div class="q-pa-md">
        <div v-for="(msg, idx) in messages" :key="idx" class="q-mb-md">
          <div :class="msg.role === 'user' ? 'row justify-end' : 'row justify-start'">
            <div :class="msg.role === 'user' ? 'chat-bubble-user' : 'chat-bubble-ai'">
              <div class="text-caption text-grey-7 q-mb-xs" v-if="msg.role === 'ai'">GregShop Assistant</div>
              <div class="q-mb-xs">{{ msg.text }}</div>
              <div class="text-caption text-grey-6 text-right" style="font-size:11px;">{{ formatTime(msg.time) }}</div>
            </div>
          </div>
        </div>
        <div v-if="loading" class="row justify-start q-mb-md">
          <div class="chat-bubble-ai flex items-center">
            <q-spinner-dots color="primary" size="24px" class="q-mr-sm" />
            <span>GregShop Assistant is typing...</span>
          </div>
        </div>
      </div>
    </q-scroll-area>
    <div class="row q-mt-md" style="max-width:600px;margin:auto;">
      <q-input
        v-model="input"
        class="col-grow"
        placeholder="Type your message..."
        dense
        outlined
        @keyup.enter="send"
        :disable="loading"
        ref="inputRef"
      />
      <q-btn
        color="primary"
        icon="send"
        class="q-ml-sm"
        :loading="loading"
        @click="send"
        :disable="!input.trim() || loading"
      />
    </div>
  </q-page>
</template>

<script setup>
import { ref, nextTick, onMounted } from 'vue'
import { useQuasar } from 'quasar'
import { api } from 'src/boot/axios'

const $q = useQuasar()
const input = ref('')
const inputRef = ref(null)
const loading = ref(false)
const scrollArea = ref(null)
const messages = ref([
  {
    role: 'ai',
    text: 'Hello! I am GregShop Assistant. How can I help you today?',
    time: new Date()
  }
])

function formatTime(date) {
  if (!date) return ''
  const d = typeof date === 'string' ? new Date(date) : date
  return d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
}

function scrollToBottom() {
  nextTick(() => {
    scrollArea.value?.setScrollPercentage('vertical', 1)
  })
}

async function send() {
  if (!input.value.trim() || loading.value) return
  const userMsg = { role: 'user', text: input.value, time: new Date() }
  messages.value.push(userMsg)
  loading.value = true
  scrollToBottom()

  try {
    const res = await api.post('/ai/chat', { message: input.value })
    console.log('res:', res)
    console.log('res.reply:', res.reply)
    messages.value.push({
      role: 'ai',
      text: res.reply,
      time: new Date()
    })
    input.value = ''
    nextTick(() => inputRef.value?.focus())
    scrollToBottom()
  } catch (error) {
    $q.notify({
      type: 'negative',
      message: error.message || 'Failed to get AI response'
    })
  } finally {
    loading.value = false
    scrollToBottom()
  }
}
onMounted(() => {
  scrollToBottom()
  nextTick(() => inputRef.value?.focus())
})
</script>

<style scoped>
.chat-area {
  min-height: 300px;
  border: 1px solid #eee;
}
.chat-bubble-user {
  background: #2d8cf0;
  color: #fff;
  border-radius: 16px 16px 4px 16px;
  padding: 12px 16px;
  max-width: 70%;
  margin-left: auto;
  box-shadow: 0 2px 8px 0 #2d8cf022;
}
.chat-bubble-ai {
  background: #f5f5f5;
  color: #222;
  border-radius: 16px 16px 16px 4px;
  padding: 12px 16px;
  max-width: 70%;
  margin-right: auto;
  box-shadow: 0 2px 8px 0 #2222;
}
</style>
