<template>
  <main class="history-page">
    <Toolbar class="history-toolbar">
      <template #start>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight">Cronologia</h1>
          <p class="mt-1 text-sm text-muted-color">
            Allenamenti completati, volume ed esercizi eseguiti
          </p>
        </div>
      </template>

      <template #end>
        <div class="history-filters">
          <Button icon="pi pi-refresh" severity="secondary" variant="text" :loading="isLoading || isLoadingMore"
            aria-label="Aggiorna cronologia" title="Aggiorna cronologia" @click="reloadHistory" />

          <IconField class="w-full sm:w-72">
            <InputIcon class="pi pi-search" />
            <InputText v-model="searchQuery" class="w-full" placeholder="Cerca allenamento o esercizio..."
              aria-label="Cerca nella cronologia" />
          </IconField>

          <DatePicker v-model="dateRange" class="w-full sm:w-72" selection-mode="range" date-format="dd/mm/yy"
            :manual-input="false" show-icon icon-display="input" placeholder="Intervallo date"
            aria-label="Filtra per intervallo di date" />
        </div>
      </template>
    </Toolbar>

    <section aria-labelledby="workout-history-heading">
      <div class="history-list-heading">
        <div class="flex min-w-0 items-center gap-2">
          <h2 id="workout-history-heading" class="font-semibold">
            Allenamenti
          </h2>
          <Badge :value="filteredWorkouts.length" severity="secondary" />
          <span class="hidden text-sm text-muted-color sm:inline">
            caricati dal più recente
          </span>
        </div>

        <Button v-if="hasActiveFilters" label="Azzera filtri" icon="pi pi-filter-slash" severity="secondary"
          variant="text" size="small" @click="clearFilters" />
      </div>

      <Message v-if="historyError" severity="error" :closable="false" class="mb-3">
        <div class="history-error-content">
          <span>{{ historyError }}</span>
          <Button label="Riprova" icon="pi pi-refresh" severity="danger" variant="text" size="small"
            @click="retryHistoryLoad" />
        </div>
      </Message>

      <div v-if="isLoading" class="history-loading-list" aria-label="Caricamento cronologia">
        <Card v-for="index in 5" :key="index" class="history-loading-card">
          <template #content>
            <div class="flex h-full flex-col justify-between gap-4">
              <div class="space-y-3">
                <Skeleton width="11rem" height="0.85rem" />
                <Skeleton width="min(24rem, 80%)" height="1.4rem" />
              </div>

              <div class="grid grid-cols-3 gap-3">
                <Skeleton v-for="metric in 3" :key="metric" height="3.25rem" />
              </div>

              <div class="flex gap-2">
                <Skeleton width="8rem" height="1.75rem" border-radius="999px" />
                <Skeleton width="9rem" height="1.75rem" border-radius="999px" />
              </div>
            </div>
          </template>
        </Card>
      </div>

      <VirtualScroller v-else-if="filteredWorkouts.length" :items="filteredWorkouts" :item-size="204" :delay="120"
        class="history-scroller" role="list" aria-label="Elenco degli allenamenti passati"
        @scroll-index-change="onScrollIndexChange">
        <template #item="{ item }">
          <div :key="item.id" class="history-scroller-item" role="listitem">
            <Card class="history-workout-card" role="button" tabindex="0"
              :aria-label="`Apri i dettagli di ${item.title}, ${formatItalianDateShort(item.startTime)}`"
              @click="openWorkoutDetails(item)" @keydown.enter="openWorkoutDetails(item)"
              @keydown.space.prevent="openWorkoutDetails(item)">
              <template #content>
                <div class="workout-card-content">
                  <header class="flex items-start justify-between gap-4">
                    <div class="min-w-0">
                      <p class="workout-date">
                        <i class="pi pi-calendar" aria-hidden="true" />
                        <span>{{ formatItalianDateShort(item.startTime) }}</span>
                        <span aria-hidden="true">·</span>
                        <span>{{ formatItalianTimeRange(item.startTime, item.endTime) }}</span>
                      </p>

                      <h3 class="mt-2 line-clamp-2 text-lg font-semibold leading-tight">
                        {{ item.title }}
                      </h3>
                    </div>

                    <i class="pi pi-chevron-right mt-1 text-muted-color" aria-hidden="true" />
                  </header>

                  <dl class="workout-metrics">
                    <div class="workout-metric">
                      <dt>Durata</dt>
                      <dd>{{ formatDuration(item.startTime, item.endTime) }}</dd>
                    </div>

                    <div class="workout-metric">
                      <dt>Serie</dt>
                      <dd>{{ item.totalSets }}</dd>
                    </div>

                    <div v-if="item.volumeLoad > 0" class="workout-metric">
                      <dt>Volume</dt>
                      <dd>{{ item.volumeLoad }} kg</dd>
                    </div>

                    <div v-else class="workout-metric">
                      <dt>Esercizi</dt>
                      <dd>{{ item.workoutExercisesIds.length }}</dd>
                    </div>
                  </dl>

                  <div class="workout-focus">
                    <span class="shrink-0 text-xs font-medium uppercase tracking-wide text-muted-color">
                      Esercizi
                    </span>

                    <div v-if="item.workoutExercisesNames.length" class="flex min-w-0 gap-2 overflow-hidden">
                      <Chip v-for="(exerciseName, exerciseIndex) in item.workoutExercisesNames.slice(0, 3)"
                        :key="`${item.id}-${exerciseIndex}`" :label="exerciseName" class="shrink-0" />
                      <Tag v-if="item.workoutExercisesNames.length > 3"
                        :value="`+${item.workoutExercisesNames.length - 3}`" severity="secondary" class="shrink-0" />
                    </div>

                    <span v-else class="truncate text-sm text-muted-color">
                      Nessun esercizio registrato
                    </span>
                  </div>
                </div>
              </template>
            </Card>
          </div>
        </template>
      </VirtualScroller>

      <Card v-else class="history-empty-card">
        <template #content>
          <div class="flex flex-col items-center gap-3 py-12 text-center">
            <i class="pi pi-history text-3xl text-muted-color" aria-hidden="true" />
            <div>
              <p class="font-medium">
                {{ hasActiveFilters ? 'Nessun allenamento trovato tra quelli caricati' : 'Nessun allenamento registrato'
                }}
              </p>
              <p class="mt-1 text-sm text-muted-color">
                {{
                  hasActiveFilters
                    ? 'Modifica i filtri oppure carica altri allenamenti più vecchi.'
                    : 'Gli allenamenti completati compariranno qui.'
                }}
              </p>
            </div>

            <div class="history-empty-actions">
              <Button v-if="hasActiveFilters" label="Azzera filtri" icon="pi pi-filter-slash" severity="secondary"
                @click="clearFilters" />
              <Button v-if="hasMore" label="Carica altri allenamenti" icon="pi pi-arrow-down" severity="secondary"
                variant="outlined" :loading="isLoadingMore" @click="loadMoreWorkouts" />
            </div>
          </div>
        </template>
      </Card>

      <div v-if="!isLoading && filteredWorkouts.length && (hasMore || isLoadingMore)" class="history-pagination-status">
        <Button label="Carica altri allenamenti" icon="pi pi-arrow-down" severity="secondary" variant="text"
          :loading="isLoadingMore" @click="loadMoreWorkouts" />
      </div>

      <p v-else-if="!isLoading && enrichedWorkouts.length && !hasMore" class="history-end-marker">
        Hai raggiunto l’inizio della cronologia.
      </p>
    </section>

    <Drawer v-model:visible="detailsVisible" position="right" class="!w-full lg:!w-[52rem] xl:!w-[64rem]" block-scroll
      @hide="onDetailsClosed">
      <template #header>
        <div v-if="selectedWorkout" class="min-w-0 pr-2">
          <h2 class="truncate text-xl font-semibold">
            {{ selectedWorkout.title }}
          </h2>
          <p class="mt-1 flex flex-wrap items-center gap-x-2 text-sm text-muted-color">
            <span>{{ formatItalianDateLong(selectedWorkout.startTime) }}</span>
            <span aria-hidden="true">·</span>
            <span>{{ formatItalianTimeRange(selectedWorkout.startTime, selectedWorkout.endTime) }}</span>
          </p>
        </div>
      </template>

      <div v-if="detailsLoading" class="flex flex-col gap-5" aria-label="Caricamento dettagli allenamento">
        <div class="grid grid-cols-2 gap-3 sm:grid-cols-3">
          <Skeleton v-for="index in 3" :key="index" height="6.5rem" />
        </div>
        <Skeleton height="9rem" />
        <Skeleton v-for="index in 3" :key="`exercise-${index}`" height="4.5rem" />
      </div>

      <Message v-else-if="detailsError" severity="error" :closable="false">
        <div class="history-error-content">
          <span>{{ detailsError }}</span>
          <Button label="Riprova" icon="pi pi-refresh" severity="danger" variant="text" size="small"
            @click="retrySelectedWorkoutDetails" />
        </div>
      </Message>

      <div v-else-if="selectedWorkoutDetails" class="workout-details">
        <section aria-labelledby="workout-summary-heading">
          <h3 id="workout-summary-heading" class="sr-only">Riepilogo allenamento</h3>

          <div class="summary-card-grid">
            <Card>
              <template #content>
                <div class="summary-card-content">
                  <i class="pi pi-clock" aria-hidden="true" />
                  <div>
                    <p>Durata</p>
                    <strong>
                      {{ formatDuration(selectedWorkoutDetails.startTime, selectedWorkoutDetails.endTime) }}
                    </strong>
                  </div>
                </div>
              </template>
            </Card>

            <Card>
              <template #content>
                <div class="summary-card-content">
                  <i class="pi pi-list-check" aria-hidden="true" />
                  <div>
                    <p>Serie totali</p>
                    <strong>{{ selectedWorkoutDetails.totalSets }}</strong>
                  </div>
                </div>
              </template>
            </Card>

            <Card v-if="selectedWorkoutDetails.volumeLoad > 0">
              <template #content>
                <div class="summary-card-content">
                  <i class="pi pi-chart-bar" aria-hidden="true" />
                  <div>
                    <p>Volume</p>
                    <strong>{{ selectedWorkoutDetails.volumeLoad }} kg</strong>
                  </div>
                </div>
              </template>
            </Card>
          </div>
        </section>

        <Message v-if="selectedWorkoutDetails.description" severity="secondary" icon="pi pi-align-left"
          :closable="false">
          {{ selectedWorkoutDetails.description }}
        </Message>

        <Panel header="Distribuzione muscolare">
          <div v-if="muscleDistributionEntries(selectedWorkoutDetails.muscleDistribution).length"
            class="muscle-distribution">
            <div v-for="muscle in muscleDistributionEntries(selectedWorkoutDetails.muscleDistribution)"
              :key="muscle.name" class="muscle-distribution-row">
              <div class="flex items-center justify-between gap-4 text-sm">
                <span class="truncate font-medium">{{ muscle.name }}</span>
                <span class="shrink-0 tabular-nums text-muted-color">
                  {{ muscle.percentage }}%
                </span>
              </div>
              <ProgressBar :value="muscle.percentage" :show-value="false" />
            </div>
          </div>

          <p v-else class="text-sm text-muted-color">
            Nessuna distribuzione muscolare disponibile.
          </p>
        </Panel>

        <Divider />

        <section aria-labelledby="workout-exercises-heading">
          <div class="mb-3 flex items-center gap-2">
            <h3 id="workout-exercises-heading" class="font-semibold">Esercizi</h3>
            <Badge :value="selectedWorkoutDetails.exercises.length" severity="secondary" />
          </div>

          <Accordion v-if="selectedWorkoutDetails.exercises.length" value="0">
            <AccordionPanel v-for="(exercise, exerciseIndex) in selectedWorkoutDetails.exercises"
              :key="exercise.workoutExerciseId" :value="String(exerciseIndex)">
              <AccordionHeader>
                <span class="exercise-accordion-header">
                  <Badge :value="exerciseIndex + 1" severity="secondary" />

                  <span class="min-w-0 flex-1">
                    <span class="block truncate font-semibold">
                      {{ exercise.name }}
                    </span>
                    <span class="mt-0.5 block truncate text-xs font-normal text-muted-color">
                      {{ exercise.sets.length }} serie
                    </span>
                  </span>
                </span>
              </AccordionHeader>

              <AccordionContent>
                <div class="pt-1">
                  <DataTable :value="exercise.sets" data-key="id" size="small" scrollable table-style="min-width: 36rem"
                    class="sets-table">
                    <Column header="Serie" style="width: 5rem">
                      <template #body="{ data: set }">
                        <Badge :value="set.setIndex + 1" severity="secondary" />
                      </template>
                    </Column>

                    <Column header="Tipo" style="min-width: 8rem">
                      <template #body="{ data: set }">
                        <Tag :value="setTypeLabels[set.setType as SetType]"
                          :severity="setTypeSeverities[set.setType as SetType]" />
                      </template>
                    </Column>

                    <Column header="Prestazione" style="min-width: 13rem">
                      <template #body="{ data: set }">
                        <span v-if="set.weightKg != null && set.reps != null" class="font-semibold tabular-nums">
                          {{ set.weightKg }} kg × {{ set.reps }}
                        </span>
                        <span v-else-if="set.reps != null" class="font-semibold tabular-nums">
                          {{ set.reps }} reps
                        </span>
                        <span v-else-if="set.distanceKm != null && set.durationSeconds != null"
                          class="font-semibold tabular-nums">
                          {{ set.distanceKm }} km · {{ formatSetDuration(set.durationSeconds) }}
                        </span>
                        <span v-else-if="set.distanceKm != null" class="font-semibold tabular-nums">
                          {{ set.distanceKm }} km
                        </span>
                        <span v-else-if="set.durationSeconds != null" class="font-semibold tabular-nums">
                          {{ formatSetDuration(set.durationSeconds) }}
                        </span>
                        <span v-else class="text-muted-color">—</span>
                      </template>
                    </Column>

                    <Column header="RPE" style="width: 6rem">
                      <template #body="{ data: set }">
                        <span v-if="set.rpe != null" class="font-medium tabular-nums">
                          {{ set.rpe }}
                        </span>
                        <span v-else class="text-muted-color">—</span>
                      </template>
                    </Column>

                    <template #empty>
                      <div class="py-6 text-center text-sm text-muted-color">
                        Nessuna serie registrata.
                      </div>
                    </template>
                  </DataTable>
                </div>
              </AccordionContent>
            </AccordionPanel>
          </Accordion>

          <Message v-else severity="secondary" :closable="false">
            Nessun esercizio registrato per questo allenamento.
          </Message>
        </section>
      </div>
    </Drawer>
  </main>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue';
