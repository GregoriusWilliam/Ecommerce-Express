require('dotenv').config()
const { google } = require('googleapis')
const fs = require('fs')
const path = require('path')
const readline = require('readline')

const CREDENTIALS_PATH = path.join(__dirname, '../src/config/oauth-credentials.json')
const TOKEN_PATH = path.join(__dirname, '../src/config/token.json')

const credentials = JSON.parse(fs.readFileSync(CREDENTIALS_PATH))
const { client_id, client_secret, redirect_uris } = credentials.installed

const oAuth2Client = new google.auth.OAuth2(client_id, client_secret, redirect_uris[0])

const SCOPES = [
    'https://www.googleapis.com/auth/documents',
    'https://www.googleapis.com/auth/drive'
]

const authUrl = oAuth2Client.generateAuthUrl({
    access_type: 'offline',
    scope: SCOPES
})

console.log('Buka URL ini di browser:\n', authUrl)

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
})

rl.question('\nMasukkan code dari URL: ', async (code) => {
    rl.close()
    const { tokens } = await oAuth2Client.getToken(code)
    fs.writeFileSync(TOKEN_PATH, JSON.stringify(tokens))
    console.log('Token berhasil disimpan di', TOKEN_PATH)
})