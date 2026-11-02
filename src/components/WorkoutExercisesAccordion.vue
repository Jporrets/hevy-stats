<template>
  <Accordion v-if="exercises.length" value="0">
    <AccordionPanel v-for="(exercise, exerciseIndex) in exercises" :key="exercise.workoutExerciseId"
      :value="String(exerciseIndex)" :class="[
        'transition-colors',
        exercise.supersetId != null ? 'superset-panel' : ''
      ]" :style="exercise.supersetId != null ? getSupersetPanelStyle(exercise.supersetId) : undefined">
      <AccordionHeader>
        <span class="exercise-accordion-header">
          <Badge :value="exerciseIndex + 1" severity="secondary" />

          <span class="min-w-0 flex-1">
            <span class="flex flex-wrap items-center gap-2">
              <span class="truncate font-semibold">
                {{ exercise.name }}
              </span>
              <i v-if="exercise.hasPr" class="pi pi-trophy pr-header-icon" aria-hidden="true"
                title="Record personale" />
              <Tag v-if="exercise.exerciseType" :value="formatExerciseType(exercise.exerciseType)"
                severity="secondary" />
              <Tag v-if="exercise.supersetId != null" :value="`Superset ${getSupersetLabel(exercise.supersetId)}`"
                icon="pi pi-link" :style="getSupersetTagStyle(exercise.supersetId)" />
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

            <Column header="Prestazione" style="min-width: 14rem">
              <template #body="{ data: set }">
                <span class="inline-flex items-center gap-1.5">
                  <span v-if="set.weightKg != null && set.reps != null" class="font-semibold tabular-nums">
                    <template v-if="exercise.exerciseType === 'bodyweight_assisted_reps'">
                      -{{ set.weightKg }} kg × {{ set.reps }}
                    </template>
                    <template v-else-if="exercise.exerciseType === 'bodyweight_reps'">
                      +{{ set.weightKg }} kg × {{ set.reps }}
                    </template>
                    <template v-else>
                      {{ set.weightKg }} kg × {{ set.reps }}
                    </template>
                  </span>
                  <span v-else-if="set.weightKg != null && set.distanceKm != null" class="font-semibold tabular-nums">
                    {{ set.weightKg }} kg × {{ formatDistance(set.distanceKm) }}
                  </span>
                  <span v-else-if="set.reps != null" class="font-semibold tabular-nums">
                    {{ set.reps }} reps
                  </span>
                  <span v-else-if="set.distanceKm != null && set.durationSeconds != null"
                    class="font-semibold tabular-nums">
                    {{ formatDistance(set.distanceKm) }} · {{ formatSetDuration(set.durationSeconds) }}
                  </span>
                  <span v-else-if="set.distanceKm != null" class="font-semibold tabular-nums">
                    {{ formatDistance(set.distanceKm) }}
                  </span>
                  <span v-else-if="set.durationSeconds != null" class="font-semibold tabular-nums">
                    {{ formatSetDuration(set.durationSeconds) }}
                  </span>
                  <span v-else-if="set.weightKg != null" class="font-semibold tabular-nums">
                    {{ set.weightKg }} kg
                  </span>
                  <span v-else class="text-muted-color">—</span>

                  <span v-if="set.prTypes?.length" class="pr-badge" :title="prTooltip(set.prTypes)">
                    <i class="pi pi-trophy" aria-hidden="true" />
                    <span class="pr-badge-label">{{ prLabel(set.prTypes) }}</span>
                  </span>
                </span>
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
</template>

<script setup lang="ts">
import { computed } from 'vue';
import {
  Accordion,
  AccordionContent,
  AccordionHeader,
  AccordionPanel,
  Badge,
  Column,
  DataTable,
  Message,
  Tag,
} from 'primevue';
import type { SetType } from '../types/dbTypes';
import type { PrType } from '../types/frontendTypes';
import { WorkoutHistoryExercise } from '../views/History.vue';
import { formatExerciseType, formatDistance } from '../utils/formatters';

