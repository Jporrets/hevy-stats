<template>
  <Card class="comparison-card">
    <template #title>Confronto con il periodo precedente</template>
    <template #subtitle>
      {{ previousPeriodLabel || 'Periodo precedente della stessa durata' }}
    </template>

    <template #content>
      <div v-if="hasData" class="flex flex-col gap-2">
        <div
          v-for="metric in comparisonMetrics"
          :key="metric.key"
          class="comparison-row"
        >
          <div class="comparison-row__header">
            <span class="comparison-row__label">{{ metric.label }}</span>
            <Tag
              :value="metric.deltaLabel"
              :severity="metric.tagSeverity"
            />
          </div>

          <div class="comparison-bars">
            <div class="comparison-bar-line">
              <span class="comparison-bar-line__period">Attuale</span>
              <div class="comparison-bar-line__track" aria-hidden="true">
                <div
                  class="comparison-bar-line__fill"
                  :class="`comparison-bar-line__fill--${metric.deltaType}`"
                  :style="{ width: `${metric.currentShare}%` }"
                />
              </div>
              <strong class="comparison-bar-line__value">{{ metric.currentLabel }}</strong>
            </div>

            <div class="comparison-bar-line comparison-bar-line--previous">
              <span class="comparison-bar-line__period">Precedente</span>
              <div class="comparison-bar-line__track" aria-hidden="true">
                <div
                  class="comparison-bar-line__fill comparison-bar-line__fill--previous"
                  :style="{ width: `${metric.previousShare}%` }"
                />
              </div>
              <span class="comparison-bar-line__value">{{ metric.previousLabel }}</span>
            </div>
          </div>
        </div>
      </div>

      <div v-else class="comparison-empty">
        Nessun dato nel periodo selezionato né in quello precedente.
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card, Tag } from 'primevue';
import {
  type DeltaType,
  formatKg,
  formatNumber,
  formatPercentageDelta,
  formatReps,
} from '../utils/formatters';

interface MuscleMetrics {
  volumeLoad: number;
  rawSets: number;
  weightedSets: number;
  avgReps: number;
  directWorkouts: number;
}

type MetricKey = keyof MuscleMetrics;
type TagSeverity = 'success' | 'danger' | 'info' | 'secondary';

interface MetricDefinition {
  key: MetricKey;
  label: string;
  format: (value: number) => string;
}

const props = defineProps<{
  current: MuscleMetrics;
  previous: MuscleMetrics | null;
  previousPeriodLabel?: string;
}>();

const metricDefinitions: MetricDefinition[] = [
  {
    key: 'volumeLoad',
    label: 'Volume attribuito',
    format: (value) => formatKg(Math.round(value)),
  },
  {
    key: 'weightedSets',
    label: 'Serie ponderate',
    format: (value) => formatNumber(value, 1),
  },
  {
    key: 'avgReps',
    label: 'Ripetizioni medie',
    format: (value) => formatReps(value, 1),
  },
  {
    key: 'directWorkouts',
    label: 'Allenamenti diretti',
    format: (value) => formatNumber(Math.round(value), 0),
  },
];

const severityMap: Record<DeltaType, TagSeverity> = {
  up: 'success',
  down: 'danger',
  new: 'info',
  same: 'secondary',
};

const comparisonMetrics = computed(() => {
  return metricDefinitions.map((definition) => {
    const current = Math.max(0, props.current[definition.key] ?? 0);
    const previous = props.previous ? Math.max(0, props.previous[definition.key] ?? 0) : null;
    const prevValue = previous ?? 0;
    const scale = Math.max(current, prevValue, 1);
    const { type: deltaType, label: deltaLabel } = formatPercentageDelta(current, previous, {
      withArrow: true,
      zeroLabel: '=',
    });

    return {
      key: definition.key,
      label: definition.label,
      current,
      previous: prevValue,
      currentLabel: definition.format(current),
      previousLabel: definition.format(prevValue),
      currentShare: current > 0 ? Math.max(2, Math.round((current / scale) * 100)) : 0,
      previousShare: prevValue > 0 ? Math.max(2, Math.round((prevValue / scale) * 100)) : 0,
      deltaLabel,
      deltaType,
      tagSeverity: severityMap[deltaType],
    };
  });
});

const hasData = computed(() => {
  return comparisonMetrics.value.some(
    (metric) => metric.current > 0 || metric.previous > 0,
  );
});
</script>

<style scoped>
.comparison-card {
  min-width: 0;
}

.comparison-row {
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
  padding: 0.6rem 0.75rem;
  border: 1px solid var(--p-content-border-color);
  border-radius: var(--p-border-radius-md);
}

.comparison-row__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.75rem;
}

.comparison-row__label {
  font-size: 0.85rem;
  font-weight: 600;
}

.comparison-bars {
  display: flex;
  flex-direction: column;
  gap: 0.3rem;
}

.comparison-bar-line {
  display: grid;
  grid-template-columns: 5rem minmax(0, 1fr) 5.5rem;
  align-items: center;
  gap: 0.65rem;
}

.comparison-bar-line__period {
  font-size: 0.75rem;
  color: var(--p-text-muted-color);
}

.comparison-bar-line__track {
  height: 0.45rem;
  width: 100%;
  border-radius: 9999px;
  background: var(--p-content-hover-background);
  overflow: hidden;
}

.comparison-bar-line__fill {
  height: 100%;
  border-radius: 9999px;
  transition: width 0.3s ease;
}

.comparison-bar-line__fill--up {
  background: var(--p-green-500);
}

.comparison-bar-line__fill--down {
  background: var(--p-red-500);
}

.comparison-bar-line__fill--new,
.comparison-bar-line__fill--same {
  background: var(--p-primary-color);
}

.comparison-bar-line__fill--previous {
  background: var(--p-text-muted-color);
  opacity: 0.45;
}

.comparison-bar-line__value {
  text-align: right;
  font-size: 0.82rem;
  font-variant-numeric: tabular-nums;
  white-space: nowrap;
}

.comparison-bar-line--previous .comparison-bar-line__value {
  color: var(--p-text-muted-color);
}

.comparison-empty {
  min-height: 19rem;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}
</style>
