const { google } = require('googleapis')
const path = require('path')
const fs = require('fs')

const CREDENTIALS_PATH = path.join(__dirname, '../config/oauth-credentials.json')
const TOKEN_PATH = path.join(__dirname, '../config/token.json')

const getAuth = () => {
    const credentials = JSON.parse(fs.readFileSync(CREDENTIALS_PATH))
    const { client_id, client_secret, redirect_uris } = credentials.installed

    const oAuth2Client = new google.auth.OAuth2(client_id, client_secret, redirect_uris[0])
    const token = JSON.parse(fs.readFileSync(TOKEN_PATH))
    oAuth2Client.setCredentials(token)

    return oAuth2Client
}

const generateDocument = async (templateId, variables, fileName) => {
    const auth = getAuth()
    const drive = google.drive({ version: 'v3', auth })
    const docs = google.docs({ version: 'v1', auth })

    // 1. Copy template
    const copyResponse = await drive.files.copy({
        fileId: templateId,
        requestBody: {
            name: fileName,
            parents: [process.env.GOOGLE_DRIVE_FOLDER_ID]
        },
        fields: 'id'
    })
    const newDocId = copyResponse.data.id

    // 2. Build requests replace placeholder
    const requests = Object.entries(variables).map(([key, value]) => ({
        replaceAllText: {
            containsText: {
                text: `{{${key}}}`,
                matchCase: true
            },
            replaceText: String(value)
        }
    }))

    // 3. Replace semua dalam 1 API call
    await docs.documents.batchUpdate({
        documentId: newDocId,
        requestBody: { requests }
    })

    // 4. Set permission — siapapun dengan link bisa lihat
    await drive.permissions.create({
        fileId: newDocId,
        requestBody: {
            role: 'reader',
            type: 'anyone'
        }
    })

    return `https://docs.google.com/document/d/${newDocId}/edit`
}

module.exports = { generateDocument }