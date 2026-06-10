require('dotenv').config()
const { generateDocument } = require('./utils/googleDocs')

const test = async () => {
    try {
        const url = await generateDocument(
            process.env.GOOGLE_INVOICE_TEMPLATE_ID,
            {
                customer_name: 'Budi Test',
                customer_email: 'budi@gmail.com',
                order_id: 'TEST-001',
                total_amount: 'Rp 1.300.000',
                date: '23 April 2026'
            },
            'Invoice Test - Budi'
        )
        console.log('Berhasil! URL dokumen:', url)
    } catch (e) {
        console.error('Error:', e.message)
    }
}

test()