<template>
  <Card class="frequency-strip-card">
    <template #content>
      <Skeleton v-if="loading" height="4.25rem" />

      <div v-else-if="hasData" class="frequency-strip">
        <div class="frequency-strip__header">
          <div class="frequency-strip__title-group">
            <span class="frequency-strip__title">Costanza settimanale</span>
            <span class="frequency-strip__summary">
              Media: <strong>{{ formatNumber(averageFrequency) }}</strong> / sett. ·
              {{ activeWeeks }} su {{ totalWeeks }} settimane attive
            </span>
          </div>

          <div class="frequency-strip__legend" aria-hidden="true">
            <span class="legend-item"><span class="week-cell week-cell--0" />0</span>
            <span class="legend-item"><span class="week-cell week-cell--1" />1</span>
            <span class="legend-item"><span class="week-cell week-cell--2" />2+</span>
          </div>
        </div>

        <div
          class="frequency-strip__grid"
          :style="{ gridTemplateColumns: `repeat(${weeklySeries.length}, minmax(0, 1fr))` }"
          role="list"
          aria-label="Allenamenti diretti per settimana"
        >
          <div
            v-for="week in weeklySeries"
            :key="week.week_start"
            role="listitem"
            class="week-tile"
            :class="[tileClass(week.session_count), { 'week-cell--in-progress': week.inProgress }]"
            :title="tileTooltip(week)"
            :aria-label="tileTooltip(week)"
          >
            <span v-if="weeklySeries.length <= 16 && week.session_count > 0" class="week-tile__count">
              {{ week.session_count }}
            </span>
          </div>
        </div>

        <div class="frequency-strip__dates">
          <span>{{ formatItalianDateShort(weeklySeries[0].week_start) }}</span>
          <span>{{ formatItalianDateShort(weeklySeries[weeklySeries.length - 1].week_start) }}</span>
        </div>
      </div>

      <div v-else class="frequency-strip__empty">
        Nessun allenamento diretto nel periodo selezionato.
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card, Skeleton } from 'primevue';
import { formatItalianDateShort, formatNumber } from '../utils/formatters';

const props = defineProps<{
  data: { week_start: string; session_count: number; inProgress?: boolean }[];
  loading?: boolean;
}>();

const weeklySeries = computed(() => props.data);

const totalSessions = computed(() =>
  weeklySeries.value.reduce((sum, row) => sum + row.session_count, 0),
);
const activeWeeks = computed(
  () => weeklySeries.value.filter((row) => row.session_count > 0).length,
);
const totalWeeks = computed(() => weeklySeries.value.length);
const averageFrequency = computed(() =>
  totalWeeks.value > 0 ? totalSessions.value / totalWeeks.value : 0,
);
const hasData = computed(() => totalSessions.value > 0);

function tileClass(count: number): string {
  if (count <= 0) return 'week-cell--0';
  if (count === 1) return 'week-cell--1';
  return 'week-cell--2';
}

function tileTooltip(week: { week_start: string; session_count: number; inProgress?: boolean }): string {
  const dateLabel = formatItalianDateShort(week.week_start);
  const suffix = week.inProgress ? ' (in corso)' : '';
  if (week.session_count === 0) {
    return `Settimana del ${dateLabel}${suffix}: nessun allenamento diretto`;
  }
  const unit = week.session_count === 1 ? 'sessione' : 'sessioni';
  return `Settimana del ${dateLabel}${suffix}: ${week.session_count} ${unit}`;
}
</script>

<style scoped>
.frequency-strip-card :deep(.p-card-body) {
  padding: 0.85rem 1rem;
}

.frequency-strip {
  display: flex;
  flex-direction: column;
  gap: 0.6rem;
}

.frequency-strip__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.75rem;
  flex-wrap: wrap;
}

.frequency-strip__title-group {
  display: flex;
  align-items: baseline;
  gap: 0.65rem;
  flex-wrap: wrap;
}

.frequency-strip__title {
  font-size: 0.92rem;
  font-weight: 600;
}

.frequency-strip__summary {
  font-size: 0.8rem;
  color: var(--p-text-muted-color);
}

.frequency-strip__summary strong {
  color: var(--p-text-color);
}

.frequency-strip__legend {
  display: flex;
  align-items: center;
  gap: 0.65rem;
  font-size: 0.72rem;
  color: var(--p-text-muted-color);
}

.legend-item {
  display: inline-flex;
  align-items: center;
  gap: 0.3rem;
}

.legend-item .week-cell {
  width: 0.7rem;
  height: 0.7rem;
  border-radius: 0.2rem;
  display: inline-block;
}

.frequency-strip__grid {
  display: grid;
  gap: 0.25rem;
}

.week-tile {
  height: 1.65rem;
  border-radius: 0.25rem;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 0.12s ease;
}

.week-tile:hover {
  transform: translateY(-1px);
}

.week-tile__count {
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--p-primary-contrast-color);
  font-variant-numeric: tabular-nums;
}

.week-cell--0 {
  background: var(--p-content-hover-background);
  border: 1px solid var(--p-content-border-color);
}

.week-cell--1 {
  background: color-mix(in srgb, var(--p-primary-color) 55%, transparent);
}

.week-cell--2 {
  background: var(--p-primary-color);
}

.week-cell--in-progress {
  outline: 1px dashed var(--p-text-muted-color);
  outline-offset: -1px;
}

.frequency-strip__dates {
  display: flex;
  justify-content: space-between;
  font-size: 0.72rem;
  color: var(--p-text-muted-color);
}

.frequency-strip__empty {
  font-size: 0.85rem;
  color: var(--p-text-muted-color);
  text-align: center;
  padding: 0.5rem 0;
}
</style>
