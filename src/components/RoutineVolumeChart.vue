<!--
  ROUTINE VOLUME CHART (Line Chart)
  Source: routineGenericHistory(routineTitle)
  Displays one of: volume_load, duration_seconds, average_rpe — per workout session chronologically.
  prop `metric` controls which field is charted.
-->
<template>
  <v-chart v-if="history.length" class="chart" :option="option" autoresize />
  <Message v-else severity="secondary" :closable="false">Nessuna esecuzione disponibile.</Message>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { LineChart } from 'echarts/charts';
import { GridComponent, TooltipComponent } from 'echarts/components';
import { Message } from 'primevue';

use([CanvasRenderer, LineChart, GridComponent, TooltipComponent]);

const props = defineProps<{
  metric: 'volume_load' | 'duration_seconds' | 'average_rpe';
  history: Array<{
    start_time: string;
    volume_load: number;
    duration_seconds: number;
    average_rpe: number | null;
  }>;
}>();

const yFormatter = computed(() => {
  if (props.metric === 'volume_load') return (v: number) => `${(v / 1000).toFixed(1)}k`;
  if (props.metric === 'duration_seconds') return (v: number) => `${Math.round(v / 60)}m`;
  return (v: number) => v.toFixed(1);
});

const tooltipFormatter = computed(() => (params: Array<{ name: string; value: number }>) => {
  const p = params[0];
  const val = props.metric === 'volume_load'
    ? `${(p.value / 1000).toFixed(1)}k kg`
    : props.metric === 'duration_seconds'
      ? `${Math.round(p.value / 60)} min`
      : `RPE ${p.value.toFixed(1)}`;
  return `${p.name}<br><strong>${val}</strong>`;
});

const seriesData = computed(() =>
  props.history.map((entry) => entry[props.metric] ?? 0)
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
    data: props.history.map((entry) => entry.start_time),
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
