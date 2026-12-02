const routes = [
  {
    path: '/',
    name: 'Base Layout',
    component: () => import('layouts/BaseLayout.vue'),
    children: [
      {
        path: '',
        name: 'Non Auth Layout',
        component: () => import('layouts/NonAuthLayout.vue'),
        children: [
          {
            path: 'login',
            name: 'Login Page',
            component: () => import('pages/LoginPage.vue'),
          },
          {
            path: 'register',
            name: 'Register Page',
            component: () => import('pages/RegisterPage.vue'),
          },
          {
            path: 'forgot-password',
            name: 'Forgot Password Page',
            component: () => import('pages/ForgotPasswordPage.vue'),
          },
        ],
      },
      {
        path: '/',
        component: () => import('layouts/CustomerLayout.vue'),
        children: [
          {
            path: '',
            name: 'Customer Page',
            component: () => import('pages/customer/HomePage.vue'),
          },
          {
            path: 'product-purchase/:id',
            name: 'purchase Page',
            component: () => import('pages/customer/ProductViewPage.vue'),
          },
          {
            path: 'products-page',
            name: 'Products Page',
            component: () => import('pages/customer/ProductsPage.vue'),
          },
          {
            path: 'cart-page',
            name: 'Cart Page',
            component: () => import('pages/customer/CartPage.vue'),
          },
          {
            path: 'checkout-page',
            name: 'Checkout Page',
            component: () => import('pages/customer/CheckoutPage.vue'),
          },
          {
            path: 'history-page',
            name: 'History Page',
            component: () => import('pages/customer/HistoryPage.vue'),
          },
          {
            path: 'customer-profile',
            name: 'Customer Profile Update Page',
            component: () => import('pages/profile/UpdatePage.vue'),
          },
          {
            path: 'customer-change-password',
            name: 'Customer Change Password Page',
            component: () => import('pages/profile/ChangePasswordPage.vue'),
          },
          {
            path: 'chat',
            name: 'Chat Page',
            component: () => import('pages/customer/ChatPage.vue'),
            meta: { requiresAuth: true, role: 'M' },
          },
        ],
      },
    ],
  },

  // Always leave this as last one,
  // but you can also remove it
  {
    path: '/:catchAll(.*)*',
    component: () => import('pages/ErrorNotFound.vue'),
  },
];

export default routes;