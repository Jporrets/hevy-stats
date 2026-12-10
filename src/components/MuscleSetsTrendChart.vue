<template>
  <Card class="chart-card">
    <template #title>Andamento delle serie settimanali</template>
    <template #subtitle>Serie ponderate per settimana (primario 1×, secondario 0,5×)</template>
    <template #content>
      <Skeleton v-if="loading" height="260px" />
      <TrendLineChart
        v-else-if="hasData"
        :trend-data="trendData"
        value-type="decimal"
        unit="serie"
        accent-color="#34d399"
      />
      <div v-else class="chart-empty">Nessuna serie registrata nel periodo selezionato.</div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card, Skeleton } from 'primevue';
import TrendLineChart from './TrendLineChart.vue';
import { formatItalianDateShort } from '../utils/formatters';

const props = defineProps<{
  data: { week_start: string; weighted_sets: number; raw_sets: number; inProgress: boolean }[];
  loading?: boolean;
}>();

const hasData = computed(() => props.data.some((row) => row.weighted_sets > 0));

const trendData = computed(() =>
  props.data.map((row) => ({
    label: formatItalianDateShort(row.week_start),
    value: Number(Number(row.weighted_sets).toFixed(1)),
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
