<template>
  <main class="mx-auto flex w-full max-w-7xl flex-col gap-4 p-4 sm:p-6">
    <Toolbar>
      <template #start>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight">Esercizi</h1>
          <p class="mt-1 text-sm text-muted-color">
            Record personali e progressione per esercizio
          </p>
        </div>
      </template>

      <template #end>
        <div class="flex w-full flex-col gap-2 sm:w-auto sm:flex-row">
          <IconField class="w-full sm:w-72">
            <InputIcon class="pi pi-search" />
            <InputText v-model="searchQuery" class="w-full" placeholder="Cerca esercizio..."
              aria-label="Cerca esercizio" />
          </IconField>

          <Select v-model="filterType" :options="typeOptions" option-label="label" option-value="value"
            class="w-full sm:w-56" placeholder="Tutti i tipi" show-clear aria-label="Filtra per tipo di esercizio" />

          <Select v-model="filterMuscle" :options="muscleOptions" class="w-full sm:w-56" placeholder="Tutti i muscoli"
            show-clear aria-label="Filtra per muscolo primario" />
        </div>
      </template>
    </Toolbar>

    <DataTable v-model:selection="selectedExercise" :value="filteredExercises" :loading="isLoading" data-key="id"
      selection-mode="single" row-hover paginator :rows="10" :rows-per-page-options="[10, 25, 50]"
      paginator-template="RowsPerPageDropdown FirstPageLink PrevPageLink CurrentPageReport NextPageLink LastPageLink"
      current-page-report-template="{first}-{last} di {totalRecords}" scrollable table-style="min-width: 48rem"
      @row-select="openExerciseDetails($event.data)">
      <template #header>
        <div class="flex flex-wrap items-center justify-between gap-2">
          <div class="flex items-center gap-2">
            <span class="font-medium">Catalogo esercizi</span>
            <Badge :value="filteredExercises.length" severity="secondary" />
          </div>

          <Button v-if="hasActiveFilters" label="Azzera filtri" icon="pi pi-filter-slash" severity="secondary"
            variant="text" size="small" @click="clearFilters" />
        </div>
      </template>

      <Column field="name" header="Esercizio" frozen style="min-width: 16rem">
        <template #body="{ data }">
          <span class="font-semibold">
            {{ displayExerciseName(data) }}
          </span>
        </template>
      </Column>

      <Column field="exerciseType" header="Tipo" style="min-width: 13rem">
        <template #body="{ data }">
          <Tag v-if="data.exerciseType" :value="formatExerciseType(data.exerciseType)" severity="secondary" />
        </template>
      </Column>

      <Column field="primaryMuscle" header="Muscolo primario" style="min-width: 12rem">
        <template #body="{ data }">
          <span>{{ data.primaryMuscle }}</span>
        </template>
      </Column>

      <Column header="Record" style="min-width: 16rem">
        <template #body="{ data }">
        <!-- The following section renders possible pr types and should follow pr-rules.md directions -->
          <div v-if="data.exerciseType === 'weight_reps' && (data.prWeight != null || data.prVolume != null)" class="record-cell">
            <div v-if="data.prWeight != null" class="record-value">
              <span>Peso</span>
              <strong>{{ formatKg(data.prWeight) }}</strong>
            </div>
            <div v-if="data.prVolume != null" class="record-value">
              <span>Volume set</span>
              <strong>{{ formatKg(data.prVolume) }}</strong>
            </div>
          </div>

          <div v-else-if="(data.exerciseType === 'bodyweight_reps' || data.exerciseType === 'reps_only') && data.prReps != null" class="record-cell">
            <div class="record-value">
              <span>Ripetizioni</span>
              <strong>{{ formatReps(data.prReps) }}</strong>
            </div>
          </div>

          <span v-else class="text-sm text-muted-color">Nessun record</span>
        </template>
      </Column>

      <Column header="e1RM" style="min-width: 8rem">
        <template #body="{ data }">
          <span v-if="data.exerciseType === 'weight_reps' && data.e1rmEpley != null && data.e1rmEpley > 0" class="font-semibold tabular-nums">
            {{ formatKg(data.e1rmEpley) }}
          </span>
          <span v-else class="text-muted-color">—</span>
        </template>
      </Column>

      <Column header="" frozen align-frozen="right" style="width: 4rem">
        <template #body="{ data }">
          <Button icon="pi pi-chart-line" rounded variant="text" aria-label="Apri dettagli esercizio"
            @click.stop="openExerciseDetails(data)" />
        </template>
      </Column>

      <template #empty>
        <div class="flex flex-col items-center gap-3 py-12 text-center">
          <i class="pi pi-search text-3xl text-muted-color" aria-hidden="true" />
          <div>
            <p class="font-medium">Nessun esercizio trovato</p>
            <p class="mt-1 text-sm text-muted-color">
              Modifica la ricerca o rimuovi il filtro muscolare.
            </p>
          </div>
          <Button v-if="hasActiveFilters" label="Azzera filtri" icon="pi pi-filter-slash" severity="secondary"
            @click="clearFilters" />
        </div>
      </template>
    </DataTable>

    <Drawer v-model:visible="detailsVisible" position="right" class="!w-full md:!w-[44rem] xl:!w-[56rem]" block-scroll
      @hide="onDetailsClosed">
      <template #header>
        <h2 v-if="selectedExercise" class="truncate pr-2 text-xl font-semibold">
          {{ displayExerciseName(selectedExercise) }}
        </h2>
      </template>

      <Tabs v-if="selectedExercise" value="overview">
        <TabList>
          <Tab value="overview">Panoramica</Tab>
          <Tab
            v-if="selectedExercise.exerciseType !== 'duration' && selectedExercise.exerciseType !== 'distance_duration' && selectedExercise.exerciseType !== 'floors_duration' && selectedExercise.exerciseType !== 'steps_duration' && (selectedExercise.exerciseType !== 'reps_only' || selectedExercise.hundredPercentBodyweightExercise)"
            value="progression">Progressione</Tab>
          <Tab v-if="selectedExercise.exerciseType === 'weight_reps' && selectedExercise.prWeight != null" value="reps">Miglior set per reps</Tab>
        </TabList>

        <TabPanels>
          <TabPanel value="overview">
            <div class="flex flex-col gap-5 pt-2">
              <Panel header="Dettagli esercizio">
                <div class="grid gap-5"
                  :class="selectedExercise.thumbnail ? 'md:grid-cols-[minmax(0,1fr)_15rem]' : 'md:grid-cols-1'">
                  <dl class="exercise-details">
                    <div class="detail-row">
                      <dt>Tipo di esercizio</dt>
                      <dd>
                        <Tag v-if="selectedExercise.exerciseType" :value="formatExerciseType(selectedExercise.exerciseType)" severity="secondary" />
                        <span v-else>—</span>
                      </dd>
                    </div>

                    <div class="detail-row">
                      <dt>Muscolo primario</dt>
                      <dd>{{ selectedExercise.primaryMuscle }}</dd>
                    </div>

                    <div v-if="selectedExercise.equipment" class="detail-row">
                      <dt>Attrezzatura</dt>
                      <dd>{{ formatEquipment(selectedExercise.equipment) }}</dd>
                    </div>

                    <div v-if="selectedExercise.hundredPercentBodyweightExercise" class="detail-row">
                      <dt>Carico corpo libero</dt>
                      <dd>
                        <Tag value="100% peso corporeo" severity="info" />
                      </dd>
                    </div>

                    <div class="detail-row detail-row-stacked">
                      <dt>Muscoli secondari</dt>
                      <dd v-if="selectedExercise.secondaryMuscles.length" class="flex flex-wrap gap-2">
                        <Chip v-for="muscle in selectedExercise.secondaryMuscles" :key="muscle" :label="muscle" />
                      </dd>
                      <dd v-else class="text-muted-color">Nessuno</dd>
                    </div>
                  </dl>

                  <Image v-if="selectedExercise.thumbnail" :src="selectedExercise.thumbnail"
                    :alt="`Thumbnail di ${displayExerciseName(selectedExercise)}`" preview
                    image-class="max-h-56 w-full rounded-lg object-cover" />
                </div>
              </Panel>

              <section aria-labelledby="personal-records-heading">
                <div class="mb-3 flex flex-wrap items-end justify-between gap-2">
                  <div>
                    <h3 id="personal-records-heading" class="font-semibold">Record personali</h3>
                    <p class="mt-1 text-sm text-muted-color">
                      <template v-if="selectedExercise.exerciseType === 'weight_reps'">
                        Migliori prestazioni con carico esterno
                      </template>
                      <template v-else-if="selectedExercise.exerciseType === 'bodyweight_reps' || selectedExercise.exerciseType === 'reps_only'">
                        Migliore prestazione a ripetizioni
                      </template>
                      <template v-else>
                        Nessun record previsto per gli esercizi di tipo {{ formatExerciseType(selectedExercise.exerciseType) }}
                      </template>
                    </p>
                  </div>
                </div>

                <div v-if="selectedExercise.exerciseType === 'weight_reps'"
                  class="grid grid-cols-1 gap-3 sm:grid-cols-2">
                  <Card v-if="selectedExercise.prWeight != null">
                    <template #content>
                      <div class="stat-card-content">
                        <i class="pi pi-trophy" aria-hidden="true" />
                        <div>
                          <p class="text-sm text-muted-color">Peso massimo</p>
                          <p class="mt-1 text-xl font-semibold tabular-nums">
                            {{ formatKg(selectedExercise.prWeight) }}
                          </p>
                        </div>
                      </div>
                    </template>
                  </Card>

                  <Card v-if="selectedExercise.prVolume != null">
                    <template #content>
                      <div class="stat-card-content">
                        <i class="pi pi-chart-bar" aria-hidden="true" />
                        <div>
                          <p class="text-sm text-muted-color">Volume massimo in un set</p>
                          <p class="mt-1 text-xl font-semibold tabular-nums">
                            {{ formatKg(selectedExercise.prVolume) }}
                          </p>
                        </div>
                      </div>
                    </template>
                  </Card>

                  <Card v-if="selectedExercise.prWeight == null && selectedExercise.prVolume == null" class="col-span-full">
                    <template #content>
                      <div class="empty-state-card">
                        <i class="pi pi-minus-circle" aria-hidden="true" />
                        <div>
                          <p class="font-medium">Nessun record registrato</p>
                          <p class="mt-1 text-sm text-muted-color">
                            I record appariranno quando saranno disponibili set compatibili.
                          </p>
                        </div>
                      </div>
                    </template>
                  </Card>
                </div>

                <div v-else-if="selectedExercise.exerciseType === 'bodyweight_reps' || selectedExercise.exerciseType === 'reps_only'">
                  <Card v-if="selectedExercise.prReps != null">
                    <template #content>
                      <div class="stat-card-content">
                        <i class="pi pi-repeat" aria-hidden="true" />
                        <div>
                          <p class="text-sm text-muted-color">Ripetizioni massime</p>
                          <p class="mt-1 text-xl font-semibold tabular-nums">
                            {{ formatReps(selectedExercise.prReps) }}
                          </p>
                        </div>
                      </div>
                    </template>
                  </Card>
                  <Card v-else>
                    <template #content>
                      <div class="empty-state-card">
                        <i class="pi pi-minus-circle" aria-hidden="true" />
                        <div>
                          <p class="font-medium">Nessun record registrato</p>
                          <p class="mt-1 text-sm text-muted-color">
                            I record a ripetizioni appariranno quando saranno disponibili serie eseguite.
                          </p>
                        </div>
                      </div>
                    </template>
                  </Card>
                </div>

                <Card v-else>
                  <template #content>
                    <div class="empty-state-card">
                      <i class="pi pi-info-circle" aria-hidden="true" />
                      <div>
                        <p class="font-medium">Metrica record non prevista</p>
                        <p class="mt-1 text-sm text-muted-color">
                          Gli esercizi di tipo "{{ formatExerciseType(selectedExercise.exerciseType) }}" non prevedono record personali in questa versione.
                        </p>
                      </div>
                    </div>
                  </template>
                </Card>
              </section>

              <template
                v-if="selectedExercise.exerciseType === 'weight_reps' && ((selectedExercise.e1rmEpley != null && selectedExercise.e1rmEpley > 0) || (selectedExercise.e1rmBrzycki != null && selectedExercise.e1rmBrzycki > 0) || (selectedExercise.e1rmLombardi != null && selectedExercise.e1rmLombardi > 0) || (selectedExercise.e1rmRpe != null && selectedExercise.e1rmRpe > 0))">
                <Divider />

                <section aria-labelledby="estimated-one-rep-max-heading">
                  <div class="mb-3">
                    <h3 id="estimated-one-rep-max-heading" class="font-semibold">
                      1RM stimato
                    </h3>
                    <p class="mt-1 text-sm text-muted-color">
                      Stime disponibili per esercizi con set pesati compatibili.
                    </p>
                  </div>

                  <Card>
                    <template #content>
                      <dl class="grid grid-cols-1 gap-4 sm:grid-cols-2">
                        <div class="metric-row">
                          <dt>Epley</dt>
                          <dd>{{ selectedExercise.e1rmEpley != null && selectedExercise.e1rmEpley > 0
                            ? formatKg(selectedExercise.e1rmEpley) : '—' }}</dd>
                        </div>
                        <div class="metric-row">
                          <dt>Brzycki</dt>
                          <dd>{{ selectedExercise.e1rmBrzycki != null && selectedExercise.e1rmBrzycki > 0
                            ? formatKg(selectedExercise.e1rmBrzycki) : '—' }}</dd>
                        </div>
                        <div class="metric-row">
                          <dt>Lombardi</dt>
                          <dd>{{ selectedExercise.e1rmLombardi != null && selectedExercise.e1rmLombardi > 0
                            ? formatKg(selectedExercise.e1rmLombardi) : '—' }}</dd>
                        </div>
                        <div class="metric-row">
                          <dt>RPE</dt>
                          <dd>{{ selectedExercise.e1rmRpe != null && selectedExercise.e1rmRpe > 0
                            ? formatKg(selectedExercise.e1rmRpe) : '—' }}</dd>
                        </div>
                      </dl>
                    </template>
                  </Card>
                </section>
              </template>
            </div>
          </TabPanel>

          <TabPanel
            v-if="selectedExercise.exerciseType !== 'duration' && selectedExercise.exerciseType !== 'distance_duration' && selectedExercise.exerciseType !== 'floors_duration' && selectedExercise.exerciseType !== 'steps_duration' && (selectedExercise.exerciseType !== 'reps_only' || selectedExercise.hundredPercentBodyweightExercise)"
            value="progression">
            <div class="pt-2 flex flex-col gap-4">
              <div class="mb-2">
                <h3 class="font-semibold">Storico performance</h3>
                <p class="mt-1 text-sm text-muted-color">
                  <template v-if="selectedExercise.exerciseType === 'weight_reps'">
                    Andamento nel tempo per peso massimo, e1RM e volume di sessione.
                  </template>
                  <template v-else>
                    Andamento nel tempo per volume di sessione.
                  </template>
                </p>
              </div>

              <div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3">
                <SelectButton v-model="progressionMetric" :options="availableMetricOptions" optionLabel="label"
                  optionValue="value" aria-labelledby="metric-selection" />
                <SelectButton v-model="progressionTimeframe" :options="timeframeOptions" optionLabel="label"
                  optionValue="value" aria-labelledby="timeframe-selection" />
              </div>

              <Card>
                <template #content>
                  <div class="relative min-h-[300px]">
                    <div v-if="isProgressionLoading"
                      class="absolute inset-0 z-10 flex items-center justify-center bg-surface-0/70 dark:bg-surface-900/70">
                      <ProgressSpinner class="w-8 h-8" strokeWidth="4" />
                    </div>
                    <ExerciseProgressionChart :data="progressionData" :metric="progressionMetric" />
                  </div>
                </template>
              </Card>
            </div>
          </TabPanel>

          <TabPanel v-if="selectedExercise.exerciseType === 'weight_reps' && selectedExercise.prWeight != null" value="reps">
            <div class="pt-2">
              <div class="mb-4">
                <h3 class="font-semibold">Miglior peso per numero di ripetizioni</h3>
                <p class="mt-1 text-sm text-muted-color">
                  Miglior peso registrato per ciascun numero di ripetizioni.
                </p>
              </div>

              <Card>
                <template #content>
                  <BestSetForRepsChart :exercise-id="selectedExercise.id" />
                </template>
              </Card>
            </div>
          </TabPanel>
        </TabPanels>
      </Tabs>
    </Drawer>
  </main>
