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
          <router-link to="/muscle-analysis"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-microchip"></i>
            <span>Analisi muscolare</span>
          </router-link>
          <router-link to="/routines"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-gauge"></i>
            <span>Routines</span>
          </router-link>
          <router-link to="/history"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-history"></i>
            <span>Cronologia</span>
          </router-link>
          <router-link to="/measurements"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-chart-pie"></i>
            <span>Misurazioni</span>
          </router-link>
          <router-link to="/import-sets"
            class="flex items-center gap-3 px-4 py-3 rounded-lg text-slate-300 hover:bg-slate-700 hover:text-white transition-colors"
            active-class="bg-blue-500/10 text-blue-400 border border-blue-500/20">
            <i class="pi pi-cloud-upload"></i>
            <span>Importa allenamenti</span>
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
          <Button icon="pi pi-bars" text rounded class="md:hidden" aria-label="Apri menu" @click="isSidebarOpen = !isSidebarOpen" />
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
import { Button } from 'primevue';

const isSidebarOpen = ref(false);
const route = useRoute();

// Map all router route names to their Italian display titles
const ROUTE_TITLES: Record<string, string> = {
  home: 'Dashboard',
  exercises: 'Esercizi',
  muscleanalysis: 'Analisi muscolare',
  routines: 'Routines',
  history: 'Cronologia',
  measurements: 'Misurazioni',
  importsets: 'Importa allenamenti',
  importmeasurements: 'Importa misurazioni',
  settings: 'Impostazioni',
};

const routeNameDisplay = computed(() => {
  const name = route.name ? String(route.name) : '';
  return ROUTE_TITLES[name] ?? name;
});

// Close sidebar on route change on mobile
watch(() => route.path, () => {
  isSidebarOpen.value = false;
});
</script>
