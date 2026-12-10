<!--
  TREND LINE CHART
  Reusable ECharts line + area chart for time-bucketed metrics (volume, sets, reps).

  Props:
  - trendData: Array of `{ label: string; value: number; inProgress: boolean }` ordered chronologically.
  - valueType: 'volume' (default, formats with formatVolume + ' kg') | 'decimal' (formats with formatNumber + unit).
  - unit: Unit suffix shown in tooltips when valueType is 'decimal' (default: 'kg').
  - accentColor: Hex/CSS color for the solid line and area fill (default: '#3b82f6').

  In-progress (unfinished timeframe) handling:
  - Every point must explicitly specify `inProgress: boolean` (true when the bucket's end bound
    is still in the future relative to the current time).
  - The chart splits at the first in-progress point (`inProgressIndex > 0`):
    - Points `0 .. inProgressIndex - 1` render as a solid line.
    - The bridging segment from `inProgressIndex - 1` to `inProgressIndex` renders as a dashed line
      with `(in corso)` appended in the tooltip.
  - Any in-progress point is expected to be the final point in `trendData`.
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
import { formatNumber, formatVolume } from '../utils/formatters';

use([CanvasRenderer, LineChart, GridComponent, TooltipComponent]);

const props = withDefaults(
  defineProps<{
    trendData: { label: string; value: number; inProgress: boolean }[];
    valueType?: 'volume' | 'decimal';
    unit?: string;
    accentColor?: string;
  }>(),
  {
    valueType: 'volume',
    unit: 'kg',
    accentColor: '#3b82f6',
  },
);

const option = computed(() => {
  const data: { label: string; value: number; inProgress: boolean }[] = props.trendData?.length
    ? props.trendData
    : [{ label: '', value: 0, inProgress: false }];

  const inProgressIndex = data.findIndex(d => d.inProgress);
  const hasInProgress = inProgressIndex > 0;
  const dashedColor = props.accentColor === '#3b82f6' ? '#38bdf8' : props.accentColor;

  // Split into:
  // 1) Solid series: points up to (inProgressIndex - 1)
  // 2) Dashed bridging segment: from (inProgressIndex - 1) to inProgressIndex
  const solidData = hasInProgress
    ? data.map((d, idx) => (idx < inProgressIndex ? d.value : '-'))
    : data.map(d => d.value);

  const dashedData = hasInProgress
    ? data.map((d, idx) => (idx >= inProgressIndex - 1 ? d.value : '-'))
    : [];

  return {
    tooltip: {
      trigger: 'axis',
      backgroundColor: '#1e293b',
      borderColor: '#334155',
      textStyle: { color: '#f8fafc', fontSize: 12 },
      formatter: (params: any) => {
        const p = params[0];
        const item = data[p.dataIndex];
        const isCurrent = Boolean(item?.inProgress);
        const inProgressTag = isCurrent
          ? ' <span class="text-xs text-amber-400 font-normal">(in corso)</span>'
          : '';
        const valueLabel = props.valueType === 'volume'
          ? `${formatVolume(item.value)} kg`
          : `${formatNumber(item.value, 1)} ${props.unit}`;
        return `${p.name}${inProgressTag}<br><strong>${valueLabel}</strong>`;
      }
    },
    grid: { top: 20, left: 50, right: 20, bottom: 24 },
    xAxis: {
      type: 'category',
      data: data.map(d => d.label),
      axisLine: { lineStyle: { color: '#334155' } },
      axisLabel: { color: '#64748b', fontSize: 11 },
      splitLine: { show: false },
    },
    yAxis: {
      type: 'value',
      axisLabel: {
        color: '#64748b', fontSize: 11,
        formatter: (v: number) =>
          props.valueType === 'volume' ? formatVolume(v) : formatNumber(v, 1),
      },
      splitLine: { lineStyle: { color: '#1e293b', type: 'solid' } },
      axisLine: { show: false },
    },
    series: [
      {
        name: props.unit === 'kg' ? 'Volume' : props.unit,
        data: solidData,
        type: 'line',
        smooth: 0.4,
        symbol: 'circle',
        symbolSize: 6,
        itemStyle: { color: props.accentColor, borderWidth: 2, borderColor: '#1e293b' },
        lineStyle: { width: 2.5, color: props.accentColor, type: 'solid' },
        areaStyle: {
          color: props.accentColor,
          opacity: 0.16,
        }
      },
      ...(hasInProgress ? [{
        name: `${props.unit === 'kg' ? 'Volume' : props.unit} in corso`,
        data: dashedData,
        type: 'line',
        smooth: 0.4,
        symbol: 'circle',
        symbolSize: (_val: unknown, params: any) => params.dataIndex === inProgressIndex ? 7 : 0,
        itemStyle: { color: dashedColor, borderWidth: 2, borderColor: '#1e293b' },
        lineStyle: { width: 2.5, color: dashedColor, type: 'dashed' as const },
        areaStyle: {
          color: dashedColor,
          opacity: 0.1,
        }
      }] : [])
    ]
  };
});
</script>

<style scoped>
.chart {
  height: 260px;
}
</style>
