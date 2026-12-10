<template>
  <main class="muscle-analysis-page">
    <Toolbar class="analysis-toolbar">
      <template #start>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight">Analisi muscolare</h1>
          <p class="mt-1 text-sm text-muted-color">
            Volume attribuito, serie ponderate e frequenza di allenamento
          </p>
        </div>
      </template>

      <template #end>
        <Tag v-if="currentMetrics && selectedMuscleName && selectedPeriod"
          :value="`${selectedMuscleName} · ${periodLabel}`" severity="secondary" />
      </template>
    </Toolbar>

    <Card class="filters-card">
      <template #content>
        <div class="analysis-filters">
          <div class="filter-field muscle-filter">
            <label for="muscle-select">Muscolo</label>
            <Select input-id="muscle-select" v-model="selectedMuscleId" :options="muscles" option-label="name"
              option-value="id" placeholder="Seleziona un muscolo" filter :loading="pageLoading" class="w-full"
              @change="loadAnalysis()" />
          </div>

          <div class="filter-field preset-filter">
            <span>Periodo rapido</span>
            <SelectButton v-model="selectedPreset" :options="periodOptions" option-label="label" option-value="days"
              :allow-empty="false" aria-label="Periodo rapido" @update:model-value="applyPreset" />
          </div>

          <div class="filter-field date-filter">
            <label for="analysis-date-range">Intervallo</label>
            <DatePicker input-id="analysis-date-range" v-model="dateRange" selection-mode="range" date-format="dd/mm/yy"
              :manual-input="false" :max-date="today" show-icon icon-display="input" placeholder="Seleziona le date"
              class="w-full" @update:model-value="onDateRangeChanged()" />
          </div>

          <Button label="Aggiorna analisi" icon="pi pi-refresh" :loading="analysisLoading"
            :disabled="selectedMuscleId == null || !selectedPeriod" @click="loadAnalysis" />
        </div>
      </template>
    </Card>

    <template v-if="pageLoading">
      <section class="summary-grid" aria-label="Caricamento riepilogo">
        <Skeleton v-for="index in 4" :key="index" height="6.5rem" />
      </section>
      <Skeleton height="5.5rem" />
      <section class="two-col-grid" aria-label="Caricamento grafici">
        <Skeleton v-for="index in 4" :key="index" height="22rem" />
      </section>
      <Skeleton height="22rem" />
    </template>

    <Message v-else-if="!muscles.length" severity="secondary" icon="pi pi-info-circle" :closable="false">
      Nessun muscolo disponibile nel database.
    </Message>

    <template v-else>
      <section v-if="analysisLoading && !currentMetrics" class="summary-grid" aria-label="Caricamento analisi">
        <Skeleton v-for="index in 4" :key="index" height="3.75rem" />
      </section>

      <template v-else-if="currentMetrics">
        <Message v-if="!hasTrainingData" severity="secondary" icon="pi pi-info-circle" :closable="false">
          Nessun dato di allenamento per {{ selectedMuscleName }} nel periodo selezionato.
        </Message>

        <template v-else>
          <section aria-labelledby="muscle-overview-heading" class="overview-section">
            <div class="overview-header">
              <h2 id="muscle-overview-heading" class="overview-title">Riepilogo muscolare</h2>
              <span class="text-xs text-muted-color">{{ periodLabel }}</span>
            </div>

            <div class="summary-grid">
              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-chart-line" /></span>
                    <div class="min-w-0 flex-1">
                      <p class="metric-label">Volume attribuito</p>
                      <strong>
                        {{ formatKg(currentMetrics.volumeLoad) }}
                      </strong>
                      <div class="metric-subrow">
                        <small>{{ formatKg(weeklyMetrics.volumeLoad) }} / sett.</small>
                        <span class="metric-delta" :class="`metric-delta--${kpiDeltas.volumeLoad.type}`">
                          {{ kpiDeltas.volumeLoad.label }}
                        </span>
                      </div>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-percentage" /></span>
                    <div class="min-w-0 flex-1">
                      <p class="metric-label">Serie / settimana</p>
                      <strong>
                        {{ formatNumber(weeklyMetrics.weightedSets) }} / sett.
                      </strong>
                      <div class="metric-subrow">
                        <small>{{ formatNumber(currentMetrics.weightedSets) }} pond. · {{ formatNumber(currentMetrics.rawSets, 0) }} tot.</small>
                        <span class="metric-delta" :class="`metric-delta--${kpiDeltas.weightedSets.type}`">
                          {{ kpiDeltas.weightedSets.label }}
                        </span>
                      </div>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-replay" /></span>
                    <div class="min-w-0 flex-1">
                      <p class="metric-label">Reps medie / serie</p>
                      <strong>{{ currentMetrics.repSetCount > 0 ? formatReps(currentMetrics.avgReps) : '—' }}</strong>
                      <div class="metric-subrow">
                        <small>{{ formatNumber(currentMetrics.repSetCount, 0) }} serie con reps</small>
                        <span class="metric-delta" :class="`metric-delta--${kpiDeltas.avgReps.type}`">
                          {{ kpiDeltas.avgReps.label }}
                        </span>
                      </div>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-calendar-clock" /></span>
                    <div class="min-w-0 flex-1">
                      <p class="metric-label">Allenamenti diretti</p>
                      <strong>{{ formatNumber(currentMetrics.directWorkouts, 0) }}</strong>
                      <div class="metric-subrow">
                        <small>{{ formatNumber(weeklyMetrics.directWorkouts, 2) }} / sett.</small>
                        <span class="metric-delta" :class="`metric-delta--${kpiDeltas.directWorkouts.type}`">
                          {{ kpiDeltas.directWorkouts.label }}
                        </span>
                      </div>
                    </div>
                  </div>
                </template>
              </Card>
            </div>
          </section>

          <Message v-if="currentMetrics.rawSets > 0 && currentMetrics.volumeLoad === 0" severity="secondary"
            icon="pi pi-info-circle" :closable="false">
            Il muscolo è stato coinvolto, ma nel periodo non risultano serie con un
            volume calcolabile tramite peso × ripetizioni o peso corporeo × ripetizioni.
          </Message>

          <MuscleFrequencyChart
            :data="weeklyFrequencySeries"
            :loading="analysisLoading"
          />

          <section class="two-col-grid" aria-label="Evoluzione serie e ripetizioni">
            <MuscleSetsTrendChart
              :data="weeklySetsSeries"
              :loading="analysisLoading"
            />

            <MuscleRepsTrendChart
              :data="weeklyAvgRepsSeries"
              :loading="analysisLoading"
            />
          </section>

          <section class="two-col-grid" aria-label="Volume e confronto">
            <MuscleVolumeTrendChart
              :data="weeklyVolumeSeries"
              :loading="analysisLoading"
            />

            <MusclePeriodComparisonCards
              :current="currentMetrics"
              :previous="previousMetrics"
              :previous-period-label="previousPeriodLabel"
            />
          </section>

          <EquipmentTrainingChart :stats="equipmentStats" />

          <Panel v-model:collapsed="notesCollapsed" header="Come leggere i dati" toggleable>
            <div class="analysis-notes">
              <p>
                Il volume e le serie sono attribuiti al muscolo con peso <strong>1×</strong>
                quando è primario e <strong>0,5×</strong> quando è secondario.
              </p>
              <p>
                Gli allenamenti diretti contano soltanto le sessioni in cui il muscolo è
                indicato come primario e l’esercizio contiene almeno una serie.
              </p>
              <p>
                Per gli esercizi a corpo libero, il volume usa il peso corporeo registrato
                più vicino e precedente all’allenamento.
              </p>
              <p>
                La variazione percentuale confronta sempre il periodo selezionato con quello
                immediatamente precedente e della stessa durata.
              </p>
            </div>
          </Panel>
        </template>
      </template>
    </template>
  </main>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue';

