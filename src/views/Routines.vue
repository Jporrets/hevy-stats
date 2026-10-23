<template>
  <main class="routines-page">
    <Toolbar class="routines-toolbar">
      <template #start>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight">Routine</h1>
          <p class="mt-1 text-sm text-muted-color">
            Frequenza, consistenza e andamento delle routine allenate
          </p>
        </div>
      </template>

      <template #end>
        <Tag v-if="selectedRoutineTitle" :value="selectedRoutineTitle" severity="secondary" />
      </template>
    </Toolbar>

    <Card class="filters-card">
      <template #content>
        <div class="routine-filters">
          <div class="filter-field routine-filter">
            <label for="routine-select">Routine</label>
            <Select input-id="routine-select" v-model="selectedRoutineTitle" :options="routineTitles"
              placeholder="Seleziona una routine" filter :loading="pageLoading" class="w-full"
              @change="loadRoutine()" />
          </div>

          <div class="filter-field preset-filter">
            <span>Periodo rapido</span>
            <SelectButton v-model="selectedPreset" :options="periodOptions" option-label="label" option-value="days"
              :allow-empty="false" aria-label="Periodo di analisi" @update:model-value="applyPreset" />
          </div>

          <div class="filter-field date-filter">
            <label for="routine-date-range">Intervallo analizzato</label>
            <DatePicker input-id="routine-date-range" v-model="dateRange" selection-mode="range" date-format="dd/mm/yy"
              :manual-input="false" :max-date="today" show-icon icon-display="input" placeholder="Seleziona le date"
              class="w-full" @update:model-value="onDateRangeChanged()" />
          </div>

          <Button label="Aggiorna" icon="pi pi-refresh" severity="secondary" :loading="routineLoading"
            :disabled="!selectedRoutineTitle" @click="loadRoutine()" />
        </div>
      </template>
    </Card>

    <Message v-if="pageError" severity="error" :closable="false">
      {{ pageError }}
    </Message>

    <template v-if="pageLoading">
      <section class="overview-grid" aria-label="Caricamento routine">
        <Skeleton v-for="index in 4" :key="index" height="3.75rem" />
      </section>
      <section class="charts-grid">
        <Skeleton v-for="index in 2" :key="index" height="25rem" />
      </section>
    </template>

    <Message v-else-if="!routineTitles.length" severity="secondary" icon="pi pi-info-circle" :closable="false">
      Nessuna routine disponibile nello storico degli allenamenti.
    </Message>

    <template v-else>
      <Message v-if="routineError" severity="error" :closable="false">
        <div class="message-actions">
          <span>{{ routineError }}</span>
          <Button label="Riprova" icon="pi pi-refresh" severity="danger" variant="text" size="small"
            @click="loadRoutine()" />
        </div>
      </Message>

      <template v-if="routineLoading && !overview">
        <section class="overview-grid" aria-label="Caricamento analisi routine">
          <Skeleton v-for="index in 4" :key="index" height="3.75rem" />
        </section>
        <section class="charts-grid">
          <Skeleton v-for="index in 2" :key="index" height="25rem" />
        </section>
      </template>

      <template v-else-if="overview">
        <Message v-if="!filteredHistory.length" severity="secondary" icon="pi pi-info-circle" :closable="false">
          La routine non è stata eseguita nell’intervallo selezionato.
        </Message>

        <section aria-labelledby="routine-overview-heading" class="overview-section">
          <div class="overview-header">
            <h2 id="routine-overview-heading" class="overview-title">Riepilogo del periodo</h2>
            <span class="text-xs text-muted-color">{{ periodLabel }}</span>
          </div>

          <div class="overview-grid">
            <Card class="metric-card">
              <template #content>
                <div class="metric-card-content">
                  <span class="metric-icon"><i class="pi pi-history" /></span>
                  <div class="min-w-0">
                    <p class="metric-label">Esecuzioni</p>
                    <strong>{{ periodSummary.workouts }}</strong>
                  </div>
                </div>
              </template>
            </Card>

            <Card class="metric-card">
              <template #content>
                <div class="metric-card-content">
                  <span class="metric-icon"><i class="pi pi-calendar-clock" /></span>
                  <div class="min-w-0">
                    <p class="metric-label">Ultimo completamento</p>
                    <strong>{{ lastPeriodTrained ? formatItalianDateShort(lastPeriodTrained) : '—' }}</strong>
                  </div>
                </div>
              </template>
            </Card>

            <Card class="metric-card">
              <template #content>
                <div class="metric-card-content">
                  <span class="metric-icon"><i class="pi pi-arrows-h" /></span>
                  <div class="min-w-0">
                    <p class="metric-label">Intervallo medio</p>
                    <strong>
                      {{ intervalStats?.average_days_between_workouts != null
                        ? `${intervalStats.average_days_between_workouts.toFixed(1)} giorni`
                        : '—' }}
                    </strong>
                  </div>
                </div>
              </template>
            </Card>

            <Card class="metric-card">
              <template #content>
                <div class="metric-card-content">
                  <span class="metric-icon"><i class="pi pi-chart-bar" /></span>
                  <div class="min-w-0">
                    <p class="metric-label">Intervallo mediano</p>
                    <strong>
                      {{ intervalStats?.median_days_between_workouts != null
                        ? `${intervalStats.median_days_between_workouts.toFixed(1)} giorni`
                        : '—' }}
                    </strong>
                  </div>
                </div>
              </template>
            </Card>
          </div>
        </section>

        <section class="charts-grid" aria-label="Grafici della routine">
          <Card class="chart-card">
            <template #title>Andamento volume</template>
            <template #subtitle>Volume totale sollevato nel tempo</template>
            <template #content>
              <TrendLineChart :trendData="routineTrendData" />
            </template>
          </Card>
          <WorkoutHeatmapChart :heatmap-data="density" title="Quando esegui la routine"
            subtitle="Distribuzione giorno-orario nel periodo selezionato" />
        </section>

        <EquipmentTrainingChart :stats="equipmentStats" />

        <section aria-labelledby="period-summary-heading">
          <div class="section-heading">
            <div>
              <h2 id="period-summary-heading" class="font-semibold">Periodo selezionato</h2>
              <p class="text-sm text-muted-color">{{ periodLabel }}</p>
            </div>
            <Badge :value="filteredHistory.length" severity="secondary" />
          </div>

          <div class="period-grid">
            <div class="period-metric">
              <span>Allenamenti</span>
              <strong>{{ periodSummary.workouts }}</strong>
            </div>
            <div class="period-metric">
              <span>Durata media</span>
              <strong>{{ formatDurationFromSeconds(periodSummary.averageDuration) }}</strong>
            </div>
            <div class="period-metric">
              <span>Volume medio</span>
              <strong>{{ formatKg(periodSummary.averageVolume) }}</strong>
            </div>
            <div class="period-metric">
              <span>Serie medie</span>
              <strong>{{ periodSummary.averageSets.toFixed(1) }}</strong>
            </div>
            <div class="period-metric">
              <span>RPE medio</span>
              <strong>{{ periodSummary.averageRpe != null ? periodSummary.averageRpe.toFixed(1) : '—' }}</strong>
            </div>
          </div>
        </section>

        <Panel header="Esercizi principali">
          <div v-if="mainExercises.length" class="main-exercises">
            <Chip v-for="exercise in mainExercises" :key="exercise" :label="exercise" />
          </div>
          <p v-else class="text-sm text-muted-color">
            Non ci sono ancora esercizi presenti in almeno l’80% delle esecuzioni.
          </p>
        </Panel>

        <Panel header="Sessioni nel periodo">
          <DataTable :value="tableHistory" data-key="id" paginator :rows="10" :rows-per-page-options="[10, 20, 50]"
            size="small" scrollable table-style="min-width: 56rem">
            <Column header="Data" style="min-width: 11rem">
              <template #body="{ data }">
                <div>
                  <strong>{{ formatItalianDateShort(data.start_time) }}</strong>
                  <small class="block text-muted-color">
                    {{ formatItalianTimeRange(data.start_time, data.end_time) }}
                  </small>
                </div>
              </template>
            </Column>

            <Column header="Durata" style="min-width: 8rem">
              <template #body="{ data }">
                <span class="tabular-nums">{{ formatDurationFromSeconds(data.duration_seconds) }}</span>
              </template>
            </Column>

            <Column header="Volume" style="min-width: 9rem">
              <template #body="{ data }">
                <span class="tabular-nums">
                  {{ formatKg(data.volume_load) }}
                </span>
              </template>
            </Column>

            <Column field="total_sets" header="Serie" style="min-width: 6rem" />
            <Column field="total_exercises" header="Esercizi" style="min-width: 7rem" />

            <Column header="Serie / esercizio" style="min-width: 10rem">
              <template #body="{ data }">
                {{ data.average_sets_per_exercise.toFixed(1) }}
              </template>
            </Column>

            <Column header="RPE medio" style="min-width: 8rem">
              <template #body="{ data }">
                {{ data.average_rpe != null ? data.average_rpe.toFixed(1) : '—' }}
              </template>
            </Column>

            <template #empty>
              <div class="py-8 text-center text-sm text-muted-color">
                Nessun allenamento nel periodo selezionato.
              </div>
            </template>
          </DataTable>
        </Panel>

        <Panel header="Come leggere la pagina" toggleable collapsed>
          <div class="analysis-notes">
            <p>
              Gli esercizi principali sono quelli presenti in almeno l’80% delle esecuzioni
              della routine e sono mostrati secondo la loro posizione tipica.
            </p>
            <p>
              Il grafico temporale, gli intervalli e la mappa giorno-orario usano il periodo
              selezionato.
            </p>
            <p>
              Volume e durata sono aggregati dai dati delle singole sessioni; l’RPE medio
              considera soltanto le serie in cui è stato registrato.
            </p>
          </div>
        </Panel>
      </template>
    </template>
  </main>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue';
