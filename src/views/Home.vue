<template>
  <main class="mx-auto flex w-full max-w-7xl flex-col gap-6">

    <!-- Period Selector Header -->
    <div class="flex items-center justify-between flex-wrap gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Panoramica</h2>
        <p class="text-sm text-slate-400 mt-0.5">Statistiche aggregate del periodo selezionato</p>
      </div>
      <SelectButton v-model="selectedPeriod" :options="periods" option-label="label" option-value="value"
        :allow-empty="false" aria-label="Periodo della dashboard" />
    </div>

    <!-- KPI Cards -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-3">
      <OverviewCard title="Volume Totale" :value="formatVolume(data.totalVolumeLoad)" unit="kg"
        iconClass="pi pi-chart-bar"
        :trendDirection="trends.volume.startsWith('+') ? 'up' : trends.volume === '0%' ? 'neutral' : 'down'"
        :trendValue="trends.volume" trendLabel="vs periodo prec." />
      <OverviewCard title="Allenamenti" :value="data.totalWorkouts.toString()" unit="" iconClass="pi pi-calendar"
        :trendDirection="Number(trends.workouts) > 0 ? 'up' : Number(trends.workouts) === 0 ? 'neutral' : 'down'"
        :trendValue="trends.workouts" trendLabel="vs periodo prec." />
      <OverviewCard title="Durata Media" :value="formatDurationSeconds(data.avgDurationSeconds)" unit="min"
        iconClass="pi pi-clock" trendDirection="neutral" trendValue="—" trendLabel="stabile" />
      <OverviewCard title="RPE Medio" :value="data.averageRpe.toFixed(1)" unit="/ 10" iconClass="pi pi-bolt"
        :trendDirection="Number(trends.rpe) > 0 ? 'up' : Number(trends.rpe) === 0 ? 'neutral' : 'down'"
        :trendValue="trends.rpe" trendLabel="vs periodo prec." />
    </div>

    <!-- Secondary KPIs row -->
    <div class="grid grid-cols-1 gap-3 sm:grid-cols-3">
      <Card v-for="metric in secondaryMetrics" :key="metric.label" class="secondary-kpi-card">
        <template #content>
          <div class="flex items-center gap-3">
            <div class="flex h-8 w-8 shrink-0 items-center justify-center rounded-md bg-emphasis text-primary text-xs">
              <i :class="metric.icon"></i>
            </div>
            <div class="min-w-0">
              <p class="text-xs text-muted-color">{{ metric.label }}</p>
              <p class="text-base font-semibold text-white tabular-nums mt-0.5">{{ metric.value }}</p>
            </div>
          </div>
        </template>
      </Card>
    </div>

    <!-- Volume Trend Chart -->
    <Card>
      <template #title>Andamento volume</template>
      <template #subtitle>Volume totale sollevato nel tempo</template>
      <template #content>
        <TrendLineChart :trendData="trendData" />
      </template>
    </Card>

    <!-- PRs + Heatmap Row -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Recent PRs -->
      <Card>
        <template #title>Ultimi Record Personali</template>
        <template #subtitle>Miglioramenti nel periodo selezionato</template>
        <template #content>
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
                  <div class="flex items-center gap-2">
                    <p class="text-sm font-medium text-white leading-tight">{{ pr.exercise }}</p>
                    <Tag v-if="pr.exerciseType" :value="formatExerciseType(pr.exerciseType)" severity="secondary" class="text-xs" />
                  </div>
                  <p class="text-xs text-slate-400 mt-0.5">{{ pr.date }}</p>
                </div>
              </div>
              <div class="text-right">
                <p class="text-sm font-semibold text-white">{{ pr.value }}</p>
                <p class="text-xs text-emerald-500">▲ PR {{ pr.type }}</p>
              </div>
            </li>
          </ul>
        </template>
      </Card>

      <!-- Workout Frequency Heatmap -->
      <WorkoutHeatmapChart :heatmapData="heatmapData" title="Distribuzione Allenamenti"
        subtitle="Densità allenamenti nel periodo (giorno/fascia oraria)" />

    </div>

    <!-- Equipment distribution -->
    <EquipmentTrainingChart :stats="equipmentStats" />

  </main>
</template>

<script setup lang="ts">
import { ref, watch, onMounted, computed } from 'vue';
import OverviewCard from '../components/OverviewCard.vue';
import TrendLineChart from '../components/TrendLineChart.vue';
import WorkoutHeatmapChart from '../components/WorkoutHeatmapChart.vue';
import EquipmentTrainingChart from '../components/EquipmentTrainingChart.vue';
import { getDashboardStats } from '../services/dashboardService';
import { Card, SelectButton, Tag } from 'primevue';
import { formatDurationSeconds, formatExerciseType, formatNumber, formatVolume } from '../utils/formatters';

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
type DashboardStats = Awaited<ReturnType<typeof getDashboardStats>>;
type RecentPr = DashboardStats['recentPRs'][number];
const recentPRs = ref<RecentPr[]>([]);
const trendData = ref<{ label: string, value: number }[]>([]);
const heatmapData = ref<{ day_of_week: number, time_period: number, workout_count: number }[]>([]);
const equipmentStats = ref<DashboardStats['equipmentStats']>([]);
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
    equipmentStats.value = stats.equipmentStats;
    trends.value = stats.trends;
  } catch (error) {
    console.error("Error loading dashboard stats:", error);
  } finally {
    loading.value = false;
  }
}

const secondaryMetrics = computed(() => [
  { label: 'Serie totali', value: formatNumber(data.value.totalSets, 0), icon: 'pi pi-list' },
  { label: 'Serie / esercizio', value: formatNumber(data.value.avgSetsPerExercise), icon: 'pi pi-sliders-v' },
  { label: 'Frequenza media', value: `ogni ${formatNumber(data.value.avgDaysBetween, 1)} gg`, icon: 'pi pi-calendar-plus' },
]);

// --- onMounted ---
onMounted(() => {
  loadData();
});

watch(selectedPeriod, () => {
  loadData();
});
</script>

<style scoped>
.secondary-kpi-card :deep(.p-card-body) {
  padding: 0.55rem 0.85rem;
}
</style>
