const express = require('express')
const router = express.Router()
const { aiChat } = require('../controllers/AI/ChatController');

const multer = require('multer')
const path = require('path')
const { v4: uuidv4 } = require('uuid')
const auth = require('../middlewares/authMiddleware')

const { authLimiter, checkoutLimiter } = require('../middlewares/rateLimitMiddleware')

const storage = multer.memoryStorage()
const upload = multer({ storage: storage })


const { login, register, checkEmail, verifyIdentity, resetForgotPassword, requestResetOTP, verifyResetOTP } = require('../controllers/Auth')
const { getUsers, getUserByUuid, createUser, updateUser, deleteUser } = require('../controllers/User/UserController')

const { 
  getCategories, 
  sortableData: categorySortableData, 
  selectData, 
  detailUpdate: categoryDetailUpdate, 
  insertCategory, 
  updateCategory, 
  deleteCategory, 
  updateSortable: categoryUpdateSortable 
} = require('../controllers/Product/CategoryController')

const { 
  getProducts,
  detailUpdate: productDetailUpdate, 
  insertProduct,
  updateProduct,
  deleteProduct,
  customerIndex: productCustomerIndex, 
  purchaseDetail 
} = require('../controllers/Product/ProductController')

const { 
  getImages, 
  detailUpdate: imageDetailUpdate, 
  insertImage, 
  updateImage, 
  deleteImage, 
  sortableData: imageSortableData, 
  updateSortable: imageUpdateSortable, 
  loadImage, 
  customerIndex: imageCustomerIndex 
} = require('../controllers/Image/ImageController')

const { 
  detailUpdate: profileDetailUpdate, 
  update: profileUpdate, 
  changePassword 
} = require('../controllers/Profile/ProfileController')

const { 
  getCart, 
  insertCart, 
  updateQty: updateCartQty, 
  deleteCart 
} = require('../controllers/Transaction/CartController')

const { processCheckout, paymentNotification } = require('../controllers/Transaction/CheckoutController')

const {
  index: getOrderHistory,
  adminIndex: getAdminOrders,
  updateStatus: updateOrderStatus,
  loadImage: loadOrderPaymentImage,
  deleteOrder: deleteOrderTransaction,
  getProductRankings,
  getMonthlyRevenueTrends,
  getMonthlyAccumulation,
  checkPaymentStatus
} = require('../controllers/Transaction/OrderController')



// --- Auth ---
router.post('/register', authLimiter, upload.none(), register)
router.post('/login', authLimiter, upload.none(), login)
router.post('/forgot-password/check-email', authLimiter, upload.none(), checkEmail)
router.post('/forgot-password/verify', authLimiter, upload.none(), verifyIdentity)
router.post('/forgot-password/reset', authLimiter, upload.none(), resetForgotPassword)
router.post('/auth/request-reset-otp',authLimiter, upload.none(), requestResetOTP)
router.post('/auth/verify-reset-otp', authLimiter, upload.none(), verifyResetOTP)

// --- User Group ---
router.get('/user', auth, getUsers)
router.post('/user/insert', auth,upload.none(), createUser)
router.get('/user/detail-update/:uuid', auth, getUserByUuid)
router.put('/user/update/:uuid', auth, updateUser)
router.delete('/user/delete/:uuid', auth, deleteUser)

// --- Product Category Group ---
router.get('/product-category', auth, getCategories)
router.get('/product-category/sortable-data', auth, categorySortableData)
router.get('/product-category/select', auth, selectData)
router.get('/product-category/detail-update/:uuid', auth, categoryDetailUpdate)
router.post('/product-category/insert', auth,upload.none(), insertCategory)
router.put('/product-category/update/:uuid', auth, updateCategory)
router.delete('/product-category/delete/:uuid', auth, deleteCategory)
router.put('/product-category/update-sortable', auth, categoryUpdateSortable)

// --- Product Group ---
router.get('/product', auth, getProducts)
router.get('/product/customer', auth, productCustomerIndex)
router.get('/product/detail-update/:uuid', auth, productDetailUpdate)
router.get('/product/purchase-detail/:uuid', auth, purchaseDetail)
router.post('/product/insert', auth, upload.any(), insertProduct)
router.put('/product/update/:uuid', auth, upload.any(), updateProduct)
router.delete('/product/delete/:uuid', auth, deleteProduct)

// --- Product Image Group---
router.get('/product/image/load-image/:uuid', loadImage) 

router.get('/product/image/customer/:uuid', auth, imageCustomerIndex)
router.get('/product/image/sortable-data/:uuid', auth, imageSortableData)
router.get('/product/image/detail-update/:uuid', auth, imageDetailUpdate)
router.post('/product/image/insert/:uuid', auth, upload.array('image[]'), insertImage)
router.post('/product/image/update/:uuid', auth, upload.single('image'), updateImage)
router.delete('/product/image/delete/:uuid', auth, deleteImage)
router.put('/product/image/update-sortable', auth, imageUpdateSortable)
router.get('/product/image/:uuid', auth, getImages)

// --- Cart Group ---
router.get('/cart', auth, getCart)
router.post('/cart/insert', auth, upload.none(), insertCart)
router.put('/cart/update-qty/:uuid', auth, updateCartQty)
router.delete('/cart/delete/:uuid', auth, deleteCart)

// --- Profile Group ---
router.get('/profile/detail-update', auth, profileDetailUpdate)
router.put('/profile/update', auth, profileUpdate)
router.put('/profile/change-password', auth, changePassword)

// --- Checkout Group ---
router.post('/checkout/process', checkoutLimiter, auth, upload.any(), processCheckout)

// --- Payment Webhook (PUBLIC — tanpa auth) ---
router.post('/payment/notification', paymentNotification)
// --- Order Group ---
router.get('/order/history', auth, getOrderHistory)
router.get('/order/load-image/:uuid', auth, loadOrderPaymentImage)
router.post('/order/update-status', auth, upload.none(), updateOrderStatus)
router.get('/order/admin', auth, getAdminOrders)
router.delete('/order/delete/:uuid', auth, deleteOrderTransaction)

// --- Order Analytics (Window Functions) ---
router.get('/order/analytics/product-rankings', auth, getProductRankings)
router.get('/order/analytics/monthly-revenue', auth, getMonthlyRevenueTrends)
router.get('/order/analytics/monthly-accumulation', auth, getMonthlyAccumulation)

// --- Check Payment Status (polling Midtrans) ---
router.get('/order/check-payment/:order_uuid', auth, checkPaymentStatus)
// --- AI Chatbot ---
router.post('/ai/chat', auth, upload.none(), aiChat);
module.exports = router