import {
  muscleAvgRepsExposure,
  muscleFrequencyExposure,
  muscleSetExposure,
  muscleVolumeExposure,
} from '../repositories/strenghtAnalysisRepository.ts';
import { retrieveMuscles } from '../repositories/retrieves';
import {
  equipmentExerciseStats,
  equipmentTrainingStats,
} from '../repositories/equipmentAnalysisRepository';
import type { Muscle } from '../types/dbTypes';

import MuscleVolumeTrendChart from '../components/MuscleVolumeTrendChart.vue';
import MuscleSetsTrendChart from '../components/MuscleSetsTrendChart.vue';
import MuscleRepsTrendChart from '../components/MuscleRepsTrendChart.vue';
import MusclePeriodComparisonCards from '../components/MusclePeriodComparisonCards.vue';
import MuscleFrequencyChart from '../components/MuscleFrequencyChart.vue';
import EquipmentTrainingChart from '../components/EquipmentTrainingChart.vue';

import {
  Button,
  Card,
  DatePicker,
  Message,
  Panel,
  Select,
  SelectButton,
  Skeleton,
  Tag,
  Toolbar,
} from 'primevue';
import {
  type DeltaType,
  formatItalianDateRange,
  formatKg,
  formatNumber,
  formatPercentageDelta,
  formatReps,
  toIsoDate,
  toSqlDateTime,
} from '../utils/formatters';
import useAppToast from '../services/toastService';