</template>


<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue';
import BestSetForRepsChart from '../components/BestSetForRepsChart.vue';
import ExerciseProgressionChart from '../components/ExerciseProgressionChart.vue';
import { retrieveEnrichedExercises } from '../repositories/retrieves.ts';
import type { EnrichedExercises } from '../types/frontendTypes.ts';
import type { ExerciseType } from '../types/dbTypes.ts';
import { formatKg, formatReps, formatEquipment, formatExerciseType } from '../utils/formatters.ts';

import {
  Badge, Button, Card, Chip, Column, DataTable, Divider, Drawer, IconField, Image, InputIcon, InputText, Panel, ProgressSpinner, Select, SelectButton, Tab, TabList, TabPanels, TabPanel, Tabs, Tag, Toolbar
} from 'primevue';
import { e1rm, prsUntil, maxWeightExercise, volumeLoadExercise } from '../repositories/strenghtAnalysisRepository.ts';
import { getExerciseWorkoutDates } from '../repositories/genericDataRepository.ts';
import useAppToast from '../services/toastService.ts';


/**
 * UI-only shape. The page still retrieves EnrichedExercises; populate the
 * optional statistics with the existing PR/e1RM transformations in your script.
 */
type ExerciseRow = EnrichedExercises &
  Partial<{
    prWeight: number | null;
    prReps: number | null;
    prVolume: number | null;
    e1rmEpley: number | null;
    e1rmBrzycki: number | null;
    e1rmLombardi: number | null;
    e1rmRpe: number | null;
  }>;

