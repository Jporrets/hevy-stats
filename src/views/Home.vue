<template>
  <div class="max-w-7xl mx-auto space-y-6">

    <!-- Period Selector Header -->
    <div class="flex items-center justify-between flex-wrap gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Panoramica</h2>
        <p class="text-sm text-slate-400 mt-0.5">Statistiche aggregate del periodo selezionato</p>
      </div>
      <div class="flex items-center gap-2">
        <button v-for="p in periods" :key="p.value" @click="selectedPeriod = p.value as 'month' | '3m' | '6m' | '1y'"
          class="px-4 py-1.5 rounded-md text-sm font-medium transition-colors cursor-pointer" :class="selectedPeriod === p.value
            ? 'bg-blue-600 text-white shadow-sm'
            : 'bg-slate-800 border border-slate-700 text-slate-300 hover:text-white hover:bg-slate-700'">
          {{ p.label }}
        </button>
      </div>
    </div>

    <!-- KPI Cards -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      <OverviewCard title="Volume Totale" :value="formatVolume(data.totalVolumeLoad)" unit="kg"
        iconClass="pi pi-chart-bar"
        :trendDirection="trends.volume.startsWith('+') ? 'up' : trends.volume === '0%' ? 'neutral' : 'down'"
        :trendValue="trends.volume" trendLabel="vs periodo prec." />
      <OverviewCard title="Allenamenti" :value="data.totalWorkouts.toString()" unit="" iconClass="pi pi-calendar"
        :trendDirection="Number(trends.workouts) > 0 ? 'up' : Number(trends.workouts) === 0 ? 'neutral' : 'down'"
        :trendValue="trends.workouts" trendLabel="vs periodo prec." />
      <OverviewCard title="Durata Media" :value="formatDuration(data.avgDurationSeconds)" unit="min"
        iconClass="pi pi-clock" trendDirection="neutral" trendValue="—" trendLabel="stabile" />
      <OverviewCard title="RPE Medio" :value="data.averageRpe.toFixed(1)" unit="/ 10" iconClass="pi pi-bolt"
        :trendDirection="Number(trends.rpe) > 0 ? 'up' : Number(trends.rpe) === 0 ? 'neutral' : 'down'"
        :trendValue="trends.rpe" trendLabel="vs periodo prec." />
    </div>

    <!-- Secondary KPIs row -->
    <div class="grid grid-cols-3 gap-4">
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-list text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Serie Totali</p>
          <p class="text-xl font-bold text-white mt-0.5">{{ data.totalSets }}</p>
        </div>
      </div>
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-sliders-v text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Serie / Esercizio</p>
          <p class="text-xl font-bold text-white mt-0.5">{{ data.avgSetsPerExercise.toFixed(1) }}</p>
        </div>
      </div>
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-calendar-plus text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Frequenza Media</p>
          <p class="text-xl font-bold text-white mt-0.5">ogni {{ data.avgDaysBetween.toFixed(1) }}gg</p>
        </div>
      </div>
    </div>

    <!-- Volume Trend Chart -->
    <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 shadow-sm">
      <div class="flex items-center justify-between mb-4">
        <div>
          <h3 class="text-sm font-semibold text-white">Andamento Volume</h3>
          <p class="text-xs text-slate-400 mt-0.5">Volume totale sollevato nel tempo</p>
        </div>
      </div>
      <TrendLineChart :trendData="trendData" />
    </div>

    <!-- PRs + Heatmap Row -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Recent PRs -->
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl overflow-hidden shadow-sm">
        <div class="px-5 py-4 border-b border-slate-700/60">
          <h3 class="text-sm font-semibold text-white">Ultimi Record Personali</h3>
          <p class="text-xs text-slate-400 mt-0.5">Miglioramenti nel periodo selezionato</p>
        </div>
        <ul class="divide-y divide-slate-700/40">
          <li v-if="loading" class="px-5 py-3.5 text-center text-slate-400 text-sm">Caricamento...</li>
          <li v-else-if="!recentPRs.length" class="px-5 py-3.5 text-center text-slate-400 text-sm">Nessun record
            recente.</li>
          <li v-for="pr in recentPRs" :key="pr.exercise + pr.type"
            class="px-5 py-3.5 flex items-center justify-between hover:bg-slate-700/20 transition-colors">
            <div class="flex items-center gap-3">
              <div
                class="w-8 h-8 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 text-xs font-bold shrink-0">
                {{ pr.type === 'weight' ? 'W' : pr.type === 'volume' ? 'V' : 'R' }}
              </div>
              <div>
                <p class="text-sm font-medium text-white leading-tight">{{ pr.exercise }}</p>
                <p class="text-xs text-slate-400">{{ pr.date }}</p>
              </div>
            </div>
            <div class="text-right">
              <p class="text-sm font-semibold text-white">{{ pr.value }}</p>
              <p class="text-xs text-emerald-500">▲ PR {{ pr.type }}</p>
            </div>
          </li>
        </ul>
      </div>

      <!-- Workout Frequency Heatmap -->
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 shadow-sm">
        <div class="mb-4">
          <h3 class="text-sm font-semibold text-white">Distribuzione Allenamenti</h3>
          <p class="text-xs text-slate-400 mt-0.5">Densità allenamenti nel periodo (giorno/fascia oraria)</p>
        </div>
        <WorkoutHeatmapChart :heatmapData="heatmapData" />
      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue';
