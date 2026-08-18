<template>
  <div class="flex flex-col gap-4">
    <!-- Chart -->
    <Message v-if="!data.length" severity="secondary" :closable="false">Nessun dato disponibile per questo periodo.</Message>
    <v-chart v-else class="chart" :option="option" autoresize />
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { LineChart } from 'echarts/charts';
import { GridComponent, TooltipComponent, LegendComponent } from 'echarts/components';
import { formatKg } from '../utils/formatters';
import { Message } from 'primevue';

use([CanvasRenderer, LineChart, GridComponent, TooltipComponent, LegendComponent]);

type PerformanceRecord = {
    workout_date: string;
    max_weight: number | null;
    session_volume: number | null;
    e1rm_epley: number | null;
};

const props = defineProps<{
    data: PerformanceRecord[];
    metric: string;
}>();

const option = computed(() => {
    const metricData = props.data.map(d => d[props.metric as keyof PerformanceRecord]);
    const dates = props.data.map(d => {
        const parts = d.workout_date.split('-');
        if (parts.length === 3) return `${parts[2]}/${parts[1]}`;
        return d.workout_date;
    });
    
    let tooltipFormatter = (params: any) => {
      const p = params[0];
      if (p.value == null) return `${p.name}<br><strong>N/D</strong>`;
      return `${p.name}<br><strong>${formatKg(Number(p.value))}</strong>`;
    };
    
    return {
      tooltip: {
        trigger: 'axis',
        backgroundColor: '#1e293b',
        borderColor: '#334155',
        textStyle: { color: '#f8fafc', fontSize: 12 },
        formatter: tooltipFormatter
      },
      grid: { top: 20, left: 50, right: 20, bottom: 24 },
      xAxis: {
        type: 'category',
        data: dates,
        axisLabel: { color: '#64748b', fontSize: 11 },
        axisLine: { lineStyle: { color: '#334155' } },
        splitLine: { show: false },
      },
      yAxis: {
        type: 'value',
        scale: true,
        axisLabel: { color: '#64748b', fontSize: 11, formatter: (v: number) => `${v}kg` },
        splitLine: { lineStyle: { color: '#1e293b' } },
        axisLine: { show: false },
      },
      series: [{
        data: metricData,
        type: 'line',
        symbol: 'circle',
        symbolSize: 6,
        itemStyle: {
          color: '#3b82f6',
        },
        lineStyle: {
            color: '#3b82f6',
            width: 3
        },
        areaStyle: {
            color: 'rgba(59, 130, 246, 0.1)'
        }
      }]
    };
});
</script>

<style scoped>
.chart { height: 300px; }
</style>
