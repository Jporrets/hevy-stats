import { createRouter, createWebHashHistory } from 'vue-router'

import Home from '../views/Home.vue'
import ImportSets from '../views/ImportSets.vue'
import ImportMeasurements from '../views/ImportMeasurements.vue'
import Exercises from '../views/Exercises.vue'
import History from '../views/History.vue'
import Settings from '../views/Settings.vue'
import MuscleAnalysis from '../views/MuscleAnalysis.vue'
import Routines from '../views/Routines.vue'
import Measurements from '../views/Measurements.vue'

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
      path: '/measurements',
      name: 'measurements',
      component: Measurements,
    },
    {
      path: '/import-sets',
      name: 'importsets',
      component: ImportSets,
    },
    {
      path: '/import-measurements',
      name: 'importmeasurements',
      component: ImportMeasurements,
    },
    {
      path: '/settings',
      name: 'settings',
      component: Settings,
    },
    {
      path: '/muscle-analysis',
      name: 'muscleanalysis',
      component: MuscleAnalysis,
    },
    {
      path: '/routines',
      name: 'routines',
      component: Routines
    }
  ],
})
