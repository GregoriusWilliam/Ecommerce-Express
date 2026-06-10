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
            path: 'forgot-password',
            name: 'Forgot Password Page',
            component: () => import('pages/ForgotPasswordPage.vue'),
          },
        ],
      },

      {
        path: '',
        name: 'Auth Layout',
        component: () => import('layouts/AuthLayout.vue'),
        children: [
          {
            path: 'dashboard',
            name: 'Dashboard Page',
            component: () => import('pages/admin/DashboardPage.vue'),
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
            path: 'Manage-Order',
            name: 'Manage Order Page',
            component: () => import('pages/admin/ManageOrderPage.vue'),
          },

          // Product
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

          // Product Image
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

          // Category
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
            path: 'insert-category',
            name: 'Category Insert Page',
            component: () => import('pages/product/category/InsertCategoryPage.vue'),
          },
          {
            path: 'category/update/:id',
            name: 'Category Update Page',
            component: () => import('pages/product/category/CategoryUpdatePage.vue'),
          },

          // Profile
          {
            path: 'Profile-Update',
            name: 'Profile Update Page',
            component: () => import('pages/profile/UpdatePage.vue'),
          },
          {
            path: 'change-password',
            name: 'Change Password Page',
            component: () => import('pages/profile/ChangePasswordPage.vue'),
          },
        ],
      },
    ],
  },

  {
    path: '/:catchAll(.*)*',
    component: () => import('pages/ErrorNotFound.vue'),
  },
]

export default routes