// Vars

const searchQuery = ref('');
const filterMuscle = ref<string | null>(null);
const filterType = ref<ExerciseType | null>(null);
const selectedExercise = ref<ExerciseRow | null>(null);
const detailsVisible = ref(false);
const isLoading = ref(false); // should it be true at init?
const exercises = ref<EnrichedExercises[]>([]); // Raw Exercises Data, no stats present yet.

const muscleOptions = computed(() =>
  [...new Set(exercises.value.map((exercise) => exercise.primaryMuscle))].sort((a, b) =>
    a.localeCompare(b, 'it'),
  ),
);
const typeOptions = computed(() => {
  const types = [...new Set(exercises.value.map((exercise) => exercise.exerciseType))];
  return types
    .map((type) => ({
      label: formatExerciseType(type),
      value: type,
    }))
    .sort((a, b) => a.label.localeCompare(b.label, 'it'));
});
const exerciseRows = ref<ExerciseRow[]>([]);
type PerformanceRecord = {
  workout_date: string;
  max_weight: number | null;
  session_volume: number | null;
  e1rm_epley: number | null;
};
const progressionMetric = ref('max_weight');
const availableMetricOptions = computed(() => {
  if (selectedExercise.value?.exerciseType === 'weight_reps') {
    return [
      { label: 'Peso Max', value: 'max_weight' },
      { label: 'e1RM (Epley)', value: 'e1rm_epley' },
      { label: 'Volume', value: 'session_volume' },
    ];
  }
  return [
    { label: 'Volume', value: 'session_volume' },
  ];
});

