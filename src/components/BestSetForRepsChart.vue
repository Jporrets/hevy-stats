<!--
  BEST SET FOR REPS CHART (Bar Chart)
  Source: bestSetForReps(exerciseId) → { reps: number, weight_kg: number, rpe, set_type, workout_title, start_time }
  One bar per rep count showing the heaviest recorded set for that rep count.
-->
<template>
  <div class="h-full w-full">
    <v-chart class="chart" :option="option" autoresize />
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { BarChart } from 'echarts/charts';
import { GridComponent, TooltipComponent } from 'echarts/components';

use([CanvasRenderer, BarChart, GridComponent, TooltipComponent]);

const props = defineProps<{ exerciseId: number }>();

// TODO: Replace with bestSetForReps(props.exerciseId)
// Returns: [{ reps: number, weight_kg: number, rpe, set_type, workout_title, start_time }]
// Indexed by reps (1..9 for e1RM-eligible sets, but can include more)
const mockData: { reps: number; weight_kg: number }[] = [
  { reps: 1, weight_kg: 132 },
  { reps: 2, weight_kg: 127 },
  { reps: 3, weight_kg: 122 },
  { reps: 5, weight_kg: 115 },
  { reps: 6, weight_kg: 110 },
  { reps: 8, weight_kg: 102 },
  { reps: 10, weight_kg: 95 },
];

const option = computed(() => ({
  tooltip: {
    trigger: 'axis',
    backgroundColor: '#1e293b',
    borderColor: '#334155',
    textStyle: { color: '#f8fafc', fontSize: 12 },
    formatter: (params: any) => {
      const p = params[0];
      return `${p.name} rip.<br><strong>${p.value} kg</strong>`;
    }
  },
  grid: { top: 10, left: 50, right: 10, bottom: 24 },
  xAxis: {
    type: 'category',
    data: mockData.map(d => d.reps),
    axisLabel: { color: '#64748b', fontSize: 11, formatter: (v: number) => `${v}×` },
    axisLine: { lineStyle: { color: '#334155' } },
    splitLine: { show: false },
  },
  yAxis: {
    type: 'value',
    axisLabel: { color: '#64748b', fontSize: 11, formatter: (v: number) => `${v}kg` },
    splitLine: { lineStyle: { color: '#1e293b' } },
    axisLine: { show: false },
  },
  series: [{
    data: mockData.map(d => d.weight_kg),
    type: 'bar',
    barMaxWidth: 36,
    itemStyle: {
      color: '#3b82f6',
      borderRadius: [4, 4, 0, 0],
    },
    emphasis: {
      itemStyle: { color: '#60a5fa' }
    }
  }]
}));
</script>

<style scoped>
.chart { height: 200px; }
</style>