import {
  formatDuration,
  formatItalianDateLong,
  formatItalianDateShort,
  formatItalianTimeRange,
} from '../utils/formatters';
import { retrieveEnrichedWorkouts, retrieveSets } from '../repositories/retrieves';
import type { EnrichedWorkouts } from '../types/frontendTypes';
import type { SetType } from '../types/dbTypes';

import {
  Accordion,
  AccordionContent,
  AccordionHeader,
  AccordionPanel,
  Badge,
  Button,
  Card,
  Chip,
  Column,
  DataTable,
  DatePicker,
  Divider,
  Drawer,
  IconField,
  InputIcon,
  InputText,
  Message,
  Panel,
  ProgressBar,
  Skeleton,
  Tag,
  Toolbar,
  VirtualScroller,
} from 'primevue';

// types
interface WorkoutHistorySet {
  id: number;
  setIndex: number;
  setType: SetType;
  weightKg: number | null;
  reps: number | null;
  distanceKm: number | null;
  durationSeconds: number | null;
  rpe: number | null;
}

interface WorkoutHistoryExercise {
  workoutExerciseId: number;
  name: string;
  sets: WorkoutHistorySet[];
}

interface WorkoutHistoryDetails extends EnrichedWorkouts {
  exercises: WorkoutHistoryExercise[];
}

