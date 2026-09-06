<template>
  <Card>
    <template #title>Andamento Peso e Grasso Corporeo</template>
    <template #content>
      <div class="h-full w-full">
        <v-chart class="chart" :option="option" autoresize />
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card } from 'primevue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { LineChart } from 'echarts/charts';
import { GridComponent, TooltipComponent, LegendComponent, DataZoomComponent } from 'echarts/components';
use([CanvasRenderer, LineChart, GridComponent, TooltipComponent, LegendComponent, DataZoomComponent]);

export interface MeasurementTrendPoint {
  date: string;
  weightKg?: number;
  fatPercent?: number;
}

const props = defineProps<{
  data: MeasurementTrendPoint[];
}>();

const option = computed(() => {
  // data is ordered by date DESC, so reverse it for the chronological chart
  const reversed = [...props.data].reverse();
  const dates = reversed.map(m => m.date.substring(0, 10));
  const weights = reversed.map(m => m.weightKg ?? null);
  const fats = reversed.map(m => m.fatPercent ?? null);

  return {
    tooltip: {
      trigger: 'axis',
      backgroundColor: '#1e293b',
      borderColor: '#334155',
      textStyle: { color: '#f8fafc', fontSize: 12 },
    },
    legend: {
      data: ['Peso (kg)', 'Grasso (%)'],
      textStyle: { color: '#f8fafc' }
    },
    dataZoom: [
      {
        type: 'inside',
        start: 0,
        end: 100
      }
    ],
    grid: { top: 40, left: 50, right: 50, bottom: 24 },
    xAxis: {
      type: 'category',
      data: dates,
      axisLine: { lineStyle: { color: '#334155' } },
      axisLabel: { color: '#64748b', fontSize: 11 },
      splitLine: { show: false },
    },
    yAxis: [
      {
        type: 'value',
        name: 'Peso',
        nameTextStyle: { color: '#64748b' },
        axisLabel: {
          color: '#64748b', fontSize: 11,
          formatter: '{value} kg'
        },
        splitLine: { lineStyle: { color: '#1e293b', type: 'solid' } },
        min: 'dataMin',
        max: 'dataMax'
      },
      {
        type: 'value',
        name: 'Grasso',
        nameTextStyle: { color: '#64748b' },
        axisLabel: {
          color: '#64748b', fontSize: 11,
          formatter: '{value} %'
        },
        splitLine: { show: false },
        min: 'dataMin',
        max: 'dataMax'
      }
    ],
    series: [
      {
        name: 'Peso (kg)',
        data: weights,
        type: 'line',
        smooth: 0.4,
        yAxisIndex: 0,
        itemStyle: { color: '#3b82f6' },
        lineStyle: { width: 2.5, color: '#3b82f6' },
      },
      {
        name: 'Grasso (%)',
        data: fats,
        type: 'line',
        smooth: 0.4,
        yAxisIndex: 1,
        itemStyle: { color: '#ef4444' },
        lineStyle: { width: 2.5, color: '#ef4444' },
      }
    ]
  };
});
</script>

<style scoped>
.chart { height: 350px; }
</style>
