<template>
  <main class="mx-auto flex w-full max-w-7xl flex-col gap-6">

    <!-- Period Selector Header -->
    <div class="flex items-center justify-between flex-wrap gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Panoramica</h2>
        <p class="text-sm text-slate-400 mt-0.5">{{ periodSubtitle }}</p>
      </div>

      <div class="flex items-center flex-wrap gap-3">
        <!-- Preselected months dropdown -->
        <Select v-model="selectedMonth" :options="monthOptions" option-label="label" option-value="value"
          placeholder="Seleziona mese" class="w-full sm:w-56" show-clear aria-label="Seleziona mese"
          @change="onMonthSelect">
          <template #value="slotProps">
            <div v-if="slotProps.value" class="flex items-center gap-2">
              <i class="pi pi-calendar text-xs text-muted-color"></i>
              <span>{{ getMonthLabel(slotProps.value) }}</span>
            </div>
            <span v-else class="text-muted-color">{{ slotProps.placeholder }}</span>
          </template>
          <template #option="slotProps">
            <div class="flex items-center gap-2">
              <i class="pi pi-calendar text-xs text-muted-color"></i>
              <span>{{ slotProps.option.label }}</span>
            </div>
          </template>
        </Select>

        <!-- Custom Date Range DatePicker -->
        <DatePicker v-model="dateRange" selection-mode="range" date-format="dd/mm/yy" :manual-input="false" show-icon
          icon-display="input" placeholder="Intervallo date" class="w-full sm:w-64"
          aria-label="Filtra per intervallo di date" @update:model-value="onDateRangeChange()" />
      </div>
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
        iconClass="pi pi-clock"
        :trendDirection="trends.duration.startsWith('+') ? 'up' : trends.duration === '0%' ? 'neutral' : 'down'"
        :trendValue="trends.duration" trendLabel="vs periodo prec." />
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
      <template #title>
        <div class="flex items-center justify-between gap-3">
          <span>Andamento volume</span>
          <Tag value="Ultimi 12 mesi" severity="secondary" class="text-xs font-normal" />
        </div>
      </template>
      <template #subtitle>Volume mensile sollevato nell'ultimo anno</template>
      <template #content>
        <TrendLineChart :trendData="trendData" />
      </template>
    </Card>

    <!-- PRs + Heatmap Row -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Recent PRs -->
      <Card>
        <template #title>Record Personali</template>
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
                    <Tag v-if="pr.exerciseType" :value="formatExerciseType(pr.exerciseType)" severity="secondary"
                      class="text-xs" />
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
import { ref, onMounted, computed } from 'vue';
import OverviewCard from '../components/OverviewCard.vue';
import TrendLineChart from '../components/TrendLineChart.vue';
import WorkoutHeatmapChart from '../components/WorkoutHeatmapChart.vue';
import EquipmentTrainingChart from '../components/EquipmentTrainingChart.vue';
import { getDashboardStats } from '../services/dashboardService';
import { retrieveWorkoutMonths } from '../repositories/retrieves';
import { Card, DatePicker, Select, Tag } from 'primevue';
import { formatDurationSeconds, formatExerciseType, formatNumber, formatVolume } from '../utils/formatters';
import useAppToast from '../services/toastService';

// types
interface MonthOption {
  label: string;
  value: string; // "YYYY-MM"
}

type DashboardStats = Awaited<ReturnType<typeof getDashboardStats>>;
type RecentPr = DashboardStats['recentPRs'][number];

// vars
const monthOptions = ref<MonthOption[]>([]);
const selectedMonth = ref<string | null>(null);
const dateRange = ref<(Date | null)[] | null>(null);

const data = ref({
  totalVolumeLoad: 0,
  totalWorkouts: 0,
  avgDurationSeconds: 0,
  averageRpe: 0,
  totalSets: 0,
  avgSetsPerExercise: 0,
  avgDaysBetween: 0,
});
const recentPRs = ref<RecentPr[]>([]);
const trendData = ref<{ label: string; value: number; inProgress: boolean }[]>([]);
const heatmapData = ref<{ day_of_week: number, time_period: number, workout_count: number }[]>([]);
const equipmentStats = ref<DashboardStats['equipmentStats']>([]);
const trends = ref({
  volume: '0%',
  workouts: '0',
  duration: '0%',
  rpe: '0.0'
});
const loading = ref(true);
const { showCustomToast } = useAppToast();

// computed
const periodSubtitle = computed(() => {
  if (!dateRange.value || !dateRange.value[0] || !dateRange.value[1]) {
    return 'Statistiche aggregate del periodo selezionato';
  }
  if (selectedMonth.value) {
    return `Statistiche per ${getMonthLabel(selectedMonth.value)}`;
  }
  const startStr = dateRange.value[0].toLocaleDateString('it-IT');
  const endStr = dateRange.value[1].toLocaleDateString('it-IT');
  return `Statistiche dal ${startStr} al ${endStr}`;
});