import {
  formatDurationFromSeconds,
  formatKg,
  formatItalianDateShort,
  formatItalianTimeRange,
} from '../utils/formatters';
import {
  routineGenericHistory,
  routineHourlyDensity,
  routineOverview,
  workoutRoutineIntervalStats,
} from '../repositories/workoutAnalysisRepository.ts';
import {
  equipmentExerciseStats,
  equipmentTrainingStats,
} from '../repositories/equipmentAnalysisRepository.ts';
import { retrieveRoutineTitles } from '../repositories/retrieves.ts';
import TrendLineChart from '../components/TrendLineChart.vue';
import EquipmentTrainingChart from '../components/EquipmentTrainingChart.vue';
import {
  Badge,
  Button,
  Card,
  Chip,
  Column,
  DataTable,
  DatePicker,
  Message,
  Panel,
  Select,
  SelectButton,
  Skeleton,
  Tag,
  Toolbar,
} from 'primevue';
import WorkoutHeatmapChart from '../components/WorkoutHeatmapChart.vue';

// types
interface RoutineOverview {
  times_performed: number;
  last_performed: string;
  main_exercises: string | null;
}

interface RoutineHistoryEntry {
  id: number;
  title: string;
  start_time: string;
  end_time: string;
  duration_seconds: number;
  volume_load: number;
  total_sets: number;
  average_rpe: number | null;
  total_exercises: number;
  average_sets_per_exercise: number;
}

