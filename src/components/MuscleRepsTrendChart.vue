<template>
  <Card class="chart-card">
    <template #title>Andamento delle ripetizioni medie</template>
    <template #subtitle>Media delle ripetizioni per serie nelle settimane attive</template>
    <template #content>
      <Skeleton v-if="loading" height="260px" />
      <TrendLineChart
        v-else-if="hasData"
        :trend-data="trendData"
        value-type="decimal"
        unit="reps"
        accent-color="#fbbf24"
      />
      <div v-else class="chart-empty">Nessuna serie con ripetizioni nel periodo selezionato.</div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card, Skeleton } from 'primevue';
import TrendLineChart from './TrendLineChart.vue';
import { formatItalianDateShort } from '../utils/formatters';

const props = defineProps<{
  data: { week_start: string; avg_reps: number; rep_set_count: number; inProgress: boolean }[];
  loading?: boolean;
}>();

const hasData = computed(() => props.data.some((row) => row.avg_reps > 0));

const trendData = computed(() =>
  props.data.map((row) => ({
    label: formatItalianDateShort(row.week_start),
    value: Number(Number(row.avg_reps).toFixed(1)),
    inProgress: row.inProgress,
  })),
);
</script>

<style scoped>
.chart-card {
  min-width: 0;
}

.chart-empty {
  min-height: 260px;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}
</style>