watch(selectedExercise, (newEx) => {
  if (newEx && newEx.exerciseType !== 'weight_reps') {
    progressionMetric.value = 'session_volume';
  } else if (newEx && progressionMetric.value === 'session_volume' && !availableMetricOptions.value.some((o) => o.value === progressionMetric.value)) {
    progressionMetric.value = 'max_weight';
  }
});
const progressionTimeframe = ref('3m');
const timeframeOptions = [
  { label: 'Questo mese', value: '1m' },
  { label: '3m', value: '3m' },
  { label: '6m', value: '6m' },
  { label: '1a', value: '1y' },
  { label: 'Tutto', value: 'all' }
];
const progressionData = ref<PerformanceRecord[]>([]);
const isProgressionLoading = ref(false);
const { showCustomToast } = useAppToast();

// onMounted

onMounted(async () => {
  isLoading.value = true;

  try {
    exercises.value = await retrieveEnrichedExercises();
    await computeExerciseData();
  } catch (error) {
    console.error('Error loading exercises:', error);
    showCustomToast('Errore di caricamento', 'Impossibile caricare gli esercizi.', 'error');
  } finally {
    isLoading.value = false;
  }
});

// Scripts

async function computeExerciseData() {
  // Get all ids present
  const exerciseIds = exercises.value.map((e) => e.id);

  //
  const e1rms = await e1rm(exerciseIds);
  const prs = await prsUntil(exerciseIds);

  // Map the data to a new array of ExerciseRow objects
  exerciseRows.value = exercises.value.map((exercise) => {
    const e1rmData = e1rms.find((e) => e.exercise_id === exercise.id);

    const prWeight = prs.find(
      (p) => p.exercise_id === exercise.id && p.pr_type === "weight"
    );

    const prReps = prs.find(
      (p) => p.exercise_id === exercise.id && p.pr_type === "reps"
    );

    const prVolume = prs.find(
      (p) => p.exercise_id === exercise.id && p.pr_type === "volume"
    );

    return {
      ...exercise,
      prWeight: prWeight?.pr_value ?? null,
      prReps: prReps?.pr_value ?? null,
      prVolume: prVolume?.pr_value ?? null,
      e1rmEpley: e1rmData?.e1RMepley ?? null,
      e1rmBrzycki: e1rmData?.e1RMbrzycki ?? null,
      e1rmLombardi: e1rmData?.e1RMlombardi ?? null,
      e1rmRpe: e1rmData?.e1RMrpe ?? null,
    };
  });
}