interface DensityCell {
  day_of_week: number;
  time_period: number;
  workout_count: number;
}

interface IntervalStats {
  average_days_between_workouts: number | null;
  median_days_between_workouts: number | null;
}

type EquipmentStatWithExercises = Awaited<ReturnType<typeof equipmentTrainingStats>>[number] & {
  exercises: Awaited<ReturnType<typeof equipmentExerciseStats>>;
};

// constants
const periodOptions = [
  { label: '90 giorni', days: 90 },
  { label: '6 mesi', days: 180 },
  { label: '1 anno', days: 365 },
];

// vars
const today = new Date();
const routineTitles = ref<string[]>([]);
const selectedRoutineTitle = ref<string | null>(null);
const selectedPreset = ref<number | null>(365);
const dateRange = ref<(Date | null)[] | null>(createDateRange(365));

const pageLoading = ref(true);
const routineLoading = ref(false);
const pageError = ref<string | null>(null);
const routineError = ref<string | null>(null);

const overview = ref<RoutineOverview | null>(null);
const history = ref<RoutineHistoryEntry[]>([]);
const density = ref<DensityCell[]>([]);
const intervalStats = ref<IntervalStats | null>(null);
const equipmentStats = ref<EquipmentStatWithExercises[]>([]);

let requestId = 0;
let intervalRequestId = 0;
let densityRequestId = 0;
let equipmentRequestId = 0;