// types

interface MuscleMetrics {
  volumeLoad: number;
  rawSets: number;
  weightedSets: number;
  avgReps: number;
  repSetCount: number;
  directWorkouts: number;
}

type EquipmentStatWithExercises = Awaited<ReturnType<typeof equipmentTrainingStats>>[number] & {
  exercises: Awaited<ReturnType<typeof equipmentExerciseStats>>;
};

// constants
const DAY_MS = 86_400_000;

const periodOptions = [
  { label: '30 giorni', days: 30 },
  { label: '90 giorni', days: 90 },
  { label: '6 mesi', days: 180 },
  { label: '1 anno', days: 365 },
];

// vars
const today = new Date();
const muscles = ref<Muscle[]>([]);
const selectedMuscleId = ref<number | null>(null);
const selectedPreset = ref<number | null>(90);
const dateRange = ref<(Date | null)[] | null>(createDateRange(90));
const notesCollapsed = ref(true);
const chartTheme = ref<string>();

const pageLoading = ref(true);
const analysisLoading = ref(false);
const { showCustomToast } = useAppToast();

const currentMetrics = ref<MuscleMetrics | null>(null);
const previousMetrics = ref<MuscleMetrics | null>(null);
const equipmentStats = ref<EquipmentStatWithExercises[]>([]);
const weeklyFrequencySeries = ref<{ week_start: string; session_count: number; inProgress: boolean }[]>([]);
const weeklySetsSeries = ref<{ week_start: string; weighted_sets: number; raw_sets: number; inProgress: boolean }[]>([]);
const weeklyAvgRepsSeries = ref<{ week_start: string; avg_reps: number; rep_set_count: number; inProgress: boolean }[]>([]);
const weeklyVolumeSeries = ref<{ week_start: string; volume: number; inProgress: boolean }[]>([]);

let analysisRequest = 0;

// computed
const selectedMuscleName = computed(() => {
  return muscles.value.find((muscle) => muscle.id === selectedMuscleId.value)?.name ?? '';
});

const selectedPeriod = computed(() => {
  const start = dateRange.value?.[0];
  const end = dateRange.value?.[1];

  if (!start || !end) {
    return null;
  }

  const startDate = new Date(start);
  startDate.setHours(0, 0, 0, 0);

  const endExclusive = new Date(end);
  endExclusive.setHours(0, 0, 0, 0);
  endExclusive.setDate(endExclusive.getDate() + 1);

  if (endExclusive <= startDate) {
    return null;
  }

  return {
    startDate,
    endExclusive,
    startSql: toSqlDateTime(startDate),
    endSql: toSqlDateTime(endExclusive),
    days: Math.max(1, Math.round((endExclusive.getTime() - startDate.getTime()) / DAY_MS)),
  };
});

const periodLabel = computed(() => {
  const start = dateRange.value?.[0];
  const end = dateRange.value?.[1];

  if (!start || !end) {
    return '';
  }

  return formatItalianDateRange(start, end);
});

const previousPeriodLabel = computed(() => {
  const period = selectedPeriod.value;

  if (!period) {
    return '';
  }

  const previousStart = new Date(period.startDate);
  previousStart.setDate(previousStart.getDate() - period.days);

  const previousEndInclusive = new Date(period.startDate);
  previousEndInclusive.setDate(previousEndInclusive.getDate() - 1);

  return formatItalianDateRange(previousStart, previousEndInclusive);
});

