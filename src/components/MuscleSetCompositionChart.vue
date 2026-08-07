<template>
  <Card class="chart-card">
    <template #title>Ruolo nelle serie</template>
    <template #subtitle>Serie primarie e secondarie ricavate dal peso 1× / 0,5×</template>
    <template #content>
      <VChart
        v-if="hasData"
        :option="option"
        :theme="theme"
        autoresize
        class="analysis-chart"
      />
      <div v-else class="chart-empty">Nessuna serie attribuibile nel periodo.</div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { PieChart } from 'echarts/charts';
import type { PieSeriesOption } from 'echarts/charts';
import { LegendComponent, TooltipComponent } from 'echarts/components';
import type { LegendComponentOption, TooltipComponentOption } from 'echarts/components';
import { use } from 'echarts/core';
import type { ComposeOption } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import VChart from 'vue-echarts';
import { Card } from 'primevue';

use([CanvasRenderer, PieChart, LegendComponent, TooltipComponent]);

type ECOption = ComposeOption<
  PieSeriesOption | LegendComponentOption | TooltipComponentOption
>;

const props = defineProps<{
  rawSets: number;
  weightedSets: number;
  theme?: string;
}>();

const primarySets = computed(() => {
  return Math.max(0, Math.round((2 * props.weightedSets) - props.rawSets));
});

const secondarySets = computed(() => {
  return Math.max(0, Math.round(2 * (props.rawSets - props.weightedSets)));
});

const hasData = computed(() => {
  return primarySets.value > 0 || secondarySets.value > 0;
});

const option = computed<ECOption>(() => ({
  tooltip: { trigger: 'item' },
  legend: { bottom: 0 },
  series: [
    {
      type: 'pie',
      radius: ['52%', '74%'],
      center: ['50%', '44%'],
      label: {
        formatter: '{b}\n{c} serie',
      },
      data: [
        { name: 'Primarie', value: primarySets.value },
        { name: 'Secondarie', value: secondarySets.value },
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