// Functions & Vars for page control

const filteredExercises = computed(() => {
  const query = searchQuery.value.trim().toLocaleLowerCase('it');

  return exerciseRows.value.filter((exercise) => {
    const visibleName = displayExerciseName(exercise).toLocaleLowerCase('it');
    const matchesQuery = !query || visibleName.includes(query);
    const matchesMuscle = !filterMuscle.value || exercise.primaryMuscle === filterMuscle.value;
    const matchesType = !filterType.value || exercise.exerciseType === filterType.value;

    return matchesQuery && matchesMuscle && matchesType;
  });
});

const hasActiveFilters = computed(
  () => searchQuery.value.trim().length > 0 || filterMuscle.value !== null || filterType.value !== null,
);

function displayExerciseName(exercise: EnrichedExercises) {
  return exercise.currentAlias?.trim() || exercise.name;
}

function openExerciseDetails(exercise: ExerciseRow) {
  selectedExercise.value = exercise;
  detailsVisible.value = true;
}

function onDetailsClosed() {
  selectedExercise.value = null;
}

function clearFilters() {
  searchQuery.value = '';
  filterMuscle.value = null;
  filterType.value = null;
}

// Progression Data Fetching
async function fetchProgressionData() {
  const ex = selectedExercise.value;
  if (
    !ex ||
    ex.exerciseType === 'duration' ||
    ex.exerciseType === 'distance_duration' ||
    ex.exerciseType === 'floors_duration' ||
    ex.exerciseType === 'steps_duration' ||
    (ex.exerciseType === 'reps_only' && !ex.hundredPercentBodyweightExercise)
  ) {
    progressionData.value = [];
    return;
  }

  isProgressionLoading.value = true;
  try {
    const exerciseId = ex.id;
    let startDateStr = '1970-01-01 00:00:00';

    const now = new Date();
    if (progressionTimeframe.value !== 'all') {
      const d = new Date(now);
      d.setHours(0, 0, 0, 0);
      if (progressionTimeframe.value === '1m') {
        d.setDate(1);
      } else if (progressionTimeframe.value === '3m') {
        d.setMonth(d.getMonth() - 3);
      } else if (progressionTimeframe.value === '6m') {
        d.setMonth(d.getMonth() - 6);
      } else if (progressionTimeframe.value === '1y') {
        d.setFullYear(d.getFullYear() - 1);
      }

      const pad = (n: number) => n.toString().padStart(2, '0');
      startDateStr = `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`;
    }

    const dates = await getExerciseWorkoutDates(exerciseId, startDateStr);
    const newData: PerformanceRecord[] = [];

    for (const date of dates) {
      const e1rmResult = await e1rm([exerciseId], date);
      const e1rmValue = e1rmResult[0]?.e1RMepley || null;

      const startBound = `${date} 00:00:00`;
      const dDate = new Date(date);
      dDate.setDate(dDate.getDate() + 1);
      const pad = (n: number) => n.toString().padStart(2, '0');
      const nextDate = `${dDate.getFullYear()}-${pad(dDate.getMonth() + 1)}-${pad(dDate.getDate())}`;
      const endBound = `${nextDate} 00:00:00`;

      const maxWResult = await maxWeightExercise([exerciseId], startBound, endBound);
      const maxWValue = maxWResult[0]?.max_weight ?? null;

      const volResult = await volumeLoadExercise([exerciseId], startBound, endBound);
      const volValue = volResult[0]?.total_volume_load ?? null;

      newData.push({
        workout_date: date,
        max_weight: maxWValue,
        session_volume: volValue,
        e1rm_epley: e1rmValue
      });
    }

    progressionData.value = newData;
  } catch (error) {
    console.error('Error fetching exercise progression data:', error);
    showCustomToast('Errore di caricamento', 'Impossibile caricare la progressione dell’esercizio.', 'error');
  } finally {
    isProgressionLoading.value = false;
  }
}

