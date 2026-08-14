<!--
  BEST SET FOR REPS CHART (Bar Chart)
  Source: bestSetForReps(exerciseId) → { reps: number, weight_kg: number, rpe, set_type, workout_title, start_time }
  One bar per rep count showing the heaviest recorded set for that rep count.
-->
<template>
  <Message v-if="!data.length" severity="secondary" :closable="false">Nessun set pesato disponibile.</Message>
  <v-chart v-else class="chart" :option="option" autoresize />
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { BarChart } from 'echarts/charts';
import { GridComponent, TooltipComponent } from 'echarts/components';
import { bestSetForReps } from '../repositories/strenghtAnalysisRepository';
import { formatKg } from '../utils/formatters';
import { Message } from 'primevue';

use([CanvasRenderer, BarChart, GridComponent, TooltipComponent]);

const props = defineProps<{ exerciseId: number }>();

type BestSet = Awaited<ReturnType<typeof bestSetForReps>>[number];
const data = ref<BestSet[]>([]);

watch(() => props.exerciseId, async (exerciseId) => {
  data.value = await bestSetForReps([exerciseId]);
}, { immediate: true });

const option = computed(() => ({
  tooltip: {
    trigger: 'axis',
    backgroundColor: '#1e293b',
    borderColor: '#334155',
    textStyle: { color: '#f8fafc', fontSize: 12 },
    formatter: (params: any) => {
      const p = params[0];
      return `${p.name} rip.<br><strong>${formatKg(Number(p.value))}</strong>`;
    }
  },
  grid: { top: 10, left: 50, right: 10, bottom: 24 },
  xAxis: {
    type: 'category',
    data: data.value.map(d => d.reps),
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
    data: data.value.map(d => d.weight_kg),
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
