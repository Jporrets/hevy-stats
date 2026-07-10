import { createRouter, createWebHashHistory } from 'vue-router'

import Home from '../views/Home.vue'
import ImportData from '../views/ImportData.vue'

export const router = createRouter({
  history: createWebHashHistory(),
  routes: [
    {
      path: '/',
      redirect: '/home',
    },
    {
      path: '/home',
      name: 'home',
      component: Home,
    },
    {
      path: '/importdata',
      name: 'importdata',
      component: ImportData,
    },
  ],
})
