<!-- 
  DASHBOARD SUMMARY - uses:
  - genericDataForPeriod() → total_volume_load, total_training_seconds, total_sets, average_rpe, average_sets_per_exercise
  - workoutIntervalStats() → average_days_between_workouts
  - prsUntil() → recent PRs list
  Period selector drives startDate/endDate for queries.
-->
<template>
  <div class="max-w-7xl mx-auto space-y-6">

    <!-- Period Selector Header -->
    <div class="flex items-center justify-between flex-wrap gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Panoramica</h2>
        <p class="text-sm text-slate-400 mt-0.5">Statistiche aggregate del periodo selezionato</p>
      </div>
      <div class="flex items-center gap-2">
        <button
          v-for="p in periods"
          :key="p.value"
          @click="selectedPeriod = p.value"
          class="px-4 py-1.5 rounded-md text-sm font-medium transition-colors cursor-pointer"
          :class="selectedPeriod === p.value
            ? 'bg-blue-600 text-white shadow-sm'
            : 'bg-slate-800 border border-slate-700 text-slate-300 hover:text-white hover:bg-slate-700'"
        >
          {{ p.label }}
        </button>
      </div>
    </div>

    <!-- KPI Cards -->
    <!-- Source: genericDataForPeriod() + workoutIntervalStats() -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      <OverviewCard
        title="Volume Totale"
        :value="formatVolume(mockData.totalVolumeLoad)"
        unit="kg"
        iconClass="pi pi-chart-bar"
        trendDirection="up"
        trendValue="+8.3%"
        trendLabel="vs periodo prec."
      />
      <OverviewCard
        title="Allenamenti"
        :value="mockData.totalWorkouts.toString()"
        unit=""
        iconClass="pi pi-calendar"
        trendDirection="up"
        trendValue="+2"
        trendLabel="vs periodo prec."
      />
      <OverviewCard
        title="Durata Media"
        :value="formatDuration(mockData.avgDurationSeconds)"
        unit="min"
        iconClass="pi pi-clock"
        trendDirection="neutral"
        trendValue="—"
        trendLabel="stabile"
      />
      <OverviewCard
        title="RPE Medio"
        :value="mockData.averageRpe.toFixed(1)"
        unit="/ 10"
        iconClass="pi pi-bolt"
        trendDirection="down"
        trendValue="-0.3"
        trendLabel="vs periodo prec."
      />
    </div>

    <!-- Secondary KPIs row -->
    <!-- Source: genericDataForPeriod() → total_sets, average_sets_per_exercise; workoutIntervalStats() → average_days_between_workouts -->
    <div class="grid grid-cols-3 gap-4">
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-list text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Serie Totali</p>
          <!-- mockData.totalSets → genericDataForPeriod().total_sets -->
          <p class="text-xl font-bold text-white mt-0.5">{{ mockData.totalSets }}</p>
        </div>
      </div>
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-sliders-v text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Serie / Esercizio</p>
          <!-- mockData.avgSetsPerExercise → genericDataForPeriod().average_sets_per_exercise -->
          <p class="text-xl font-bold text-white mt-0.5">{{ mockData.avgSetsPerExercise.toFixed(1) }}</p>
        </div>
      </div>
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-4 flex items-center gap-4">
        <div class="w-10 h-10 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0">
          <i class="pi pi-calendar-plus text-sm"></i>
        </div>
        <div>
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium">Frequenza Media</p>
          <!-- mockData.avgDaysBetween → workoutIntervalStats().average_days_between_workouts -->
          <p class="text-xl font-bold text-white mt-0.5">ogni {{ mockData.avgDaysBetween.toFixed(1) }}gg</p>
        </div>
      </div>
    </div>

    <!-- Volume Trend Chart -->
    <!-- Source: volumeLoadTimePeriod() / genericDataForPeriod() per-week/month bucketed -->
    <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 shadow-sm">
      <div class="flex items-center justify-between mb-4">
        <div>
          <h3 class="text-sm font-semibold text-white">Andamento Volume</h3>
          <p class="text-xs text-slate-400 mt-0.5">Volume totale sollevato nel tempo</p>
        </div>
      </div>
      <TrendLineChart />
    </div>

    <!-- PRs + Heatmap Row -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Recent PRs -->
      <!-- Source: prsUntil(upperBoundDate) → pr_type, pr_value, achieved_at, exercise_id -->
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl overflow-hidden shadow-sm">
        <div class="px-5 py-4 border-b border-slate-700/60">
          <h3 class="text-sm font-semibold text-white">Ultimi Record Personali</h3>
          <p class="text-xs text-slate-400 mt-0.5">prsUntil() — peso, volume, reps</p>
        </div>
        <ul class="divide-y divide-slate-700/40">
          <li v-for="pr in mockPRs" :key="pr.exercise + pr.type" class="px-5 py-3.5 flex items-center justify-between hover:bg-slate-700/20 transition-colors">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 text-xs font-bold shrink-0">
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

      <!-- Workout Frequency Heatmap (day × time_period) -->
      <!-- Source: routineHourlyDensity(routineTitle) → day_of_week, time_period, workout_count -->
      <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 shadow-sm">
        <div class="mb-4">
          <h3 class="text-sm font-semibold text-white">Distribuzione Allenamenti</h3>
          <p class="text-xs text-slate-400 mt-0.5">routineHourlyDensity() — giorno × fascia oraria</p>
        </div>
        <WorkoutHeatmapChart />
      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue';