// computed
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
  };
});

const periodLabel = computed(() => {
  const start = dateRange.value?.[0];
  const end = dateRange.value?.[1];

  if (!start || !end) {
    return 'Intervallo non completo';
  }

  return `${start.toLocaleDateString('it-IT')} – ${end.toLocaleDateString('it-IT')}`;
});

const mainExercises = computed(() => {
  return overview.value?.main_exercises
    ?.split(',')
    .map((exercise) => exercise.trim())
    .filter(Boolean) ?? [];
});

const filteredHistory = computed(() => {
  const period = selectedPeriod.value;

  if (!period) {
    return [];
  }

  return history.value.filter((entry) => {
    const date = parseDatabaseDate(entry.start_time);
    return date != null && date >= period.startDate && date < period.endExclusive;
  });
});

const tableHistory = computed(() => [...filteredHistory.value].reverse());

const periodSummary = computed(() => {
  const entries = filteredHistory.value;
  const workouts = entries.length;
  const rpeEntries = entries.filter((entry) => entry.average_rpe != null);

  if (!workouts) {
    return {
      workouts: 0,
      averageDuration: 0,
      averageVolume: 0,
      averageSets: 0,
      averageRpe: null as number | null,
    };
  }

  return {
    workouts,
    averageDuration: entries.reduce((sum, entry) => sum + entry.duration_seconds, 0) / workouts,
    averageVolume: entries.reduce((sum, entry) => sum + entry.volume_load, 0) / workouts,
    averageSets: entries.reduce((sum, entry) => sum + entry.total_sets, 0) / workouts,
    averageRpe: rpeEntries.length
      ? rpeEntries.reduce((sum, entry) => sum + Number(entry.average_rpe), 0) / rpeEntries.length
      : null,
  };
});

const lastPeriodTrained = computed(() => {
  const entries = filteredHistory.value;
  return entries.length ? entries[entries.length - 1].end_time : null;
});

const routineTrendData = computed<{ label: string; value: number }[]>(() => {
  const period = selectedPeriod.value;
  if (!period) return [];

  const { startDate, endExclusive } = period;

  // Use daily buckets for short ranges (≤ 35 days), monthly for longer ones —
  // same heuristic as Home.vue's dashboardService.
  const spanDays = Math.round(
    (endExclusive.getTime() - startDate.getTime()) / (1000 * 60 * 60 * 24),
  );
  const useDaily = spanDays <= 35;

  // filteredHistory is already scoped to the current selectedPeriod
  const entries = filteredHistory.value.map((e) => ({
    date: parseDatabaseDate(e.start_time) as Date,
    volume: e.volume_load,
  }));

  if (useDaily) {
    // One point per calendar day
    const result: { label: string; value: number }[] = [];
    const iter = new Date(startDate);

    while (iter < endExclusive) {
      const dayStart = new Date(iter);
      const dayEnd = new Date(iter);
      dayEnd.setDate(dayEnd.getDate() + 1);

      const value = entries
        .filter((e) => e.date >= dayStart && e.date < dayEnd)
        .reduce((sum, e) => sum + e.volume, 0);

      result.push({
        label: iter.toLocaleDateString('it-IT', { day: 'numeric', month: 'short' }),
        value,
      });

      iter.setDate(iter.getDate() + 1);
    }

    return result;
  }

  // One point per calendar month
  const result: { label: string; value: number }[] = [];
  const iter = new Date(startDate.getFullYear(), startDate.getMonth(), 1);

  while (iter < endExclusive) {
    const monthStart = new Date(iter);
    const monthEnd = new Date(iter.getFullYear(), iter.getMonth() + 1, 1);

    const value = entries
      .filter((e) => e.date >= monthStart && e.date < monthEnd)
      .reduce((sum, e) => sum + e.volume, 0);

    const monthLabel = iter.toLocaleDateString('it-IT', { month: 'long' });
    const label = `${monthLabel.charAt(0).toUpperCase()}${monthLabel.slice(1)} '${iter.toLocaleDateString('it-IT', { year: '2-digit' })}`;
    result.push({ label, value });

    iter.setMonth(iter.getMonth() + 1);
  }

  return result;
});

