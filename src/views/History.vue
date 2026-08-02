<!--
  CRONOLOGIA VIEW
  Sources:
  - routineGenericHistory(routineTitle) → per-session: { id, title, start_time, end_time, duration_seconds, volume_load, total_sets, average_rpe, total_exercises }
  - workoutGenericData(workoutId) → { muscleDistribution } (for selected workout detail)
  - workoutIntervalStats(startDate, endDate) → average/median days between workouts
  Filters: routine title, date range
-->
<template>
  <div class="max-w-7xl mx-auto space-y-6">

    <!-- Header + Filters -->
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 flex-wrap">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Cronologia</h2>
        <p class="text-sm text-slate-400 mt-0.5">Storico sessioni con statistiche dettagliate</p>
      </div>
      <div class="flex gap-3 flex-wrap">
        <!-- Routine filter: routineGenericHistory requires a title -->
        <select v-model="filterRoutine" class="px-3 py-2 bg-slate-800 border border-slate-700 rounded-lg text-sm text-slate-300 focus:outline-none focus:border-blue-500 cursor-pointer">
          <option value="">Tutte le routine</option>
          <option value="Push Day">Push Day</option>
          <option value="Pull Day">Pull Day</option>
          <option value="Leg Day">Leg Day</option>
        </select>
        <!-- Date range for workoutIntervalStats() -->
        <select v-model="filterPeriod" class="px-3 py-2 bg-slate-800 border border-slate-700 rounded-lg text-sm text-slate-300 focus:outline-none focus:border-blue-500 cursor-pointer">
          <option value="30d">Ultimi 30 giorni</option>
          <option value="3m">Ultimi 3 mesi</option>
          <option value="6m">Ultimi 6 mesi</option>
          <option value="all">Tutto</option>
        </select>
      </div>
    </div>

    <!-- Volume Trend per Routine -->
    <!-- routineGenericHistory(filterRoutine) → series of volume_load over start_time -->
    <div class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 shadow-sm">
      <div class="flex items-center justify-between mb-4">
        <div>
          <h3 class="text-sm font-semibold text-white">Volume per Sessione</h3>
          <p class="text-xs text-slate-400 mt-0.5">routineGenericHistory() — volume_load per workout</p>
        </div>
        <div class="flex gap-2">
          <button
            v-for="m in ['volume_load', 'duration_seconds', 'average_rpe']"
            :key="m"
            @click="historyMetric = m"
            class="px-3 py-1 rounded text-xs font-medium transition-colors cursor-pointer"
            :class="historyMetric === m
              ? 'bg-blue-600 text-white'
              : 'text-slate-400 hover:text-white border border-slate-700 bg-slate-900'"
          >
            {{ metricLabel[m] }}
          </button>
        </div>
      </div>
      <RoutineVolumeChart :metric="historyMetric" />
    </div>

    <!-- Session List -->
    <!-- routineGenericHistory() rows -->
    <div class="space-y-3">
      <div
        v-for="session in filteredSessions"
        :key="session.id"
        class="bg-slate-800 border border-slate-700/60 rounded-xl p-5 hover:border-slate-500/50 transition-all cursor-pointer group"
        @click="selectedSession = selectedSession?.id === session.id ? null : session"
      >
        <div class="flex items-start justify-between gap-4">
          <div class="flex items-center gap-4 min-w-0">
            <div class="w-11 h-11 rounded-lg bg-slate-700 flex items-center justify-center text-slate-300 shrink-0 group-hover:bg-slate-600 transition-colors">
              <i class="pi pi-calendar-plus text-sm"></i>
            </div>
            <div class="min-w-0">
              <h3 class="font-semibold text-white truncate">{{ session.title }}</h3>
              <!-- start_time, duration_seconds from routineGenericHistory() -->
              <p class="text-sm text-slate-400 mt-0.5">{{ session.date }} · {{ session.duration }}</p>
            </div>
          </div>
          <div class="flex items-start gap-6 shrink-0 text-right">
            <!-- volume_load from routineGenericHistory() -->
            <div>
              <p class="text-xs text-slate-500 uppercase tracking-wider font-medium">Volume</p>
              <p class="text-sm font-semibold text-white mt-0.5">{{ session.volume }}</p>
            </div>
            <!-- total_sets from routineGenericHistory() -->
            <div class="hidden sm:block">
              <p class="text-xs text-slate-500 uppercase tracking-wider font-medium">Serie</p>
              <p class="text-sm font-semibold text-white mt-0.5">{{ session.totalSets }}</p>
            </div>
            <!-- average_rpe from routineGenericHistory() -->
            <div class="hidden md:block">
              <p class="text-xs text-slate-500 uppercase tracking-wider font-medium">RPE</p>
              <p class="text-sm font-semibold mt-0.5" :class="session.rpe > 8 ? 'text-red-400' : 'text-white'">
                {{ session.rpe?.toFixed(1) ?? '—' }}
              </p>
            </div>
          </div>
        </div>

        <!-- Expanded: Muscle distribution -->
        <!-- workoutGenericData(session.id).muscleDistribution -->
        <div v-if="selectedSession?.id === session.id" class="mt-4 pt-4 border-t border-slate-700/50">
          <p class="text-xs text-slate-400 uppercase tracking-wider font-medium mb-3">Distribuzione Muscolare</p>
          <div class="space-y-2">
            <div v-for="(pct, muscle) in session.muscleDistribution" :key="muscle">
              <div class="flex justify-between text-xs mb-1">
                <span class="text-slate-300">{{ muscle }}</span>
                <span class="text-slate-400">{{ pct }}%</span>
              </div>
              <div class="h-1.5 bg-slate-700 rounded-full overflow-hidden">
                <div class="h-full bg-blue-500 rounded-full" :style="{ width: pct + '%' }"></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="text-center pt-2">
      <button class="text-sm text-blue-400 hover:text-blue-300 transition-colors cursor-pointer">Carica altri allenamenti...</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue';