import OverviewCard from '../components/OverviewCard.vue';
import TrendLineChart from '../components/TrendLineChart.vue';
import WorkoutHeatmapChart from '../components/WorkoutHeatmapChart.vue';
import { getDashboardStats } from '../services/dashboardService';

// --- vars ---
const periods = [
  { label: 'Questo Mese', value: 'month' },
  { label: '3M', value: '3m' },
  { label: '6M', value: '6m' },
  { label: '1A', value: '1y' },
];
const selectedPeriod = ref<'month' | '3m' | '6m' | '1y'>('3m');

const data = ref({
  totalVolumeLoad: 0,
  totalWorkouts: 0,
  avgDurationSeconds: 0,
  averageRpe: 0,
  totalSets: 0,
  avgSetsPerExercise: 0,
  avgDaysBetween: 0,
});
const recentPRs = ref<any[]>([]);
const trendData = ref<{ label: string, value: number }[]>([]);
const heatmapData = ref<{ day_of_week: number, time_period: number, workout_count: number }[]>([]);
const trends = ref({
  volume: '0%',
  workouts: '0',
  rpe: '0.0'
});
const loading = ref(true);

// --- funcs ---
async function loadData() {
  loading.value = true;
  try {
    const stats = await getDashboardStats(selectedPeriod.value);
    data.value = {
      totalVolumeLoad: stats.totalVolumeLoad,
      totalWorkouts: stats.totalWorkouts,
      avgDurationSeconds: stats.avgDurationSeconds,
      averageRpe: stats.averageRpe,
      totalSets: stats.totalSets,
      avgSetsPerExercise: stats.avgSetsPerExercise,
      avgDaysBetween: stats.avgDaysBetween,
    };
    recentPRs.value = stats.recentPRs;
    trendData.value = stats.trendData;
    heatmapData.value = stats.heatmapData;
    trends.value = stats.trends;
  } catch (error) {
    console.error("Error loading dashboard stats:", error);
  } finally {
    loading.value = false;
  }
}

function formatVolume(kg: number): string {
  return kg >= 1000 ? (kg / 1000).toFixed(1) + 'k' : kg.toString();
}

function formatDuration(seconds: number): string {
  return Math.round(seconds / 60).toString();
}

// --- onMounted ---
onMounted(() => {
  loadData();
});

watch(selectedPeriod, () => {
  loadData();
});
</script>