const hasTrainingData = computed(() => {
  if (!currentMetrics.value) {
    return false;
  }

  return (
    currentMetrics.value.volumeLoad > 0 ||
    currentMetrics.value.rawSets > 0 ||
    currentMetrics.value.weightedSets > 0 ||
    currentMetrics.value.directWorkouts > 0
  );
});

const weeklyMetrics = computed(() => {
  const weeks = Math.max(1 / 7, (selectedPeriod.value?.days ?? 7) / 7);
  const metrics = currentMetrics.value;

  return {
    volumeLoad: (metrics?.volumeLoad ?? 0) / weeks,
    rawSets: (metrics?.rawSets ?? 0) / weeks,
    weightedSets: (metrics?.weightedSets ?? 0) / weeks,
    directWorkouts: (metrics?.directWorkouts ?? 0) / weeks,
  };
});

type KpiDeltaKey = 'volumeLoad' | 'weightedSets' | 'avgReps' | 'directWorkouts';

const kpiDeltas = computed<Record<KpiDeltaKey, { type: DeltaType; label: string }>>(() => {
  const weeks = Math.max(1 / 7, (selectedPeriod.value?.days ?? 7) / 7);
  const keys: KpiDeltaKey[] = [
    'volumeLoad',
    'weightedSets',
    'avgReps',
    'directWorkouts',
  ];

  return Object.fromEntries(
    keys.map((key) => {
      const curr = key === 'avgReps'
        ? (currentMetrics.value?.avgReps ?? 0)
        : (weeklyMetrics.value[key] ?? 0);
      const prev = previousMetrics.value
        ? (key === 'avgReps'
            ? previousMetrics.value.avgReps
            : previousMetrics.value[key] / weeks)
        : null;

      return [key, formatPercentageDelta(curr, prev)];
    }),
  ) as Record<KpiDeltaKey, { type: DeltaType; label: string }>;
});

// page control
onMounted(async () => {
  chartTheme.value = document.documentElement.classList.contains('p-dark')
    ? 'dark'
    : undefined;

  pageLoading.value = true;

  try {
    muscles.value = await retrieveMuscles();
    selectedMuscleId.value = muscles.value[0]?.id ?? null;

    if (selectedMuscleId.value != null) {
      await loadAnalysis();
    }
  } catch (error) {
    console.error('Error loading muscles:', error);
    showCustomToast('Errore di caricamento', 'Impossibile caricare i muscoli.', 'error');
  } finally {
    pageLoading.value = false;
  }
});

async function loadAnalysis(): Promise<void> {
  const muscleId = selectedMuscleId.value;
  const period = selectedPeriod.value;

  if (muscleId == null || !period) {
    return;
  }

  const request = ++analysisRequest;
  analysisLoading.value = true;
  currentMetrics.value = null;
  previousMetrics.value = null;
  equipmentStats.value = [];
  weeklyFrequencySeries.value = [];
  weeklySetsSeries.value = [];
  weeklyAvgRepsSeries.value = [];
  weeklyVolumeSeries.value = [];

  const previousEnd = new Date(period.startDate);
  const previousStart = new Date(previousEnd);
  previousStart.setDate(previousStart.getDate() - period.days);

  try {
    const metrics: MuscleMetrics[] = [];
    for (const range of [
      [period.startSql, period.endSql],
      [toSqlDateTime(previousStart), toSqlDateTime(previousEnd)],
    ]) {
      metrics.push(await retrieveMetrics(muscleId, range[0], range[1]));
    }
    const [current, previous] = metrics;

    if (request !== analysisRequest) {
      return;
    }

    currentMetrics.value = current;
    previousMetrics.value = previous;

    const todayIso = toIsoDate(new Date());
    const weekStarts = listWeekStarts(period.startSql, period.endSql);
    const frequencyRows: { week_start: string; session_count: number; inProgress: boolean }[] = [];
    const setsRows: { week_start: string; weighted_sets: number; raw_sets: number; inProgress: boolean }[] = [];
    const avgRepsRows: { week_start: string; avg_reps: number; rep_set_count: number; inProgress: boolean }[] = [];
    const volumeRows: { week_start: string; volume: number; inProgress: boolean }[] = [];

    for (const weekStart of weekStarts) {
      const [wy, wm, wd] = weekStart.split('-').map(Number);
      const weekEndDate = new Date(wy, wm - 1, wd + 7);
      const weekEndIso = toIsoDate(weekEndDate);
      const inProgress = todayIso < weekEndIso;
      const weekStartSql = `${weekStart} 00:00:00`;
      const weekEndSql = toSqlDateTime(weekEndDate);

      const boundedStart = weekStartSql > period.startSql ? weekStartSql : period.startSql;
      const boundedEnd = weekEndSql < period.endSql ? weekEndSql : period.endSql;

      const weekMetrics = await retrieveMetrics(muscleId, boundedStart, boundedEnd);

      if (request !== analysisRequest) {
        return;
      }

      frequencyRows.push({ week_start: weekStart, session_count: weekMetrics.directWorkouts, inProgress });
      setsRows.push({
        week_start: weekStart,
        weighted_sets: weekMetrics.weightedSets,
        raw_sets: weekMetrics.rawSets,
        inProgress,
      });
      volumeRows.push({ week_start: weekStart, volume: weekMetrics.volumeLoad, inProgress });
      if (weekMetrics.repSetCount > 0) {
        avgRepsRows.push({
          week_start: weekStart,
          avg_reps: weekMetrics.avgReps,
          rep_set_count: weekMetrics.repSetCount,
          inProgress,
        });
      }
    }

    weeklyFrequencySeries.value = frequencyRows;
    weeklySetsSeries.value = setsRows;
    weeklyAvgRepsSeries.value = avgRepsRows;
    weeklyVolumeSeries.value = volumeRows;

    await loadEquipmentStats(period, muscleId, request);
  } catch (error) {
    console.error('Error loading muscle analysis:', error);
    if (request === analysisRequest) {
      showCustomToast('Errore di caricamento', 'Impossibile caricare l’analisi muscolare.', 'error');
    }
  } finally {
    if (request === analysisRequest) {
      analysisLoading.value = false;
    }
  }
}

