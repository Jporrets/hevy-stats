<template>
  <Card class="chart-card">
    <template #title>Ritmo settimanale</template>
    <template #subtitle>Media calcolata sul periodo selezionato</template>
    <template #content>
      <VChart
        v-if="hasData"
        :option="option"
        :theme="theme"
        autoresize
        class="analysis-chart"
      />
      <div v-else class="chart-empty">Nessun dato da visualizzare.</div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { BarChart } from 'echarts/charts';
import type { BarSeriesOption } from 'echarts/charts';
import { GridComponent, TooltipComponent } from 'echarts/components';
import type { GridComponentOption, TooltipComponentOption } from 'echarts/components';
import { use } from 'echarts/core';
import type { ComposeOption } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import VChart from 'vue-echarts';
import { Card } from 'primevue';

use([CanvasRenderer, BarChart, GridComponent, TooltipComponent]);

type ECOption = ComposeOption<
  BarSeriesOption | GridComponentOption | TooltipComponentOption
>;

interface WeeklyMetrics {
  rawSets: number;
  weightedSets: number;
  directWorkouts: number;
}

const props = defineProps<{
  metrics: WeeklyMetrics;
  hasData: boolean;
  theme?: string;
}>();

const option = computed<ECOption>(() => ({
  tooltip: { trigger: 'axis' },
  grid: { left: 8, right: 24, top: 16, bottom: 16, containLabel: true },
  xAxis: {
    type: 'value',
    min: 0,
  },
  yAxis: {
    type: 'category',
    data: ['Allenamenti diretti', 'Serie ponderate', 'Serie coinvolte'],
  },
  series: [
    {
      type: 'bar',
      barMaxWidth: 34,
      label: {
        show: true,
        position: 'right',
        formatter: '{c}',
      },
      data: [
        Number(props.metrics.directWorkouts.toFixed(2)),
        Number(props.metrics.weightedSets.toFixed(1)),
        Number(props.metrics.rawSets.toFixed(1)),
      ],
    },
  ],
}));
</script>

<style scoped>
.chart-card {
  min-width: 0;
}

.analysis-chart {
  width: 100%;
  height: 21rem;
}

.chart-empty {
  min-height: 21rem;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}

@media (max-width: 639px) {
  .analysis-chart,
  .chart-empty {
    height: 18rem;
    min-height: 18rem;
  }
}
</style>
