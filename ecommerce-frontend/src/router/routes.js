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
            path: '',
            name: 'Login Page',
            component: () => import('pages/LoginPage.vue'),
          },
           {
            path: '',
            name: 'Register Page',
            component: () => import('pages/RegisterPage.vue'),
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
        component: () => import('pages/customer/ProductViewPage.vue') 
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
    ],
  },
      {
        path: '',
        name: 'Auth Layout',
        component: () => import('layouts/AuthLayout.vue'),
        children: [
          {
            path: 'product-category',
            name: 'Product Category Page',
            component: () => import('pages/product/category/CategoryPage.vue'),
          },
           {
            path: 'product-category/Sortable',
            name: 'Product Category Sortable Page',
            component: () => import('pages/product/category/SortablePage.vue'),
          },
           {
            path: 'product-page',
            name: 'Product Page',
            component: () => import('pages/product/ProductPage.vue'),
          },
          {
            path: 'product-insert-page',
            name: 'Product Insert Page',
            component: () => import('pages/product/ProductInsertPage.vue'),
          },
            {
            path: 'product/update/:id',
            name: 'Product Update Page',
            component: () => import('pages/product/ProductUpdatePage.vue'),
          },

          //product image

          {
            path: 'product/image/:id',
            name: 'Product Image Page',
            component: () => import('pages/product/image/ImagePage.vue'),
          },
            {
            path: 'product/insert/:id',
            name: 'Product Image Insert Page',
            component: () => import('pages/product/image/ImageInsertPage.vue'),
          },
          {
            path: 'product/image/sortable/:id',
            name: 'Product Image Sortable Page',
            component: () => import('pages/product/image/SortableImagePage.vue'),
          },
          
            {
            path: 'product/Update/:id/:productId',
            name: 'Product Image Update Page',
            component: () => import('pages/product/image/ImageUpdatePage.vue'),
          },
          {
            path: 'insert-category',
            name: 'Category Insert Page',
            component: () => import('pages/product/category/InsertCategoryPage.vue'),
          },
          {
            path: 'category/update/:id',
            name: 'Category Update Page',
            component: () => import('pages/product/category/CategoryUpdatePage.vue'),
          },

          {
            path: 'admin',
            name: 'Admin Page',
            component: () => import('pages/admin/HomePage.vue'),
          },
          {
            path: 'admin/insert',
            name: 'Insert Admin Page',
            component: () => import('pages/admin/InsertAdminPage.vue'),
          },
          {
            path: 'admin/update/:id',
            name: 'User Update Page',
            component: () => import('pages/admin/UpdatePage.vue'),
          },
           {
            path: 'change-password',
            name: 'Change Password Page',
            component: () => import('pages/profile/ChangePasswordPage.vue'),
          },
            {
            path: 'Profile-Update',
            name: 'Profile Update Page',
            component: () => import('pages/profile/UpdatePage.vue'),
          },

          {
            path: 'Manage-Order',
            name: 'Manage Order Page',
            component: () => import('pages/admin/ManageOrderPage.vue'),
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