type RetrievedSet = Awaited<ReturnType<typeof retrieveSets>>[number];

type RetrievedSetRow = RetrievedSet & {
  id: number;
  setIndex?: number;
  set_index?: number;
  setType?: SetType;
  set_type?: SetType;
  weightKg?: number | null;
  weight_kg?: number | null;
  reps?: number | null;
  distanceKm?: number | null;
  distance_km?: number | null;
  durationSeconds?: number | null;
  duration_seconds?: number | null;
  rpe?: number | null;
};

// constants
const PAGE_SIZE = 50;
const PREFETCH_THRESHOLD = 8;

const setTypeLabels: Record<SetType, string> = {
  normal: 'Normale',
  warmup: 'Riscaldamento',
  dropset: 'Drop set',
  failure: 'Cedimento',
  other: 'Altro',
};

const setTypeSeverities = {
  normal: 'secondary',
  warmup: 'warn',
  dropset: 'info',
  failure: 'danger',
  other: 'contrast',
} as const;

// vars
const enrichedWorkouts = ref<EnrichedWorkouts[]>([]);
const searchQuery = ref('');
const dateRange = ref<(Date | null)[] | null>(null);

const isLoading = ref(false);
const isLoadingMore = ref(false);
const historyError = ref<string | null>(null);
const hasMore = ref(true);
const nextOffset = ref(0);

