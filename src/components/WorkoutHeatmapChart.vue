<!--
  WORKOUT HEATMAP CHART
  Source: routineHourlyDensity(routineTitle) → { day_of_week: 0-6, time_period: 0-3, workout_count }
  day_of_week: 0=Mon, ..., 6=Sun
  time_period: 0=Mattina(5-12), 1=Pomeriggio(12-17), 2=Sera(17-21), 3=Notte(21-5)
-->
<template>
  <Card>
    <template #title>{{ props.title }}</template>
    <template #subtitle> {{ props.subtitle }}</template>
    <template #content>
      <v-chart v-if="hasData" class="chart" :option="option" autoresize />
      <div v-else>Non ci sono abbastanza esecuzioni da mostrare</div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { HeatmapChart } from 'echarts/charts';
import { GridComponent, TooltipComponent, VisualMapComponent } from 'echarts/components';
import { Card } from 'primevue';

use([CanvasRenderer, HeatmapChart, GridComponent, TooltipComponent, VisualMapComponent]);

const props = defineProps<{
  title: string,
  subtitle: string,
  heatmapData?: { day_of_week: number, time_period: number, workout_count: number }[]
}>();

const days = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom'];
const timePeriods = ['Mattina', 'Pomeriggio', 'Sera', 'Notte'];

// Build full 7×4 grid (guaranteed shape regardless of missing cells, matching routineHourlyDensity output)
const chartData = computed(() => {
  const grid: [number, number, number][] = [];
  const sourceData = props.heatmapData || [];
  for (let d = 0; d < 7; d++) {
    for (let t = 0; t < 4; t++) {
      const match = sourceData.find(r => r.day_of_week === d && r.time_period === t);
      grid.push([t, d, match ? match.workout_count : 0]);
    }
  }
  return grid;
});

const hasData = computed(() => {

  if (!props.heatmapData) {
    return false
  }

  let max = 0;
  for (const stat of props.heatmapData) {
    max = Math.max(max, stat.workout_count)
  }
  return max ? true : false; // works because 0 is falsy in JS
});

const option = computed(() => ({
  tooltip: {
    trigger: 'item',
    backgroundColor: '#1e293b',
    borderColor: '#334155',
    textStyle: { color: '#f8fafc', fontSize: 12 },
    formatter: (p: any) => {
      const [t, d, count] = p.value;
      return `<strong>${days[d]}</strong> · ${timePeriods[t]}<br>Allenamenti: <strong>${count}</strong>`;
    }
  },
  grid: { top: 10, left: 80, right: 60, bottom: 30 },
  xAxis: {
    type: 'category',
    data: timePeriods,
    axisLine: { lineStyle: { color: '#334155' } },
    axisLabel: { color: '#64748b', fontSize: 11 },
    splitLine: { show: false },
  },
  yAxis: {
    type: 'category',
    data: days,
    axisLine: { lineStyle: { color: '#334155' } },
    axisLabel: { color: '#64748b', fontSize: 11 },
    splitLine: { show: false },
  },
  visualMap: {
    min: 0, max: 10,
    show: false,
    inRange: {
      color: ['#1e293b', '#1e3a5f', '#1d4ed8', '#3b82f6', '#93c5fd']
    }
  },
  series: [{
    type: 'heatmap',
    data: chartData.value,
    itemStyle: { borderColor: '#0f172a', borderWidth: 2, borderRadius: 3 },
    emphasis: {
      itemStyle: { borderColor: '#60a5fa', borderWidth: 2 }
    }
  }]
}));
</script>

<style scoped>
.chart {
  height: 240px;
}
</style>
