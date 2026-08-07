<template>
  <Card class="chart-card">
    <template #title>Andamento della routine</template>
    <template #subtitle>Una metrica per ogni esecuzione nel periodo selezionato</template>
    <template #content>
      <SelectButton
        v-model="selectedMetric"
        :options="metricOptions"
        option-label="label"
        option-value="value"
        :allow-empty="false"
        class="metric-selector"
        aria-label="Metrica del grafico"
      />

      <VChart
        v-if="history.length"
        :option="option"
        :theme="theme"
        autoresize
        class="routine-chart"
      />

      <div v-else class="chart-empty">
        Nessuna esecuzione nel periodo selezionato.
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed, ref } from 'vue';
import { LineChart } from 'echarts/charts';
import type { LineSeriesOption } from 'echarts/charts';
import {
  DataZoomComponent,
  GridComponent,
  TooltipComponent,
} from 'echarts/components';
import type {
  DataZoomComponentOption,
  GridComponentOption,
  TooltipComponentOption,
} from 'echarts/components';
import { use } from 'echarts/core';
import type { ComposeOption } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import VChart from 'vue-echarts';
import { Card, SelectButton } from 'primevue';

use([
  CanvasRenderer,
  LineChart,
  GridComponent,
  TooltipComponent,
  DataZoomComponent,
]);

type ECOption = ComposeOption<
  | LineSeriesOption
  | GridComponentOption
  | TooltipComponentOption
  | DataZoomComponentOption
>;

type MetricKey = 'volume' | 'sets' | 'duration' | 'rpe';

interface RoutineHistoryEntry {
  id: number;
  start_time: string;
  duration_seconds: number;
  volume_load: number;
  total_sets: number;
  average_rpe: number | null;
}

const props = defineProps<{
  history: RoutineHistoryEntry[];
  theme?: string;
}>();

const metricOptions: Array<{ label: string; value: MetricKey }> = [
  { label: 'Volume', value: 'volume' },
  { label: 'Serie', value: 'sets' },
  { label: 'Durata', value: 'duration' },
  { label: 'RPE', value: 'rpe' },
];

const selectedMetric = ref<MetricKey>('volume');

const metricConfig = computed(() => {
  switch (selectedMetric.value) {
    case 'sets':
      return {
        name: 'Serie',
        values: props.history.map((entry) => entry.total_sets),
        formatter: (value: number) => `${value} serie`,
      };
    case 'duration':
      return {
        name: 'Durata',
        values: props.history.map((entry) => Number((entry.duration_seconds / 60).toFixed(1))),
        formatter: (value: number) => `${value} min`,
      };
    case 'rpe':
      return {
        name: 'RPE medio',
        values: props.history.map((entry) => entry.average_rpe),
        formatter: (value: number) => value.toFixed(1),
      };
    case 'volume':
    default:
      return {
        name: 'Volume',
        values: props.history.map((entry) => Math.round(entry.volume_load)),
        formatter: (value: number) => `${value.toLocaleString('it-IT')} kg`,
      };
  }
});

const option = computed<ECOption>(() => {
  const showZoom = props.history.length > 18;

  return {
    tooltip: {
      trigger: 'axis',
      valueFormatter: (value) => {
        const numericValue = Number(value);
        return Number.isFinite(numericValue)
          ? metricConfig.value.formatter(numericValue)
          : '—';
      },
    },
    grid: {
      left: 12,
      right: 22,
      top: 24,
      bottom: showZoom ? 58 : 28,
      containLabel: true,
    },
    xAxis: {
      type: 'category',
      boundaryGap: false,
      data: props.history.map((entry) => formatDate(entry.start_time)),
      axisLabel: {
        hideOverlap: true,
      },
    },
    yAxis: {
      type: 'value',
      min: selectedMetric.value === 'rpe' ? 0 : undefined,
      max: selectedMetric.value === 'rpe' ? 10 : undefined,
      name: metricConfig.value.name,
    },
    dataZoom: showZoom
      ? [
          { type: 'inside', start: 55, end: 100 },
          { type: 'slider', start: 55, end: 100, height: 18, bottom: 8 },
        ]
      : [],
    series: [
      {
        name: metricConfig.value.name,
        type: 'line',
        smooth: true,
        connectNulls: false,
        showSymbol: props.history.length <= 30,
        symbolSize: 7,
        lineStyle: { width: 3 },
        areaStyle: { opacity: 0.08 },
        data: metricConfig.value.values,
      },
    ],
  };
});

function formatDate(value: string): string {
  const date = new Date(value.includes('T') ? value : value.replace(' ', 'T'));

  return Number.isNaN(date.getTime())
    ? value
    : date.toLocaleDateString('it-IT', { day: '2-digit', month: 'short' });
}
</script>

<style scoped>
.chart-card {
  min-width: 0;
}

.metric-selector {
  margin-bottom: 0.75rem;
}

.routine-chart {
  width: 100%;
  height: 22rem;
}

.chart-empty {
  min-height: 22rem;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}

@media (max-width: 639px) {
  .metric-selector :deep(.p-selectbutton) {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .routine-chart,
  .chart-empty {
    height: 19rem;
    min-height: 19rem;
  }
}
</style>