const detailsVisible = ref(false);
const detailsLoading = ref(false);
const detailsError = ref<string | null>(null);
const selectedWorkout = ref<EnrichedWorkouts | null>(null);
const selectedWorkoutDetails = ref<WorkoutHistoryDetails | null>(null);
const detailsCache = new Map<number, WorkoutHistoryDetails>();

// computed
const filteredWorkouts = computed(() => {
  const query = searchQuery.value.trim().toLocaleLowerCase('it-IT');
  const [rangeStart, rangeEnd] = dateRange.value ?? [];
  const startBoundary = rangeStart ? startOfDay(rangeStart) : null;
  const endBoundary = rangeEnd ? endOfDay(rangeEnd) : null;

  return enrichedWorkouts.value.filter((workout) => {
    const searchableText = [
      workout.title,
      workout.description,
      ...workout.workoutExercisesNames,
    ]
      .join(' ')
      .toLocaleLowerCase('it-IT');

    if (query && !searchableText.includes(query)) {
      return false;
    }

    if (!startBoundary && !endBoundary) {
      return true;
    }

    const workoutDate = parseDatabaseDate(workout.startTime);

    return Boolean(
      workoutDate &&
      (!startBoundary || workoutDate >= startBoundary) &&
      (!endBoundary || workoutDate <= endBoundary),
    );
  });
});

