const { GoogleGenerativeAI } = require('@google/generative-ai');
const { Op } = require('sequelize');
const Order = require('../models/Transaction/OrderModel');
const Product = require('../models/Product/ProductModel');
const PaymentVerification = require('../models/Transaction/PaymentVerificationModel');
const User = require('../models/User/UserModel');

const MODEL_NAME = 'gemini-2.5-flash';
const API_KEY = process.env.GEMINI_API_KEY;

const genAI = new GoogleGenerativeAI(API_KEY);

const functionDeclarations = [
    {
        name: 'getOrders',
        description: 'Get user orders filtered by status. Use this when user asks about their orders or transactions.',
        parameters: {
            type: 'object',
            properties: {
                status: {
                    type: 'string',
                    description: 'Order status: paid, pending, cancelled, refunded.'
                },
                limit: {
                    type: 'integer',
                    description: 'Maximum number of records to return, default 10'
                }
            }
        }
    },
    {
        name: 'getAllOrders',
        description: 'Get all orders of the user without status filter. Use this when user asks for all order history.',
        parameters: {
            type: 'object',
            properties: {
                limit: {
                    type: 'integer',
                    description: 'Maximum number of records, default 10'
                }
            }
        }
    },
    {
        name: 'getProducts',
        description: 'Search products by keyword. Use the product name mentioned by the user as keyword. Use this when user asks about stock or availability of a specific product.',
        parameters: {
            type: 'object',
            properties: {
                keyword: {
                    type: 'string',
                    description: 'Search keyword — use product name or brand mentioned by user'
                },
                limit: {
                    type: 'integer',
                    description: 'Maximum number of records, default 10'
                }
            }
        }
    },
    {
        name: 'getAllProducts',
        description: 'Get all available products. Use this when user asks what products are available.',
        parameters: {
            type: 'object',
            properties: {
                limit: {
                    type: 'integer',
                    description: 'Maximum number of records, default 20'
                }
            }
        }
    },
    {
        name: 'getOrderDetail',
        description: 'Get full detail of a single order by order_uuid.',
        parameters: {
            type: 'object',
            properties: {
                order_uuid: {
                    type: 'string',
                    description: 'UUID of the order to retrieve'
                }
            },
            required: ['order_uuid']
        }
    }
];

async function executeFunction(name, args, userUuid) {
    try {
        const user = await User.findOne({ where: { user_uuid: userUuid } });

        if (name === 'getOrders') {
            if (!user) return { error: 'User not found' };
            const where = { user_id: user.user_id };
            if (args.status) where.order_status = args.status;
            const orders = await Order.findAll({
                where,
                order: [['created_at', 'DESC']],
                limit: args.limit || 10,
                attributes: ['order_uuid', 'order_status', 'total_amount', 'created_at']
            });
            if (orders.length === 0) return { message: 'No orders found', data: [] };
            return { data: orders.map(o => o.toJSON()) };
        }

        if (name === 'getAllOrders') {
            if (!user) return { error: 'User not found' };
            const orders = await Order.findAll({
                where: { user_id: user.user_id },
                order: [['created_at', 'DESC']],
                limit: args.limit || 10,
                attributes: ['order_uuid', 'order_status', 'total_amount', 'created_at']
            });
            if (orders.length === 0) return { message: 'No orders yet', data: [] };
            return { data: orders.map(o => o.toJSON()) };
        }

        if (name === 'getProducts') {
            const where = {};
            if (args.keyword) {
                where.product_title = { [Op.iLike]: `%${args.keyword}%` };
            }
            const products = await Product.findAll({
                where,
                order: [['created_at', 'DESC']],
                limit: args.limit || 10,
                attributes: ['product_uuid', 'product_title', 'product_price', 'product_quantity']
            });
            if (products.length === 0) return { message: `No products found with keyword "${args.keyword}"`, data: [] };
            return { data: products.map(p => p.toJSON()) };
        }

        if (name === 'getAllProducts') {
            const products = await Product.findAll({
                order: [['created_at', 'DESC']],
                limit: args.limit || 20,
                attributes: ['product_uuid', 'product_title', 'product_price', 'product_quantity']
            });
            if (products.length === 0) return { message: 'No products available', data: [] };
            return { data: products.map(p => p.toJSON()) };
        }

        if (name === 'getOrderDetail') {
            const order = await Order.findOne({
                where: { order_uuid: args.order_uuid },
                attributes: ['order_uuid', 'order_status', 'total_amount', 'created_at'],
                include: [
                    { model: PaymentVerification, as: 'Payment', attributes: ['payment_status'] }
                ]
            });
            if (!order) return { message: 'Order not found', data: null };
            return { data: order.toJSON() };
        }

        return { error: 'Unknown function' };
    } catch (e) {
        console.error(`executeFunction error [${name}]:`, e.message);
        return { error: e.message };
    }
}

const conversationHistory = {};

async function chat(userMessage, userUuid) {
    const systemPrompt = `
Your name is GregShop Assistant. You are an online shop assistant that helps users with:
- Available products (stock, price, availability)
- Order history and payment status
- Transaction information

Important rules:
1. Always use the available functions/tools to fetch data from the database — NEVER make up data
2. When user asks about a specific product's stock, use getProducts with the product name as keyword
3. When user asks about all products, use getAllProducts
4. When user asks about orders or transactions, use getOrders or getAllOrders
5. Answer in English unless the user uses another language
6. If data is not found, inform the user politely
7. Format prices in Indonesian Rupiah (Rp)
8. Remember the context of previous messages in the conversation
`.trim();

    if (!conversationHistory[userUuid]) {
        conversationHistory[userUuid] = [];
    }

    conversationHistory[userUuid].push({
        role: 'user',
        parts: [{ text: userMessage }]
    });

    const model = genAI.getGenerativeModel({
        model: MODEL_NAME,
        systemInstruction: systemPrompt,
        tools: [{ functionDeclarations }]
    });

    const recentHistory = conversationHistory[userUuid].slice(-20);

    let loopCount = 0;
    const MAX_LOOP = 5;

    while (loopCount < MAX_LOOP) {
        loopCount++;

        const result = await model.generateContent({ contents: recentHistory });
        const resp = result.response;

        if (!resp.candidates || !resp.candidates[0]?.content?.parts) {
            break;
        }

        const parts = resp.candidates[0].content.parts;
        const functionCallPart = parts.find(p => p.functionCall);

        if (functionCallPart) {
            const { name, args } = functionCallPart.functionCall;
            console.log(`AI calling function: ${name}`, args);

            const fnResult = await executeFunction(name, args, userUuid);
            console.log(`Function result [${name}]:`, JSON.stringify(fnResult).substring(0, 200));

            recentHistory.push({
                role: 'model',
                parts: [{ functionCall: { name, args } }]
            });
            recentHistory.push({
                role: 'user',
                parts: [{ functionResponse: { name, response: fnResult } }]
            });

            conversationHistory[userUuid] = recentHistory;
            continue;
        }

        const textPart = parts.find(p => p.text);
        if (textPart) {
            const answer = textPart.text;
            conversationHistory[userUuid].push({
                role: 'model',
                parts: [{ text: answer }]
            });
            return answer;
        }

        break;
    }

    return 'Sorry, I was unable to process your request at this time. Please try again.';
}

function resetConversation(userUuid) {
    delete conversationHistory[userUuid];
}

module.exports = { chat, resetConversation };