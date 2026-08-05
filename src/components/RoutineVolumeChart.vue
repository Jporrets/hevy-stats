<!--
  ROUTINE VOLUME CHART (Line Chart)
  Source: routineGenericHistory(routineTitle)
  Displays one of: volume_load, duration_seconds, average_rpe — per workout session chronologically.
  prop `metric` controls which field is charted.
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
import { LineChart } from 'echarts/charts';
import { GridComponent, TooltipComponent } from 'echarts/components';

use([CanvasRenderer, LineChart, GridComponent, TooltipComponent]);

const props = defineProps<{
  metric: string; // 'volume_load' | 'duration_seconds' | 'average_rpe'
}>();

// TODO: Replace with routineGenericHistory(routineTitle)
// Each entry maps to one session row from the repository
const mockHistory = [
  { start_time: '10 Dic', volume_load: 8200, duration_seconds: 3900, average_rpe: 7.2 },
  { start_time: '14 Dic', volume_load: 9100, duration_seconds: 4200, average_rpe: 7.8 },
  { start_time: '18 Dic', volume_load: 8700, duration_seconds: 4000, average_rpe: 7.5 },
  { start_time: '22 Dic', volume_load: 7400, duration_seconds: 3600, average_rpe: 6.9 },
  { start_time: '28 Dic', volume_load: 9400, duration_seconds: 4500, average_rpe: 8.0 },
  { start_time: '3 Gen',  volume_load: 9800, duration_seconds: 4700, average_rpe: 8.2 },
  { start_time: '7 Gen',  volume_load: 10200, duration_seconds: 4800, average_rpe: 8.5 },
];

const yFormatter = computed(() => {
  if (props.metric === 'volume_load') return (v: number) => `${(v / 1000).toFixed(1)}k`;
  if (props.metric === 'duration_seconds') return (v: number) => `${Math.round(v / 60)}m`;
  return (v: number) => v.toFixed(1);
});

const tooltipFormatter = computed(() => (params: any) => {
  const p = params[0];
  let val = p.value;
  if (props.metric === 'volume_load') val = `${(val / 1000).toFixed(1)}k kg`;
  else if (props.metric === 'duration_seconds') val = `${Math.round(val / 60)} min`;
  else val = `RPE ${val.toFixed(1)}`;
  return `${p.name}<br><strong>${val}</strong>`;
});

const seriesData = computed(() =>
  mockHistory.map(h => (h as any)[props.metric])
);

const option = computed(() => ({
  tooltip: {
    trigger: 'axis',
    backgroundColor: '#1e293b',
    borderColor: '#334155',
    textStyle: { color: '#f8fafc', fontSize: 12 },
    formatter: tooltipFormatter.value,
  },
  grid: { top: 15, left: 52, right: 12, bottom: 24 },
  xAxis: {
    type: 'category',
    data: mockHistory.map(h => h.start_time),
    axisLine: { lineStyle: { color: '#334155' } },
    axisLabel: { color: '#64748b', fontSize: 11 },
    splitLine: { show: false },
  },
  yAxis: {
    type: 'value',
    axisLabel: { color: '#64748b', fontSize: 11, formatter: yFormatter.value },
    splitLine: { lineStyle: { color: '#1e293b' } },
    axisLine: { show: false },
  },
  series: [{
    data: seriesData.value,
    type: 'line',
    smooth: 0.3,
    symbol: 'circle',
    symbolSize: 5,
    itemStyle: { color: '#3b82f6', borderWidth: 2, borderColor: '#1e293b' },
    lineStyle: { width: 2, color: '#3b82f6' },
    areaStyle: {
      color: {
        type: 'linear', x: 0, y: 0, x2: 0, y2: 1,
        colorStops: [
          { offset: 0, color: 'rgba(59,130,246,0.2)' },
          { offset: 1, color: 'rgba(59,130,246,0)' }
        ]
      }
    }
  }]
}));
</script>

<style scoped>
.chart { height: 220px; }
</style>
