<template>
  <Card>
    <template #title>
      <div class="flex flex-wrap items-center justify-between gap-3">
        <span class="text-base font-semibold text-white tracking-tight">Andamento Peso e Grasso Corporeo</span>
        <div v-if="stats && stats.days > 0" class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-800/80 border border-slate-700/60 text-xs text-slate-300 font-medium">
          <i class="pi pi-calendar text-[11px] text-primary"></i>
          <span>{{ stats.startDate }}</span>
          <span class="text-slate-500">&rarr;</span>
          <span>{{ stats.endDate }}</span>
          <span class="text-slate-500">&bull;</span>
          <span class="text-slate-400">{{ stats.days }} gg</span>
        </div>
      </div>
    </template>
    <template #content>
      <!-- Stats cards summary in selected range -->
      <div v-if="stats" class="grid grid-cols-2 lg:grid-cols-4 gap-3 mb-4">
        <!-- Variazione Peso Totale -->
        <div class="rounded-xl border border-slate-700/50 bg-slate-800/40 p-3 flex flex-col gap-1.5">
          <div class="flex items-center justify-between">
            <span class="text-[0.68rem] font-semibold tracking-wider text-slate-400 uppercase">Δ Peso</span>
            <span class="w-2 h-2 rounded-full bg-blue-500"></span>
          </div>
          <div class="text-lg sm:text-xl font-bold tracking-tight text-white flex items-baseline gap-1 tabular-nums">
            <i :class="getDeltaIcon(stats.weightDelta)" class="text-xs text-slate-400"></i>
            <span>{{ formatNumber(stats.weightDelta) }}</span>
            <span class="text-xs font-normal text-slate-400">kg</span>
          </div>
        </div>

        <!-- Tasso Settimanale Peso -->
        <div class="rounded-xl border border-slate-700/50 bg-slate-800/40 p-3 flex flex-col gap-1.5">
          <div class="flex items-center justify-between">
            <span class="text-[0.68rem] font-semibold tracking-wider text-slate-400 uppercase">Tasso Peso</span>
            <i class="pi pi-bolt text-xs text-slate-400"></i>
          </div>
          <div class="text-lg sm:text-xl font-bold tracking-tight text-white flex items-baseline gap-1 tabular-nums">
            <i :class="getDeltaIcon(stats.weightWeeklyRate)" class="text-xs text-slate-400"></i>
            <span>{{ formatNumber(stats.weightWeeklyRate) }}</span>
            <span class="text-xs font-normal text-slate-400">kg/sett</span>
          </div>
        </div>

        <!-- Variazione Grasso Totale -->
        <div v-if="stats.fatDelta !== null" class="rounded-xl border border-slate-700/50 bg-slate-800/40 p-3 flex flex-col gap-1.5">
          <div class="flex items-center justify-between">
            <span class="text-[0.68rem] font-semibold tracking-wider text-slate-400 uppercase">Δ Grasso</span>
            <span class="w-2 h-2 rounded-full bg-red-500"></span>
          </div>
          <div class="text-lg sm:text-xl font-bold tracking-tight text-white flex items-baseline gap-1 tabular-nums">
            <i :class="getDeltaIcon(stats.fatDelta)" class="text-xs text-slate-400"></i>
            <span>{{ formatNumber(stats.fatDelta) }}</span>
            <span class="text-xs font-normal text-slate-400">%</span>
          </div>
        </div>

        <!-- Tasso Settimanale Grasso -->
        <div v-if="stats.fatWeeklyRate !== null" class="rounded-xl border border-slate-700/50 bg-slate-800/40 p-3 flex flex-col gap-1.5">
          <div class="flex items-center justify-between">
            <span class="text-[0.68rem] font-semibold tracking-wider text-slate-400 uppercase">Tasso Grasso</span>
            <i class="pi pi-chart-line text-xs text-slate-400"></i>
          </div>
          <div class="text-lg sm:text-xl font-bold tracking-tight text-white flex items-baseline gap-1 tabular-nums">
            <i :class="getDeltaIcon(stats.fatWeeklyRate)" class="text-xs text-slate-400"></i>
            <span>{{ formatNumber(stats.fatWeeklyRate) }}</span>
            <span class="text-xs font-normal text-slate-400">%/sett</span>
          </div>
        </div>
      </div>

      <div class="h-full w-full">
        <v-chart class="chart" :option="option" autoresize @datazoom="onDataZoom" />
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue';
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

// Zoom bounds: can be date string (e.g. '2024-01-01') or timestamp from ECharts time axis
const zoomStart = ref<number | string | null>(null);
const zoomEnd = ref<number | string | null>(null);

const chronologicalData = computed(() => {
  return [...props.data].reverse();
});

interface DataZoomEvent {
  start?: number;
  end?: number;
  startValue?: number | string;
  endValue?: number | string;
  batch?: Array<{
    start?: number;
    end?: number;
    startValue?: number | string;
    endValue?: number | string;
  }>;
}