const hasActiveFilters = computed(
  () =>
    searchQuery.value.trim().length > 0 ||
    Boolean(dateRange.value?.some((date) => date != null)),
);

// page control
onMounted(() => {
  void reloadHistory();
});

async function reloadHistory(): Promise<void> {
  if (isLoading.value || isLoadingMore.value) {
    return;
  }

  isLoading.value = true;
  historyError.value = null;
  hasMore.value = true;
  nextOffset.value = 0;
  enrichedWorkouts.value = [];

  detailsCache.clear();
  onDetailsClosed();

  try {
    const page = await retrieveEnrichedWorkouts(0, PAGE_SIZE);

    enrichedWorkouts.value = page;
    nextOffset.value = page.length;
    hasMore.value = page.length === PAGE_SIZE;
  } catch (error) {
    historyError.value = errorMessage(error, 'Impossibile caricare la cronologia.');
  } finally {
    isLoading.value = false;
  }
}

async function loadMoreWorkouts(): Promise<void> {
  if (isLoading.value || isLoadingMore.value || !hasMore.value) {
    return;
  }

  isLoadingMore.value = true;
  historyError.value = null;

  try {
    const page = await retrieveEnrichedWorkouts(nextOffset.value, PAGE_SIZE);

    nextOffset.value += page.length;
    enrichedWorkouts.value = mergeUniqueWorkouts(enrichedWorkouts.value, page);
    hasMore.value = page.length === PAGE_SIZE;
  } catch (error) {
    historyError.value = errorMessage(error, 'Impossibile caricare altri allenamenti.');
  } finally {
    isLoadingMore.value = false;
  }
}

function onScrollIndexChange(event: { first: number; last: number }): void {
  if (event.last >= filteredWorkouts.value.length - PREFETCH_THRESHOLD) {
    void loadMoreWorkouts();
  }
}

function retryHistoryLoad(): void {
  void (enrichedWorkouts.value.length ? loadMoreWorkouts() : reloadHistory());
}

function clearFilters(): void {
  searchQuery.value = '';
  dateRange.value = null;
}