// page control
onMounted(async () => {
  pageLoading.value = true;
  pageError.value = null;

  try {
    routineTitles.value = await retrieveRoutineTitles();
    selectedRoutineTitle.value = routineTitles.value[0] ?? null;

    if (selectedRoutineTitle.value) {
      await loadRoutine();
    }
  } catch (error) {
    pageError.value = error instanceof Error
      ? error.message
      : 'Impossibile caricare le routine.';
  } finally {
    pageLoading.value = false;
  }
});

async function loadRoutine(): Promise<void> {
  const title = selectedRoutineTitle.value;

  if (!title) {
    return;
  }

  const currentRequest = ++requestId;
  densityRequestId++;
  routineLoading.value = true;
  routineError.value = null;
  overview.value = null;
  history.value = [];
  density.value = [];
  intervalStats.value = null;
  equipmentStats.value = [];

  try {
    const overviewResult = await routineOverview(title);
    const historyResult = await routineGenericHistory(title);
    const densityResult = await routineHourlyDensity(
      title,
      selectedPeriod.value?.startSql,
      selectedPeriod.value?.endSql,
    );

    if (currentRequest !== requestId) {
      return;
    }

    overview.value = overviewResult ?? null;
    history.value = historyResult;
    density.value = densityResult;

    await loadIntervalStats();
    await loadEquipmentStats();
  } catch (error) {
    if (currentRequest === requestId) {
      routineError.value = error instanceof Error
        ? error.message
        : 'Impossibile caricare l’analisi della routine.';
    }
  } finally {
    if (currentRequest === requestId) {
      routineLoading.value = false;
    }
  }
}

async function loadIntervalStats(): Promise<void> {
  const title = selectedRoutineTitle.value;
  const period = selectedPeriod.value;

  if (!title || !period) {
    intervalStats.value = null;
    return;
  }

  const currentRequest = ++intervalRequestId;
  routineError.value = null;

  try {
    const result = await workoutRoutineIntervalStats(
      title,
      period.startSql,
      period.endSql,
    );

    if (currentRequest === intervalRequestId) {
      intervalStats.value = result;
    }
  } catch (error) {
    if (currentRequest === intervalRequestId) {
      intervalStats.value = null;
      routineError.value = error instanceof Error
        ? error.message
        : 'Impossibile calcolare gli intervalli della routine.';
    }
  }
}

async function loadDensity(): Promise<void> {
  const title = selectedRoutineTitle.value;
  const period = selectedPeriod.value;
  const currentRequest = ++densityRequestId;

  if (!title || !period) {
    density.value = [];
    return;
  }

  try {
    const result = await routineHourlyDensity(
      title,
      period.startSql,
      period.endSql,
    );

    if (currentRequest === densityRequestId) {
      density.value = result;
    }
  } catch (error) {
    if (currentRequest === densityRequestId) {
      density.value = [];
      routineError.value = error instanceof Error
        ? error.message
        : 'Impossibile calcolare la distribuzione degli allenamenti.';
    }
  }
}

