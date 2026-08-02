import { createRouter, createWebHashHistory } from 'vue-router'

import Home from '../views/Home.vue'
import ImportData from '../views/ImportData.vue'
import temp from '../views/temp.vue'
import Exercises from '../views/Exercises.vue'
import History from '../views/History.vue'
import Settings from '../views/Settings.vue'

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
      path: '/exercises',
      name: 'exercises',
      component: Exercises,
    },
    {
      path: '/history',
      name: 'history',
      component: History,
    },
    {
      path: '/importdata',
      name: 'importdata',
      component: ImportData,
    },
    {
      path: '/settings',
      name: 'settings',
      component: Settings,
    },
    {
      path: '/temp',
      name: 'temp',
      component: temp
    }
  ],
})