import RoutineVolumeChart from '../components/RoutineVolumeChart.vue';

const filterRoutine = ref('');
const filterPeriod = ref('30d');
const historyMetric = ref('volume_load');
const selectedSession = ref<(typeof mockSessions[0]) | null>(null);

const metricLabel: Record<string, string> = {
  volume_load: 'Volume',
  duration_seconds: 'Durata',
  average_rpe: 'RPE',
};

// TODO: Replace with routineGenericHistory(filterRoutine) when service is connected.
// All fields correspond directly to routineGenericHistory() return values.
// muscleDistribution comes from workoutGenericData(session.id).muscleDistribution
const mockSessions = [
  {
    id: 101, title: 'Push Day (Forza)', date: 'Oggi, 18:30', duration: '1h 15m',
    volume: '9.800 kg',     // volume_load
    totalSets: 22,          // total_sets
    rpe: 8.2,               // average_rpe
    // workoutGenericData(101).muscleDistribution
    muscleDistribution: { 'Petto': 38, 'Tricipiti': 28, 'Spalle Anteriori': 22, 'Spalle Laterali': 12 },
  },
  {
    id: 102, title: 'Pull Day (Ipertrofia)', date: 'Ieri, 19:00', duration: '1h 10m',
    volume: '12.450 kg',
    totalSets: 26,
    rpe: 7.5,
    muscleDistribution: { 'Dorsali': 42, 'Bicipiti': 30, 'Bicipiti Femorali': 18, 'Trapezi': 10 },
  },
  {
    id: 103, title: 'Leg Day', date: '3 giorni fa, 17:45', duration: '1h 30m',
    volume: '18.200 kg',
    totalSets: 28,
    rpe: 8.8,
    muscleDistribution: { 'Quadricipiti': 45, 'Femorali': 28, 'Glutei': 20, 'Polpacci': 7 },
  },
  {
    id: 104, title: 'Push Day (Forza)', date: '5 giorni fa, 18:00', duration: '1h 20m',
    volume: '8.900 kg',
    totalSets: 20,
    rpe: 7.9,
    muscleDistribution: { 'Petto': 40, 'Tricipiti': 30, 'Spalle Anteriori': 20, 'Spalle Laterali': 10 },
  },
];

const filteredSessions = computed(() => {
  if (!filterRoutine.value) return mockSessions;
  return mockSessions.filter(s => s.title.includes(filterRoutine.value));
});
</script>
