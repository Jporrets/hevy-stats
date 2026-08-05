<template>
  <Toast />
  <MainLayout>
    <router-view />
  </MainLayout>
</template>

<script setup>
import Toast from 'primevue/toast';
import MainLayout from './components/MainLayout.vue';
</script>
