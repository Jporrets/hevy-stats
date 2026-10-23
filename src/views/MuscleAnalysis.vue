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

    <Message v-if="pageError" severity="error" :closable="false">
      {{ pageError }}
    </Message>

    <template v-if="pageLoading">
      <section class="summary-grid" aria-label="Caricamento riepilogo">
        <Skeleton v-for="index in 4" :key="index" height="8.5rem" />
      </section>
      <section class="charts-grid" aria-label="Caricamento grafici">
        <Skeleton v-for="index in 3" :key="index" :class="{ 'comparison-card': index === 3 }" height="24rem" />
      </section>
    </template>

    <Message v-else-if="!muscles.length" severity="secondary" icon="pi pi-info-circle" :closable="false">
      Nessun muscolo disponibile nel database.
    </Message>

    <template v-else>
      <Message v-if="analysisError" severity="error" :closable="false">
        <div class="message-actions">
          <span>{{ analysisError }}</span>
          <Button label="Riprova" icon="pi pi-refresh" severity="danger" variant="text" size="small"
            @click="loadAnalysis" />
        </div>
      </Message>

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
                    <div class="min-w-0">
                      <p class="metric-label">Volume attribuito</p>
                      <strong>
                        {{ formatKg(currentMetrics.volumeLoad) }}
                      </strong>
                      <small>
                        {{ formatKg(weeklyMetrics.volumeLoad) }} / sett.
                      </small>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-percentage" /></span>
                    <div class="min-w-0">
                      <p class="metric-label">Serie ponderate</p>
                      <strong>
                        {{ formatNumber(currentMetrics.weightedSets) }}
                      </strong>
                      <small>
                        {{ formatNumber(weeklyMetrics.weightedSets) }} / sett.
                      </small>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-list-check" /></span>
                    <div class="min-w-0">
                      <p class="metric-label">Serie coinvolte</p>
                      <strong>{{ formatNumber(currentMetrics.rawSets, 0) }}</strong>
                      <small>
                        {{ formatNumber(weeklyMetrics.rawSets) }} / sett.
                      </small>
                    </div>
                  </div>
                </template>
              </Card>

              <Card class="metric-card">
                <template #content>
                  <div class="metric-card-content">
                    <span class="metric-icon"><i class="pi pi-calendar-clock" /></span>
                    <div class="min-w-0">
                      <p class="metric-label">Allenamenti diretti</p>
                      <strong>{{ formatNumber(currentMetrics.directWorkouts, 0) }}</strong>
                      <small>
                        {{ formatNumber(weeklyMetrics.directWorkouts, 2) }} / sett.
                      </small>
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

          <section class="charts-grid" aria-label="Grafici muscolari">
            <MuscleWeeklyRateChart :metrics="weeklyMetrics" :has-data="hasTrainingData" :theme="chartTheme" />

            <MuscleSetCompositionChart :raw-sets="currentMetrics.rawSets" :weighted-sets="currentMetrics.weightedSets"
              :theme="chartTheme" />

            <MusclePeriodComparisonChart class="comparison-card" :current="currentMetrics" :previous="previousMetrics"
              :previous-period-label="previousPeriodLabel" :theme="chartTheme" />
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

import MusclePeriodComparisonChart from '../components/MusclePeriodComparisonChart.vue';
import MuscleSetCompositionChart from '../components/MuscleSetCompositionChart.vue';
import MuscleWeeklyRateChart from '../components/MuscleWeeklyRateChart.vue';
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
import { formatKg, formatNumber } from '../utils/formatters';

// types

interface MuscleMetrics {
  volumeLoad: number;
  rawSets: number;
  weightedSets: number;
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
const pageError = ref<string | null>(null);
const analysisError = ref<string | null>(null);

const currentMetrics = ref<MuscleMetrics | null>(null);
const previousMetrics = ref<MuscleMetrics | null>(null);
const equipmentStats = ref<EquipmentStatWithExercises[]>([]);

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

  return `${start.toLocaleDateString('it-IT')} – ${end.toLocaleDateString('it-IT')}`;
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

  return `${previousStart.toLocaleDateString('it-IT')} – ${previousEndInclusive.toLocaleDateString('it-IT')}`;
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

const weeklyMetrics = computed<MuscleMetrics>(() => {
  const weeks = Math.max(1 / 7, (selectedPeriod.value?.days ?? 7) / 7);
  const metrics = currentMetrics.value;

  return {
    volumeLoad: (metrics?.volumeLoad ?? 0) / weeks,
    rawSets: (metrics?.rawSets ?? 0) / weeks,
    weightedSets: (metrics?.weightedSets ?? 0) / weeks,
    directWorkouts: (metrics?.directWorkouts ?? 0) / weeks,
  };
});

// page control
onMounted(async () => {
  chartTheme.value = document.documentElement.classList.contains('p-dark')
    ? 'dark'
    : undefined;

  pageLoading.value = true;
  pageError.value = null;

  try {
    muscles.value = await retrieveMuscles();
    selectedMuscleId.value = muscles.value[0]?.id ?? null;

    if (selectedMuscleId.value != null) {
      await loadAnalysis();
    }
  } catch (error) {
    pageError.value = error instanceof Error
      ? error.message
      : 'Impossibile caricare i muscoli.';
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
  analysisError.value = null;
  currentMetrics.value = null;
  previousMetrics.value = null;
  equipmentStats.value = [];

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
    await loadEquipmentStats(period, muscleId, request);
  } catch (error) {
    if (request === analysisRequest) {
      analysisError.value = error instanceof Error
        ? error.message
        : 'Impossibile caricare l’analisi muscolare.';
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
  const frequency = await muscleFrequencyExposure(
    muscleId,
    startDate,
    endDate,
  );

  return {
    volumeLoad: Number(volume?.muscle_volume ?? 0),
    rawSets: Number(sets?.raw_set_count ?? 0),
    weightedSets: Number(sets?.total_set_exposure ?? 0),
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
  }
}

function createDateRange(days: number): Date[] {
  const end = new Date();
  end.setHours(0, 0, 0, 0);

  const start = new Date(end);
  start.setDate(start.getDate() - (days - 1));

  return [start, end];
}

function toSqlDateTime(date: Date): string {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  const hours = String(date.getHours()).padStart(2, '0');
  const minutes = String(date.getMinutes()).padStart(2, '0');
  const seconds = String(date.getSeconds()).padStart(2, '0');

  return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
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
  margin-top: 0.15rem;
  font-size: 0.75rem;
  color: var(--p-text-muted-color);
  font-variant-numeric: tabular-nums;
}

.charts-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 1rem;
}

.comparison-card {
  grid-column: 1 / -1;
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

  .summary-grid,
  .charts-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .comparison-card {
    grid-column: 1 / -1;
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
  .summary-grid,
  .charts-grid {
    grid-template-columns: 1fr;
  }

  .comparison-card {
    grid-column: auto;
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