watch([selectedExercise, progressionTimeframe], () => {
  if (selectedExercise.value && detailsVisible.value) {
    fetchProgressionData();
  }
}, { immediate: true });

</script>

<style scoped>
:deep(.p-datatable-tbody > tr) {
  cursor: pointer;
}

.record-cell {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem 1.5rem;
}

.record-value {
  display: flex;
  min-width: 5.5rem;
  flex-direction: column;
  gap: 0.125rem;
}

.record-value span {
  color: var(--p-text-muted-color);
  font-size: 0.75rem;
}

.record-value strong {
  font-variant-numeric: tabular-nums;
}

.exercise-details {
  display: flex;
  min-width: 0;
  flex-direction: column;
  gap: 1rem;
}

.detail-row {
  display: grid;
  grid-template-columns: minmax(8rem, 0.8fr) minmax(0, 1.2fr);
  align-items: start;
  gap: 1rem;
}

.detail-row dt,
.metric-row dt {
  color: var(--p-text-muted-color);
}

.detail-row dd,
.metric-row dd {
  font-weight: 600;
}

.detail-row-stacked {
  grid-template-columns: 1fr;
  gap: 0.5rem;
}

.stat-card-content,
.empty-state-card {
  display: flex;
  align-items: flex-start;
  gap: 0.75rem;
}

.stat-card-content>i {
  margin-top: 0.25rem;
  color: var(--p-primary-color);
}

.empty-state-card>i {
  margin-top: 0.25rem;
  color: var(--p-text-muted-color);
}

.metric-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

.metric-row dd {
  font-variant-numeric: tabular-nums;
}
</style>