const onDataZoom = (event: DataZoomEvent) => {
  const item = event.batch?.[0] ?? event;
  const { startValue, endValue, start, end } = item;

  if (startValue != null && endValue != null) {
    zoomStart.value = startValue;
    zoomEnd.value = endValue;
    return;
  }

  if (start != null && end != null && chronologicalData.value.length > 0) {
    const minTs = new Date(chronologicalData.value[0].date).getTime();
    const maxTs = new Date(chronologicalData.value[chronologicalData.value.length - 1].date).getTime();
    const range = maxTs - minTs;
    zoomStart.value = minTs + (range * start) / 100;
    zoomEnd.value = minTs + (range * end) / 100;
  }
};

const stats = computed(() => {
  const items = chronologicalData.value;
  if (!items.length) return null;

  const minTs = zoomStart.value !== null ? new Date(zoomStart.value).getTime() : -Infinity;
  const maxTs = zoomEnd.value !== null ? new Date(zoomEnd.value).getTime() : Infinity;

  const inWindow = items.filter(item => {
    const t = new Date(item.date).getTime();
    return t >= minTs && t <= maxTs;
  });

  const validWeights = inWindow.filter(item => item.weightKg !== undefined && item.weightKg !== null);
  const validFats = inWindow.filter(item => item.fatPercent !== undefined && item.fatPercent !== null);

  if (validWeights.length < 2 && validFats.length < 2) {
    return null;
  }

  const firstDateStr = inWindow[0].date.substring(0, 10);
  const lastDateStr = inWindow[inWindow.length - 1].date.substring(0, 10);
  const totalDays = Math.max(
    1,
    Math.round((new Date(lastDateStr).getTime() - new Date(firstDateStr).getTime()) / (1000 * 60 * 60 * 24))
  );
  const weeks = totalDays / 7;

  // Weight endpoint difference
  let weightDelta: number | null = null;
  let weightWeeklyRate: number | null = null;
  if (validWeights.length >= 2) {
    const firstW = validWeights[0].weightKg!;
    const lastW = validWeights[validWeights.length - 1].weightKg!;
    weightDelta = Math.round((lastW - firstW) * 100) / 100;
    weightWeeklyRate = weeks > 0 ? Math.round((weightDelta / weeks) * 100) / 100 : 0;
  }

  // Body fat endpoint difference
  let fatDelta: number | null = null;
  let fatWeeklyRate: number | null = null;
  if (validFats.length >= 2) {
    const firstF = validFats[0].fatPercent!;
    const lastF = validFats[validFats.length - 1].fatPercent!;
    fatDelta = Math.round((lastF - firstF) * 100) / 100;
    fatWeeklyRate = weeks > 0 ? Math.round((fatDelta / weeks) * 100) / 100 : 0;
  }

  return {
    startDate: firstDateStr,
    endDate: lastDateStr,
    days: totalDays,
    weightDelta,
    weightWeeklyRate,
    fatDelta,
    fatWeeklyRate
  };
});

const formatNumber = (value: number | null) => {
  if (value === null) return '-';
  const prefix = value > 0 ? '+' : '';
  return `${prefix}${value.toFixed(2)}`;
};

const getDeltaIcon = (value: number | null) => {
  if (value === null || value === 0) return 'pi pi-minus';
  return value > 0 ? 'pi pi-arrow-up' : 'pi pi-arrow-down';
};

const option = computed(() => {
  const reversed = chronologicalData.value;

  // Build [date, value] tuples so the time axis spaces points proportionally
  const weights = reversed
    .filter(m => m.weightKg != null)
    .map(m => [m.date.substring(0, 10), m.weightKg]);
  const fats = reversed
    .filter(m => m.fatPercent != null)
    .map(m => [m.date.substring(0, 10), m.fatPercent]);

  return {
    tooltip: {
      trigger: 'axis',
      confine: true,
      backgroundColor: '#1e293b',
      borderColor: '#334155',
      textStyle: { color: '#f8fafc', fontSize: 12 },
    },
    legend: {
      data: ['Peso (kg)', 'Grasso (%)'],
      top: 0,
      textStyle: { color: '#f8fafc' }
    },
    dataZoom: [
      {
        type: 'inside',
        xAxisIndex: 0,
        start: 0,
        end: 100
      },
      {
        type: 'slider',
        xAxisIndex: 0,
        start: 0,
        end: 100,
        height: 24,
        bottom: 8,
        borderColor: '#334155',
        backgroundColor: '#0f172a',
        fillerColor: 'rgba(59, 130, 246, 0.15)',
        dataBackground: {
          lineStyle: { color: '#334155' },
          areaStyle: { color: '#1e293b' },
        },
        selectedDataBackground: {
          lineStyle: { color: '#3b82f6' },
          areaStyle: { color: 'rgba(59, 130, 246, 0.2)' },
        },
        handleStyle: { color: '#3b82f6', borderColor: '#3b82f6' },
        moveHandleStyle: { color: '#3b82f6' },
        textStyle: { color: '#64748b', fontSize: 10 },
        brushSelect: false,
      }
    ],
    grid: { top: 40, left: 50, right: 50, bottom: 68 },
    xAxis: {
      type: 'time',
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
.chart {
  height: 400px;
}
</style>
