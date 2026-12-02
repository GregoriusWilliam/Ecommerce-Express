const SUPABASE_URL = process.env.SUPABASE_URL
const SERVICE_KEY = process.env.SUPABASE_SERVICE_KEY
const BUCKET = process.env.SUPABASE_BUCKET || 'product-images'

const isConfigured = () => Boolean(SUPABASE_URL && SERVICE_KEY)

const assertConfigured = () => {
  if (!isConfigured()) {
    throw new Error('Supabase Storage belum dikonfigurasi (set SUPABASE_URL & SUPABASE_SERVICE_KEY)')
  }
}

const contentTypeFor = (ext) => {
  const map = { jpg: 'image/jpeg', jpeg: 'image/jpeg', png: 'image/png', gif: 'image/gif', webp: 'image/webp' }
  return map[String(ext).toLowerCase()] || 'application/octet-stream'
}

const upload = async (fileName, buffer, ext) => {
  assertConfigured()
  const url = `${SUPABASE_URL}/storage/v1/object/${BUCKET}/${encodeURIComponent(fileName)}`
  const res = await fetch(url, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${SERVICE_KEY}`,
      'Content-Type': contentTypeFor(ext),
      'x-upsert': 'true',
    },
    body: buffer,
  })
  if (!res.ok) {
    const text = await res.text().catch(() => '')
    throw new Error(`Supabase upload gagal (${res.status}): ${text}`)
  }
  return fileName
}

const remove = async (fileName) => {
  if (!isConfigured() || !fileName) return
  const url = `${SUPABASE_URL}/storage/v1/object/${BUCKET}/${encodeURIComponent(fileName)}`
  await fetch(url, {
    method: 'DELETE',
    headers: { Authorization: `Bearer ${SERVICE_KEY}` },
  }).catch(() => {})
}

const publicUrl = (fileName) =>
  `${SUPABASE_URL}/storage/v1/object/public/${BUCKET}/${encodeURIComponent(fileName)}`

module.exports = { upload, remove, publicUrl, isConfigured }