async function loadEquipmentStats(
  period: NonNullable<typeof selectedPeriod.value>,
  muscleId: number,
  request: number,
): Promise<void> {
  const stats = await equipmentTrainingStats(period.startSql, period.endSql, undefined, muscleId);
  const statsWithExercises: EquipmentStatWithExercises[] = [];

  for (const stat of stats) {
    statsWithExercises.push({
      ...stat,
      exercises: await equipmentExerciseStats(period.startSql, period.endSql, stat.equipment, undefined, muscleId),
    });
  }

  if (request === analysisRequest) {
    equipmentStats.value = statsWithExercises;
  }
}

// funcs
async function retrieveMetrics(
  muscleId: number,
  startDate: string,
  endDate: string,
): Promise<MuscleMetrics> {
  const volume = await muscleVolumeExposure(muscleId, startDate, endDate);
  const sets = await muscleSetExposure(muscleId, startDate, endDate);
  const reps = await muscleAvgRepsExposure(muscleId, startDate, endDate);
  const frequency = await muscleFrequencyExposure(
    muscleId,
    startDate,
    endDate,
  );

  return {
    volumeLoad: Number(volume?.muscle_volume ?? 0),
    rawSets: Number(sets?.raw_set_count ?? 0),
    weightedSets: Number(sets?.total_set_exposure ?? 0),
    avgReps: Number(reps?.avg_reps ?? 0),
    repSetCount: Number(reps?.rep_set_count ?? 0),
    directWorkouts: Number(frequency?.times_worked ?? 0),
  };
}

function applyPreset(days: number | null): void {
  if (!days) {
    return;
  }

  dateRange.value = createDateRange(days);
  void loadAnalysis();
}

function onDateRangeChanged(): void {
  selectedPreset.value = null;

  if (dateRange.value?.[0] && dateRange.value?.[1]) {
    void loadAnalysis();
  } else {
    currentMetrics.value = null;
    previousMetrics.value = null;
    equipmentStats.value = [];
    weeklyFrequencySeries.value = [];
    weeklySetsSeries.value = [];
    weeklyAvgRepsSeries.value = [];
    weeklyVolumeSeries.value = [];
  }
}

function createDateRange(days: number): Date[] {
  const end = new Date();
  end.setHours(0, 0, 0, 0);

  const start = new Date(end);
  start.setDate(start.getDate() - (days - 1));

  return [start, end];
}

