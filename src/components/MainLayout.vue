<template>
  <div class="flex h-screen bg-transparent text-slate-100 overflow-hidden font-sans">
    <!-- Sidebar -->
    <aside
      class="fixed inset-y-0 left-0 z-50 w-64 bg-slate-800 border-r border-slate-700 transform transition-transform duration-300 ease-in-out md:relative md:translate-x-0"
      :class="isSidebarOpen ? 'translate-x-0' : '-translate-x-full'">
      <div class="flex flex-col h-full">
        <!-- Logo -->
        <div class="h-16 flex items-center px-6 border-b border-slate-700">
          <span class="text-xl font-bold text-blue-400 tracking-tight">hevy stats</span>
        </div>

        <!-- Nav Links -->
        <nav class="flex-1 px-4 py-6 space-y-2 overflow-y-auto">
          <router-link to="/home"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-home"></i>
            <span>Dashboard</span>
          </router-link>
          <router-link to="/exercises"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-list"></i>
            <span>Esercizi</span>
          </router-link>
          <router-link to="/history"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-history"></i>
            <span>Cronologia</span>
          </router-link>
          <router-link to="/muscle-analysis"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-microchip"></i>
            <span>Analisi muscolare</span>
          </router-link>
          <router-link to="/import-sets"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-cloud-upload"></i>
            <span>Importa allenamenti</span>
          </router-link>
          <router-link to="/routines"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-history"></i>
            <span>Routines</span>
          </router-link>
          <router-link to="/import-measurements"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-chart-line"></i>
            <span>Importa misurazioni</span>
          </router-link>
        </nav>

        <!-- Bottom Links -->
        <div class="p-4 border-t border-slate-700">
          <router-link to="/settings"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors cursor-pointer"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-cog"></i>
            <span>Impostazioni</span>
          </router-link>
        </div>
      </div>
    </aside>

    <!-- Main Content Wrapper -->
    <div class="flex-1 flex flex-col min-w-0 overflow-hidden bg-transparent">
      <!-- Top Navbar -->
      <header
        class="h-16 flex items-center justify-between px-4 sm:px-6 lg:px-8 bg-transparent border-b border-slate-800/50 z-10 backdrop-blur-sm">
        <div class="flex items-center gap-4">
          <button @click="isSidebarOpen = !isSidebarOpen"
            class="md:hidden p-2 text-slate-400 hover:text-white focus:outline-none cursor-pointer">
            <i class="pi pi-bars text-xl"></i>
          </button>
          <div class="hidden sm:block">
            <h1 class="text-xl font-semibold text-white capitalize">{{ routeNameDisplay }}</h1>
            <p class="text-xs text-slate-400 mt-0.5">Bentornato, traccia i tuoi progressi</p>
          </div>
        </div>

        <div class="flex items-center gap-4">
          <div
            class="w-8 h-8 rounded-full bg-slate-700 overflow-hidden flex items-center justify-center border border-slate-600 cursor-pointer ml-2">
            <i class="pi pi-user text-slate-400"></i>
          </div>
        </div>
      </header>

      <!-- Main Content Area -->
      <main class="flex-1 overflow-x-hidden overflow-y-auto bg-transparent p-4 sm:p-6 lg:p-8">
        <!-- Overlay for mobile sidebar -->
        <div v-if="isSidebarOpen" @click="isSidebarOpen = false" class="fixed inset-0 bg-black/50 z-40 md:hidden"></div>
        <slot></slot>
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, computed } from 'vue';
import { useRoute } from 'vue-router';

const isSidebarOpen = ref(false);
const route = useRoute();

// Handle Italian translation for the dynamic header name
const routeNameDisplay = computed(() => {
  if (route.name === 'home') return 'Dashboard';
  if (route.name === 'exercises') return 'Esercizi';
  if (route.name === 'history') return 'Cronologia';
  if (route.name === 'importsets') return 'Importa allenamenti';
  if (route.name === 'importmeasurements') return 'Importa misurazioni';
  if (route.name === 'settings') return 'Impostazioni';
  return route.name;
});

// Close sidebar on route change on mobile
watch(() => route.path, () => {
  isSidebarOpen.value = false;
});
</script>