const props = defineProps<{
  exercises: WorkoutHistoryExercise[];
}>();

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

interface SupersetPalette {
  color: string;
  bg: string;
  border: string;
}

const SUPERSET_PALETTES: SupersetPalette[] = [
  { color: '#60a5fa', bg: 'rgba(59, 130, 246, 0.12)', border: '#3b82f6' }, // Blue
  { color: '#c084fc', bg: 'rgba(168, 85, 247, 0.12)', border: '#a855f7' }, // Purple
  { color: '#f472b6', bg: 'rgba(236, 72, 153, 0.12)', border: '#ec4899' }, // Pink
  { color: '#34d399', bg: 'rgba(16, 185, 129, 0.12)', border: '#10b981' }, // Emerald
  { color: '#fb923c', bg: 'rgba(249, 115, 22, 0.12)', border: '#f97316' }, // Orange
  { color: '#38bdf8', bg: 'rgba(14, 165, 233, 0.12)', border: '#0ea5e9' }, // Sky
  { color: '#a78bfa', bg: 'rgba(139, 92, 246, 0.12)', border: '#8b5cf6' }, // Violet
  { color: '#facc15', bg: 'rgba(234, 179, 8, 0.12)', border: '#eab308' },  // Yellow
];

const supersetIdToIndexMap = computed(() => {
  const map = new Map<number, number>();
  let counter = 0;
  for (const ex of props.exercises) {
    if (ex.supersetId != null && !map.has(ex.supersetId)) {
      map.set(ex.supersetId, counter++);
    }
  }
  return map;
});

function getSupersetColorIndex(supersetId: number): number {
  const idx = supersetIdToIndexMap.value.get(supersetId) ?? 0;
  return idx % SUPERSET_PALETTES.length;
}

function getSupersetLabel(supersetId: number): string {
  const idx = supersetIdToIndexMap.value.get(supersetId) ?? 0;
  return String.fromCharCode(65 + (idx % 26)); // A, B, C...
}

function getSupersetTagStyle(supersetId: number) {
  const palette = SUPERSET_PALETTES[getSupersetColorIndex(supersetId)];
  return {
    backgroundColor: palette.bg,
    color: palette.color,
    borderColor: palette.border,
    borderWidth: '1px',
    borderStyle: 'solid',
    fontSize: '0.75rem',
  };
}

function getSupersetPanelStyle(supersetId: number) {
  const palette = SUPERSET_PALETTES[getSupersetColorIndex(supersetId)];
  return {
    borderLeft: `3px solid ${palette.border}`,
  };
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

const prTypeLabels: Record<PrType, string> = {
  weight: 'Peso',
  volume: 'Volume',
  reps: 'Reps',
};

function prLabel(types: PrType[]): string {
  return types.map(t => prTypeLabels[t]).join(' · ');
}

function prTooltip(types: PrType[]): string {
  const descriptions: Record<PrType, string> = {
    weight: 'Record peso massimo',
    volume: 'Record volume massimo',
    reps: 'Record ripetizioni massime',
  };
  return types.map(t => descriptions[t]).join('\n');
}
</script>

<style scoped>
.exercise-accordion-header {
  width: 100%;
  min-width: 0;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.superset-panel {
  border-radius: var(--p-border-radius-md);
  margin-block: 0.125rem;
}

.sets-table :deep(.p-datatable-tbody > tr) {
  background: transparent;
}

.pr-header-icon {
  font-size: 0.85rem;
  color: #f59e0b;
}

.pr-badge {
  display: inline-flex;
  align-items: center;
  gap: 0.3rem;
  padding: 0.1rem 0.45rem;
  border-radius: 999px;
  background: rgba(245, 158, 11, 0.15);
  color: #f59e0b;
  font-size: 0.7rem;
  font-weight: 600;
  line-height: 1.4;
  white-space: nowrap;
  cursor: default;
}

.pr-badge .pi {
  font-size: 0.65rem;
}
</style>