function getMondayOfWeek(dateStr: string): Date {
  const [y, m, d] = dateStr.slice(0, 10).split('-').map(Number);
  const date = new Date(y, m - 1, d);
  const day = date.getDay();
  const diff = day === 0 ? -6 : 1 - day;
  date.setDate(date.getDate() + diff);
  return date;
}

function listWeekStarts(startDate: string, endDate: string): string[] {
  if (!startDate || !endDate) return [];

  const firstMonday = getMondayOfWeek(startDate);
  const [ey, em, ed] = endDate.slice(0, 10).split('-').map(Number);
  const lastInclusive = new Date(ey, em - 1, ed);
  lastInclusive.setDate(lastInclusive.getDate() - 1);
  const lastMonday = getMondayOfWeek(toIsoDate(lastInclusive));

  const weeks: string[] = [];
  const cursor = new Date(firstMonday);
  while (cursor <= lastMonday) {
    weeks.push(toIsoDate(cursor));
    cursor.setDate(cursor.getDate() + 7);
  }
  return weeks;
}
</script>

<style scoped>
.muscle-analysis-page {
  width: 100%;
  max-width: 88rem;
  margin-inline: auto;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.analysis-toolbar :deep(.p-toolbar-end) {
  max-width: 100%;
}

.filters-card :deep(.p-card-content) {
  padding: 0;
}

.analysis-filters {
  display: grid;
  grid-template-columns: minmax(13rem, 1.2fr) minmax(18rem, 1.4fr) minmax(16rem, 1fr) auto;
  align-items: end;
  gap: 1rem;
}

.filter-field {
  min-width: 0;
  display: grid;
  gap: 0.45rem;
}

.filter-field>label,
.filter-field>span {
  font-size: 0.8rem;
  font-weight: 600;
}

.overview-section {
  display: flex;
  flex-direction: column;
}

.overview-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 0.45rem;
}

.overview-title {
  font-size: 0.8rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  color: var(--p-text-muted-color);
}

.summary-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 0.75rem;
}

.metric-card {
  min-width: 0;
}

.metric-card :deep(.p-card-body) {
  padding: 0.65rem 0.85rem;
}

.metric-card-content {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.metric-icon {
  width: 2.25rem;
  height: 2.25rem;
  flex: 0 0 auto;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: var(--p-border-radius-md);
  background: var(--p-content-hover-background);
  color: var(--p-primary-color);
  font-size: 0.95rem;
}

.metric-label {
  color: var(--p-text-muted-color);
  font-size: 0.75rem;
}

.metric-card strong {
  display: block;
  margin-top: 0.1rem;
  font-size: 1.15rem;
  line-height: 1.2;
  font-variant-numeric: tabular-nums;
}

.metric-card small {
  display: block;
  font-size: 0.75rem;
  color: var(--p-text-muted-color);
  font-variant-numeric: tabular-nums;
}

.metric-subrow {
  margin-top: 0.2rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.5rem;
  flex-wrap: wrap;
}

.metric-delta {
  font-size: 0.72rem;
  font-weight: 600;
  font-variant-numeric: tabular-nums;
}

.metric-delta--up::before {
  content: '↑ ';
}

.metric-delta--down::before {
  content: '↓ ';
}

.metric-delta--up {
  color: var(--p-green-500);
}

.metric-delta--down {
  color: var(--p-red-500);
}

.metric-delta--new {
  color: var(--p-primary-color);
}

.metric-delta--same {
  color: var(--p-text-muted-color);
}

.two-col-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  align-items: start;
  gap: 1rem;
}

.analysis-notes {
  display: grid;
  gap: 0.65rem;
  color: var(--p-text-muted-color);
  font-size: 0.9rem;
  line-height: 1.55;
}

.message-actions {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

@media (max-width: 1199px) {
  .analysis-filters {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .analysis-filters>.p-button {
    width: 100%;
  }
}

@media (max-width: 899px) {
  .summary-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .two-col-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 639px) {
  .muscle-analysis-page {
    padding: 0.75rem;
  }

  .analysis-toolbar :deep(.p-toolbar-end) {
    display: none;
  }

  .analysis-filters,
  .summary-grid {
    grid-template-columns: 1fr;
  }

  .preset-filter :deep(.p-selectbutton) {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .message-actions {
    align-items: flex-start;
    flex-direction: column;
  }
}
</style>
