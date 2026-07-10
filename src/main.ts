import { createApp } from "vue";
import App from "./App.vue";
import { router } from './router/index.ts'

import PrimeVue from 'primevue/config';
import Aura from '@primeuix/themes/aura'
import ToastService from "primevue/toastservice";

import "./styles/variables.css"
import "primeicons/primeicons.css"

const app = createApp(App)

app.use(router)

app.use(PrimeVue, {
  theme: {
    preset: Aura
  }
})
app.use(ToastService);

app.mount('#app')