const secondaryMetrics = computed(() => [
  { label: 'Serie totali', value: formatNumber(data.value.totalSets, 0), icon: 'pi pi-list' },
  { label: 'Serie / esercizio', value: formatNumber(data.value.avgSetsPerExercise), icon: 'pi pi-sliders-v' },
  { label: 'Frequenza media', value: `ogni ${formatNumber(data.value.avgDaysBetween, 1)} gg`, icon: 'pi pi-calendar-plus' },
]);

// refresh scripts
async function loadData() {
  if (!dateRange.value || !dateRange.value[0] || !dateRange.value[1]) {
    return;
  }

  const start = new Date(dateRange.value[0]);
  start.setHours(0, 0, 0, 0);

  const endExclusive = new Date(dateRange.value[1]);
  endExclusive.setHours(0, 0, 0, 0);
  endExclusive.setDate(endExclusive.getDate() + 1);

  loading.value = true;
  try {
    const stats = await getDashboardStats(start, endExclusive);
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
    showCustomToast('Errore di caricamento', 'Impossibile caricare le statistiche della dashboard.', 'error');
  } finally {
    loading.value = false;
  }
}

// page control scripts
function formatMonthLabel(yearMonth: string): string {
  const [yearStr, monthStr] = yearMonth.split('-');
  const year = parseInt(yearStr, 10);
  const month = parseInt(monthStr, 10);
  const date = new Date(year, month - 1, 1);
  const rawLabel = date.toLocaleDateString('it-IT', { month: 'long', year: 'numeric' });
  return rawLabel.charAt(0).toUpperCase() + rawLabel.slice(1);
}

function getMonthLabel(yearMonth: string): string {
  const found = monthOptions.value.find((opt) => opt.value === yearMonth);
  return found ? found.label : formatMonthLabel(yearMonth);
}

function getMonthDateBounds(yearMonth: string): [Date, Date] {
  const [yearStr, monthStr] = yearMonth.split('-');
  const year = parseInt(yearStr, 10);
  const month = parseInt(monthStr, 10);
  const startDate = new Date(year, month - 1, 1, 0, 0, 0, 0);
  const endDate = new Date(year, month, 0, 0, 0, 0, 0);
  return [startDate, endDate];
}

function isSameCalendarMonth(start: Date, end: Date): string | null {
  if (
    start.getFullYear() === end.getFullYear() &&
    start.getMonth() === end.getMonth() &&
    start.getDate() === 1
  ) {
    const lastDayOfMonth = new Date(start.getFullYear(), start.getMonth() + 1, 0).getDate();
    if (end.getDate() === lastDayOfMonth) {
      const year = start.getFullYear();
      const month = String(start.getMonth() + 1).padStart(2, '0');
      return `${year}-${month}`;
    }
  }
  return null;
}

function onMonthSelect(): void {
  if (selectedMonth.value) {
    dateRange.value = getMonthDateBounds(selectedMonth.value);
    void loadData();
  }
}

function onDateRangeChange(): void {
  const dates = dateRange.value;
  if (!dates || (!dates[0] && !dates[1])) {
    const defaultYearMonth = monthOptions.value[0]?.value;
    if (defaultYearMonth) {
      selectedMonth.value = defaultYearMonth;
      dateRange.value = getMonthDateBounds(defaultYearMonth);
      void loadData();
    }
    return;
  }

  if (!dates[0] || !dates[1]) {
    return; // Range selection still in progress
  }

  const start = dates[0];
  const end = dates[1];
  selectedMonth.value = isSameCalendarMonth(start, end);

  void loadData();
}

// lifecycle
onMounted(async () => {
  try {
    const recordedMonths = await retrieveWorkoutMonths();
    const now = new Date();
    const currentYearMonth = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}`;
    const allMonths = recordedMonths.includes(currentYearMonth)
      ? recordedMonths
      : [currentYearMonth, ...recordedMonths];

    monthOptions.value = allMonths.map((yearMonth) => ({
      label: formatMonthLabel(yearMonth),
      value: yearMonth,
    }));

    const defaultYearMonth = allMonths[0] ?? currentYearMonth;
    selectedMonth.value = defaultYearMonth;
    dateRange.value = getMonthDateBounds(defaultYearMonth);

    await loadData();
  } catch (error) {
    console.error("Error initializing dashboard:", error);
    showCustomToast('Errore di caricamento', 'Impossibile inizializzare la dashboard.', 'error');
  }
});
</script>

<style scoped>
.secondary-kpi-card :deep(.p-card-body) {
  padding: 0.55rem 0.85rem;
}
</style>
