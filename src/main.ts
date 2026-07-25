import { createApp } from "vue";
import App from "./App.vue";
import { router } from './router/index.ts'

import PrimeVue from 'primevue/config';
import Aura from '@primeuix/themes/aura'
import ToastService from "primevue/toastservice";

import VChart from 'vue-echarts';

import "./styles/variables.css"
import "primeicons/primeicons.css"
import "./styles/tailwindConfig.css"

// Force dark mode
document.documentElement.classList.add("dark");

const app = createApp(App)

app.use(router)

app.use(PrimeVue, {
  theme: {
    preset: Aura,
    options: {
      darkModeSelector: '.dark',
      cssLayer: {
        name: 'primevue',
        order: 'theme, base, primevue'
      }
    }
  }
})
app.use(ToastService);

app.component('v-chart', VChart)

app.mount('#app')