// drawer
async function openWorkoutDetails(
  workout: EnrichedWorkouts,
  forceReload = false,
): Promise<void> {
  selectedWorkout.value = workout;
  detailsVisible.value = true;
  detailsError.value = null;

  if (forceReload) {
    detailsCache.delete(workout.id);
  }

  const cachedDetails = detailsCache.get(workout.id);

  if (cachedDetails) {
    selectedWorkoutDetails.value = cachedDetails;
    detailsLoading.value = false;
    return;
  }

  selectedWorkoutDetails.value = null;
  detailsLoading.value = true;

  try {
    const setGroups: Awaited<ReturnType<typeof retrieveSets>>[] = [];
    for (const workoutExerciseId of workout.workoutExercisesIds) {
      setGroups.push(await retrieveSets(workoutExerciseId));
    }

    if (selectedWorkout.value?.id !== workout.id) {
      return;
    }

    const exercises = workout.workoutExercisesIds.map(
      (workoutExerciseId, exerciseIndex): WorkoutHistoryExercise => ({
        workoutExerciseId,
        name:
          workout.workoutExercisesNames[exerciseIndex]?.trim() ||
          `Esercizio ${exerciseIndex + 1}`,
        sets: (setGroups[exerciseIndex] ?? [])
          .map(normalizeSet)
          .sort((first, second) => first.setIndex - second.setIndex),
      }),
    );

    const details: WorkoutHistoryDetails = {
      ...workout,
      exercises,
    };

    detailsCache.set(workout.id, details);
    selectedWorkoutDetails.value = details;
  } catch (error) {
    if (selectedWorkout.value?.id === workout.id) {
      detailsError.value = errorMessage(
        error,
        'Impossibile caricare le serie dell’allenamento.',
      );
    }
  } finally {
    if (selectedWorkout.value?.id === workout.id) {
      detailsLoading.value = false;
    }
  }
}

function retrySelectedWorkoutDetails(): void {
  if (selectedWorkout.value) {
    void openWorkoutDetails(selectedWorkout.value, true);
  }
}

function onDetailsClosed(): void {
  detailsVisible.value = false;
  selectedWorkout.value = null;
  selectedWorkoutDetails.value = null;
  detailsLoading.value = false;
  detailsError.value = null;
}

// funcs
function mergeUniqueWorkouts(
  current: EnrichedWorkouts[],
  incoming: EnrichedWorkouts[],
): EnrichedWorkouts[] {
  return [
    ...new Map(
      [...current, ...incoming].map((workout) => [workout.id, workout]),
    ).values(),
  ];
}

function normalizeSet(rawSet: RetrievedSet, fallbackIndex: number): WorkoutHistorySet {
  const set = rawSet as RetrievedSetRow;

  return {
    id: set.id,
    setIndex: set.setIndex ?? set.set_index ?? fallbackIndex,
    setType: set.setType ?? set.set_type ?? 'normal',
    weightKg: set.weightKg ?? set.weight_kg ?? null,
    reps: set.reps ?? null,
    distanceKm: set.distanceKm ?? set.distance_km ?? null,
    durationSeconds: set.durationSeconds ?? set.duration_seconds ?? null,
    rpe: set.rpe ?? null,
  };
}

function muscleDistributionEntries(
  distribution: Record<string, number>,
): Array<{ name: string; percentage: number }> {
  return Object.entries(distribution)
    .filter(([, percentage]) => percentage > 0)
    .map(([name, percentage]) => ({ name, percentage }))
    .sort((first, second) => second.percentage - first.percentage);
}

function formatSetDuration(seconds: number): string {
  const totalSeconds = Math.max(0, Math.round(seconds));
  const hours = Math.floor(totalSeconds / 3600);
  const minutes = Math.floor((totalSeconds % 3600) / 60);
  const remainingSeconds = totalSeconds % 60;

  if (hours > 0) {
    return `${hours} h${minutes > 0 ? ` ${minutes} min` : ''}`;
  }

  if (minutes > 0) {
    return `${minutes} min${remainingSeconds > 0 ? ` ${remainingSeconds} sec` : ''}`;
  }

  return `${remainingSeconds} sec`;
}

function parseDatabaseDate(value: string): Date | null {
  const date = new Date(value.includes('T') ? value : value.replace(' ', 'T'));
  return Number.isNaN(date.getTime()) ? null : date;
}

function startOfDay(date: Date): Date {
  const boundary = new Date(date);
  boundary.setHours(0, 0, 0, 0);
  return boundary;
}

function endOfDay(date: Date): Date {
  const boundary = new Date(date);
  boundary.setHours(23, 59, 59, 999);
  return boundary;
}

function errorMessage(error: unknown, fallback: string): string {
  return error instanceof Error && error.message
    ? `${fallback} ${error.message}`
    : fallback;
}
</script>