async function loadEquipmentStats(): Promise<void> {
  const title = selectedRoutineTitle.value;
  const period = selectedPeriod.value;
  const currentRequest = ++equipmentRequestId;

  if (!title || !period) {
    equipmentStats.value = [];
    return;
  }

  try {
    const stats = await equipmentTrainingStats(period.startSql, period.endSql, title);
    const statsWithExercises: EquipmentStatWithExercises[] = [];

    for (const stat of stats) {
      statsWithExercises.push({
        ...stat,
        exercises: await equipmentExerciseStats(period.startSql, period.endSql, stat.equipment, title),
      });
    }

    if (currentRequest === equipmentRequestId) {
      equipmentStats.value = statsWithExercises;
    }
  } catch (error) {
    if (currentRequest === equipmentRequestId) {
      equipmentStats.value = [];
      routineError.value = error instanceof Error
        ? error.message
        : 'Impossibile calcolare la distribuzione dell’attrezzatura.';
    }
  }
}

async function refreshPeriodData(): Promise<void> {
  await loadIntervalStats();
  await loadDensity();
  await loadEquipmentStats();
}

// funcs
function applyPreset(days: number): void {
  dateRange.value = createDateRange(days);
  void refreshPeriodData();
}

function onDateRangeChanged(): void {
  selectedPreset.value = null;

  if (selectedPeriod.value) {
    void refreshPeriodData();
  } else {
    intervalStats.value = null;
    density.value = [];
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

function parseDatabaseDate(value: string): Date | null {
  const parsed = new Date(value.includes('T') ? value : value.replace(' ', 'T'));
  return Number.isNaN(parsed.getTime()) ? null : parsed;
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
.routines-page {
  width: 100%;
  max-width: 88rem;
  margin-inline: auto;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.routines-toolbar :deep(.p-toolbar-end) {
  max-width: 100%;
}

.filters-card :deep(.p-card-content) {
  padding: 0;
}

.routine-filters {
  display: grid;
  grid-template-columns: minmax(14rem, 1.2fr) minmax(18rem, 1.3fr) minmax(16rem, 1fr) auto;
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

.section-heading {
  margin-bottom: 0.65rem;
  display: flex;
  align-items: end;
  justify-content: space-between;
  gap: 1rem;
}

.overview-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 0.75rem;
}

.metric-card,
.chart-card {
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

.metric-label,
.period-metric span {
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

.main-exercises {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
}

.period-grid {
  display: grid;
  grid-template-columns: repeat(5, minmax(0, 1fr));
  gap: 0.75rem;
}

.period-metric {
  min-width: 0;
  padding: 0.85rem 1rem;
  border: 1px solid var(--p-content-border-color);
  border-radius: var(--p-border-radius-lg);
  background: var(--p-content-background);
}

.period-metric strong {
  display: block;
  margin-top: 0.25rem;
  overflow: hidden;
  font-size: 1.05rem;
  font-variant-numeric: tabular-nums;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.charts-grid {
  display: grid;
  grid-template-columns: minmax(0, 1.35fr) minmax(22rem, 0.9fr);
  gap: 1rem;
}

.message-actions {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

.analysis-notes {
  display: grid;
  gap: 0.65rem;
  color: var(--p-text-muted-color);
  font-size: 0.9rem;
  line-height: 1.55;
}

@media (max-width: 1199px) {

  .routine-filters,
  .overview-grid,
  .period-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .routine-filters>.p-button {
    width: 100%;
  }
}

@media (max-width: 899px) {
  .charts-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 639px) {
  .routines-page {
    padding: 0.75rem;
  }

  .routines-toolbar :deep(.p-toolbar-end) {
    display: none;
  }

  .routine-filters,
  .overview-grid,
  .period-grid {
    grid-template-columns: 1fr;
  }

  .preset-filter :deep(.p-selectbutton) {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }

  .message-actions {
    align-items: flex-start;
    flex-direction: column;
  }
}
</style>