import OverviewCard from '../components/OverviewCard.vue';
import TrendLineChart from '../components/TrendLineChart.vue';
import WorkoutHeatmapChart from '../components/WorkoutHeatmapChart.vue';

// --- Period Selector ---
const periods = [
  { label: '7G', value: '7d' },
  { label: '30G', value: '30d' },
  { label: '3M', value: '3m' },
  { label: '1A', value: '1y' },
];
const selectedPeriod = ref('30d');

// --- Mock Data ---
// TODO: Replace with calls to genericDataForPeriod(startDate, endDate) and workoutIntervalStats()
// All fields map 1:1 to repository return values.
const mockData = computed(() => ({
  totalVolumeLoad: 87400,       // genericDataForPeriod().total_volume_load
  totalWorkouts: 14,            // COUNT of workouts in period (not in repo yet - needs separate query)
  avgDurationSeconds: 4200,     // genericDataForPeriod().total_training_seconds / totalWorkouts
  averageRpe: 7.8,              // genericDataForPeriod().average_rpe
  totalSets: 312,               // genericDataForPeriod().total_sets
  avgSetsPerExercise: 3.4,      // genericDataForPeriod().average_sets_per_exercise
  avgDaysBetween: 2.1,          // workoutIntervalStats().average_days_between_workouts
}));

// --- Mock PRs ---
// TODO: Replace with prsUntil(null) → { exercise_id, pr_type, pr_value, achieved_at }
// exercise_id must be joined with exercise name via a separate retrieval
const mockPRs = [
  { exercise: 'Squat', type: 'weight', value: '142 kg', date: '5 Gen' },
  { exercise: 'Squat', type: 'volume', value: '1.136 kg', date: '5 Gen' },
  { exercise: 'Panca Piana', type: 'weight', value: '100 kg', date: '12 Gen' },
  { exercise: 'Stacco da Terra', type: 'weight', value: '180 kg', date: '20 Gen' },
  { exercise: 'Trazioni', type: 'reps', value: '15 reps', date: '22 Gen' },
];

// --- Helpers ---
function formatVolume(kg: number): string {
  return kg >= 1000 ? (kg / 1000).toFixed(1) + 'k' : kg.toString();
}
function formatDuration(seconds: number): string {
  return Math.round(seconds / 60).toString();
}
</script>