<style scoped>
.history-page {
  width: 100%;
  max-width: 80rem;
  margin-inline: auto;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.history-toolbar :deep(.p-toolbar-end) {
  width: 100%;
}

.history-filters {
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.history-list-heading {
  min-height: 2.5rem;
  margin-bottom: 0.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

.history-scroller,
.history-loading-list {
  height: calc(100dvh - 15.5rem);
  min-height: 32rem;
  max-height: 58rem;
}

.history-scroller {
  overflow: auto;
  border: 1px solid var(--p-content-border-color);
  border-radius: var(--p-border-radius-xl);
  background: var(--p-content-background);
}

.history-scroller-item {
  height: 204px;
  padding: 0.375rem 0.5rem;
}

.history-loading-list {
  overflow: hidden;
  display: grid;
  grid-auto-rows: 192px;
  gap: 0.75rem;
}

.history-loading-card,
.history-workout-card {
  height: 192px;
}

.history-workout-card {
  cursor: pointer;
  outline: none;
  transition:
    border-color 150ms ease,
    box-shadow 150ms ease,
    transform 150ms ease;
}

.history-workout-card:hover,
.history-workout-card:focus-visible {
  border-color: var(--p-primary-color);
  box-shadow: var(--p-card-shadow);
  transform: translateY(-1px);
}

.history-workout-card:focus-visible {
  box-shadow: 0 0 0 2px var(--p-primary-color);
}

.history-workout-card :deep(.p-card-body),
.history-workout-card :deep(.p-card-content),
.history-loading-card :deep(.p-card-body),
.history-loading-card :deep(.p-card-content) {
  height: 100%;
}

.history-workout-card :deep(.p-card-body),
.history-loading-card :deep(.p-card-body) {
  padding: 1rem;
}

.history-workout-card :deep(.p-card-content),
.history-loading-card :deep(.p-card-content) {
  padding: 0;
}

.workout-card-content {
  height: 100%;
  min-width: 0;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  gap: 0.75rem;
}

.workout-date {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 0.4rem;
  font-size: 0.75rem;
  color: var(--p-text-muted-color);
}

.workout-metrics {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 0.5rem;
}

.workout-metric {
  min-width: 0;
  padding: 0.55rem 0.7rem;
  border: 1px solid var(--p-content-border-color);
  border-radius: var(--p-border-radius-md);
}

.workout-metric dt {
  font-size: 0.7rem;
  color: var(--p-text-muted-color);
}

.workout-metric dd {
  margin-top: 0.15rem;
  overflow: hidden;
  font-size: 0.9rem;
  font-weight: 600;
  font-variant-numeric: tabular-nums;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.workout-focus {
  min-width: 0;
  display: flex;
  align-items: center;
  gap: 0.65rem;
}

.history-empty-card {
  min-height: 24rem;
  display: grid;
  place-items: center;
}

.workout-details {
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
}

.summary-card-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 0.75rem;
}

.summary-card-content {
  display: flex;
  align-items: center;
  gap: 0.85rem;
}

.summary-card-content>i {
  width: 2.5rem;
  height: 2.5rem;
  flex: 0 0 auto;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border: 1px solid var(--p-content-border-color);
  border-radius: 50%;
  color: var(--p-primary-color);
}

.summary-card-content p {
  font-size: 0.8rem;
  color: var(--p-text-muted-color);
}

.summary-card-content strong {
  display: block;
  margin-top: 0.2rem;
  font-size: 1.1rem;
  font-variant-numeric: tabular-nums;
}

.muscle-distribution {
  display: grid;
  gap: 1rem;
}

.muscle-distribution-row {
  display: grid;
  gap: 0.4rem;
}

.exercise-accordion-header {
  width: 100%;
  min-width: 0;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.sets-table :deep(.p-datatable-tbody > tr) {
  background: transparent;
}

@media (min-width: 640px) {
  .history-page {
    padding: 1.5rem;
  }

  .history-toolbar :deep(.p-toolbar-end) {
    width: auto;
  }

  .history-filters {
    width: auto;
    flex-direction: row;
  }

  .summary-card-grid {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
}

@media (max-width: 639px) {

  .history-scroller,
  .history-loading-list {
    height: calc(100dvh - 19rem);
    min-height: 27rem;
  }

  .history-scroller-item {
    padding-inline: 0.25rem;
  }

  .history-workout-card :deep(.p-card-body),
  .history-loading-card :deep(.p-card-body) {
    padding: 0.85rem;
  }

  .workout-metric {
    padding-inline: 0.5rem;
  }
}

.history-error-content {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
}

.history-empty-actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 0.75rem;
}

.history-pagination-status {
  display: flex;
  justify-content: center;
  padding-top: 0.75rem;
}

.history-end-marker {
  padding-top: 0.75rem;
  text-align: center;
  font-size: 0.8rem;
  color: var(--p-text-muted-color);
}
</style>
