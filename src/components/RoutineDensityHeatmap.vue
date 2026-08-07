<template>
  <Card class="chart-card">
    <template #title>Quando esegui la routine</template>
    <template #subtitle>Distribuzione giorno-orario sull’intero storico</template>
    <template #content>
      <VChart
        v-if="hasData"
        :option="option"
        :theme="theme"
        autoresize
        class="density-chart"
      />

      <div v-else class="chart-empty">
        Non ci sono ancora abbastanza esecuzioni da mostrare.
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { HeatmapChart } from 'echarts/charts';
import type { HeatmapSeriesOption } from 'echarts/charts';
import {
  GridComponent,
  TooltipComponent,
  VisualMapComponent,
} from 'echarts/components';
import type {
  GridComponentOption,
  TooltipComponentOption,
  VisualMapComponentOption,
} from 'echarts/components';
import { use } from 'echarts/core';
import type { ComposeOption } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import VChart from 'vue-echarts';
import { Card } from 'primevue';

use([
  CanvasRenderer,
  HeatmapChart,
  GridComponent,
  TooltipComponent,
  VisualMapComponent,
]);

type ECOption = ComposeOption<
  | HeatmapSeriesOption
  | GridComponentOption
  | TooltipComponentOption
  | VisualMapComponentOption
>;

interface DensityCell {
  day_of_week: number;
  time_period: number;
  workout_count: number;
}

const props = defineProps<{
  density: DensityCell[];
  theme?: string;
}>();

const days = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom'];
const periods = ['Mattina', 'Pomeriggio', 'Sera', 'Notte'];

const maximum = computed(() => {
  return Math.max(0, ...props.density.map((cell) => cell.workout_count));
});

const hasData = computed(() => maximum.value > 0);

const option = computed<ECOption>(() => ({
  tooltip: {
    position: 'top',
    formatter: (params) => {
      const item = Array.isArray(params) ? params[0] : params;
      const value = Array.isArray(item?.value) ? item.value : [];
      const day = days[Number(value[0])] ?? '';
      const period = periods[Number(value[1])] ?? '';
      const count = Number(value[2] ?? 0);

      return `${day} · ${period}<br/><strong>${count}</strong> ${count === 1 ? 'allenamento' : 'allenamenti'}`;
    },
  },
  grid: {
    left: 82,
    right: 18,
    top: 18,
    bottom: 64,
  },
  xAxis: {
    type: 'category',
    data: days,
    splitArea: { show: true },
  },
  yAxis: {
    type: 'category',
    data: periods,
    splitArea: { show: true },
  },
  visualMap: {
    min: 0,
    max: Math.max(1, maximum.value),
    calculable: true,
    orient: 'horizontal',
    left: 'center',
    bottom: 0,
    text: ['Più frequente', 'Meno frequente'],
  },
  series: [
    {
      type: 'heatmap',
      data: props.density.map((cell) => [
        cell.day_of_week,
        cell.time_period,
        cell.workout_count,
      ]),
      label: {
        show: true,
        formatter: (params) => {
          const value = Array.isArray(params.value) ? params.value : [];
          return String(value[2] ?? 0);
        },
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 8,
          shadowColor: 'rgba(0, 0, 0, 0.25)',
        },
      },
    },
  ],
}));
</script>

<style scoped>
.chart-card {
  min-width: 0;
}

.density-chart {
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
  .density-chart,
  .chart-empty {
    height: 19rem;
    min-height: 19rem;
  }
}
</style>
