import { createApp } from "vue";
import App from "./App.vue";
import { router } from './router/index.ts'

import PrimeVue from 'primevue/config';
import ToastService from "primevue/toastservice";
import Tooltip from "primevue/tooltip";

import VChart from 'vue-echarts';

import "./styles/variables.css"
import "primeicons/primeicons.css"
import "./styles/tailwindConfig.css"
import { MyPreset } from "./theme/theme.ts";

// Force dark mode
document.documentElement.classList.add("dark");

const app = createApp(App)

app.use(router)

app.use(PrimeVue, {
  theme: {
    preset: MyPreset,
    options: {
      darkModeSelector: '.dark',
    }
  }
})
app.use(ToastService);
app.directive('tooltip', Tooltip);

app.component('v-chart', VChart)

app.mount('#app')
