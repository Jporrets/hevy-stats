<template>
  <Card>
    <template #title>Attrezzatura utilizzata</template>
    <template #subtitle>Distribuzione delle serie nel periodo selezionato</template>
    <template #content>
      <div v-if="hasData" class="grid grid-cols-1 gap-5 lg:grid-cols-[minmax(0,1fr)_minmax(17rem,0.85fr)] lg:items-center">
        <v-chart class="chart" :option="option" autoresize />

        <ul class="max-h-72 space-y-2 overflow-y-auto pr-1" aria-label="Dettaglio per attrezzatura">
          <li v-for="item in sortedStats" :key="item.equipment" class="flex items-start gap-3">
            <span class="mt-3 h-2.5 w-2.5 shrink-0 rounded-full" :style="{ backgroundColor: colorFor(item.equipment) }" />
            <div class="min-w-0 flex-1">
              <div class="flex items-baseline justify-between gap-3">
                <p class="truncate text-sm font-medium">{{ formatEquipment(item.equipment) }}</p>
                <p class="shrink-0 text-sm font-semibold">{{ percentage(item.total_sets) }}%</p>
              </div>
              <p class="mt-0.5 text-xs text-muted-color">
                {{ formatNumber(item.total_sets, 0) }} serie · {{ formatNumber(item.exercise_count, 0) }} esercizi
                <template v-if="item.volume_load > 0"> · {{ formatVolume(item.volume_load) }} kg</template>
              </p>
            </div>
            <Button icon="pi pi-arrow-up-right" severity="secondary" variant="text" rounded
              :aria-label="`Apri gli esercizi con ${formatEquipment(item.equipment)}`"
              @click="openEquipmentDetails(item)" />
          </li>
        </ul>
      </div>
      <div v-else class="empty-state">Nessuna serie registrata nel periodo selezionato.</div>
    </template>
  </Card>

  <Drawer v-model:visible="detailsVisible" position="right" class="!w-full md:!w-[42rem]" block-scroll>
    <template #header>
      <div v-if="selectedStat">
        <h2 class="text-xl font-semibold">{{ formatEquipment(selectedStat.equipment) }}</h2>
        <p class="mt-1 text-sm text-muted-color">Esercizi svolti nel periodo selezionato</p>
      </div>
    </template>

    <div v-if="selectedStat" class="flex flex-col gap-5 pt-2">
      <div class="grid grid-cols-2 gap-3 sm:grid-cols-3">
        <Card>
          <template #content>
            <p class="text-sm text-muted-color">Serie</p>
            <p class="mt-1 text-xl font-semibold">{{ formatNumber(selectedStat.total_sets, 0) }}</p>
          </template>
        </Card>
        <Card>
          <template #content>
            <p class="text-sm text-muted-color">Esercizi</p>
            <p class="mt-1 text-xl font-semibold">{{ formatNumber(selectedStat.exercise_count, 0) }}</p>
          </template>
        </Card>
        <Card class="col-span-2 sm:col-span-1">
          <template #content>
            <p class="text-sm text-muted-color">Volume</p>
            <p class="mt-1 text-xl font-semibold">{{ selectedStat.volume_load > 0 ? `${formatVolume(selectedStat.volume_load)} kg` : '—' }}</p>
          </template>
        </Card>
      </div>

      <DataTable :value="selectedStat.exercises" data-key="exercise_id" striped-rows>
        <Column field="exercise_name" header="Esercizio" />
        <Column header="Tipo" style="min-width: 11rem">
          <template #body="{ data }">
            <Tag v-if="data.exercise_type" :value="formatExerciseType(data.exercise_type)" severity="secondary" />
          </template>
        </Column>
        <Column header="Serie" style="width: 6rem">
          <template #body="{ data }">{{ formatNumber(data.total_sets, 0) }}</template>
        </Column>
        <Column header="Allenamenti" style="width: 8rem">
          <template #body="{ data }">{{ formatNumber(data.workout_count, 0) }}</template>
        </Column>
        <Column header="Volume" style="width: 8rem">
          <template #body="{ data }">{{ data.volume_load > 0 ? `${formatVolume(data.volume_load)} kg` : '—' }}</template>
        </Column>
      </DataTable>
    </div>
  </Drawer>
</template>

<script setup lang="ts">
import { computed, ref } from 'vue';
import { PieChart } from 'echarts/charts';
import { GraphicComponent, LegendComponent, TooltipComponent } from 'echarts/components';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { Button, Card, Column, DataTable, Drawer, Tag } from 'primevue';
import { formatEquipment, formatExerciseType, formatNumber, formatVolume } from '../utils/formatters';
import type { EquipmentExerciseStat, EquipmentTrainingStat } from '../repositories/equipmentAnalysisRepository';

use([CanvasRenderer, PieChart, GraphicComponent, LegendComponent, TooltipComponent]);

type EquipmentTrainingStatWithExercises = EquipmentTrainingStat & {
  exercises: EquipmentExerciseStat[];
};

const props = defineProps<{
  stats: EquipmentTrainingStatWithExercises[];
}>();

const colors = ['#60a5fa', '#34d399', '#fbbf24', '#a78bfa', '#fb7185', '#22d3ee', '#fb923c', '#818cf8', '#4ade80', '#f472b6'];

const sortedStats = computed(() => [...props.stats].sort((a, b) =>
  b.total_sets - a.total_sets || a.equipment.localeCompare(b.equipment, 'it'),
));
const totalSets = computed(() => sortedStats.value.reduce((sum, item) => sum + Number(item.total_sets), 0));
const hasData = computed(() => totalSets.value > 0);
const selectedStat = ref<EquipmentTrainingStatWithExercises | null>(null);
const detailsVisible = ref(false);

function openEquipmentDetails(stat: EquipmentTrainingStatWithExercises) {
  selectedStat.value = stat;
  detailsVisible.value = true;
}

function colorFor(equipment: string) {
  const index = sortedStats.value.findIndex(item => item.equipment === equipment);
  return colors[(index >= 0 ? index : 0) % colors.length];
}

function percentage(sets: number) {
  return totalSets.value ? Math.round((sets / totalSets.value) * 100) : 0;
}

const tooltipColors = computed(() => {
  if (typeof window === 'undefined') {
    return {
      background: '#1e293b',
      border: '#334155',
      text: '#f8fafc',
      muted: '#94a3b8',
    };
  }
  const styles = getComputedStyle(document.documentElement);
  return {
    background: styles.getPropertyValue('--p-content-background').trim() || '#1e293b',
    border: styles.getPropertyValue('--p-content-border-color').trim() || '#334155',
    text: styles.getPropertyValue('--p-text-color').trim() || '#f8fafc',
    muted: styles.getPropertyValue('--p-text-muted-color').trim() || '#94a3b8',
  };
});

const option = computed(() => ({
  color: colors,
  tooltip: {
    trigger: 'item',
    backgroundColor: tooltipColors.value.background,
    borderColor: tooltipColors.value.border,
    textStyle: { color: tooltipColors.value.text, fontSize: 12 },
    formatter: (params: { name: string; value: number; percent: number }) =>
      `<strong>${params.name}</strong><br>Serie: <strong>${formatNumber(params.value, 0)}</strong> (${params.percent}%)`,
  },
  graphic: [
    {
      type: 'group',
      left: 'center',
      top: 'center',
      children: [
        {
          type: 'text',
          style: {
            text: formatNumber(totalSets.value, 0),
            textAlign: 'center',
            fill: tooltipColors.value.text,
            fontSize: 22,
            fontWeight: 700,
          },
          left: 'center',
          top: -12,
        },
        {
          type: 'text',
          style: {
            text: 'serie totali',
            textAlign: 'center',
            fill: tooltipColors.value.muted,
            fontSize: 12,
          },
          left: 'center',
          top: 14,
        },
      ],
    },
  ],
  series: [{
    type: 'pie',
    radius: ['52%', '76%'],
    center: ['50%', '50%'],
    avoidLabelOverlap: true,
    label: { show: false },
    emphasis: { scale: true, scaleSize: 6 },
    data: sortedStats.value.map(item => ({
      name: formatEquipment(item.equipment),
      value: item.total_sets,
    })),
  }],
}));
</script>

<style scoped>
.chart {
  height: 19rem;
}

.empty-state {
  min-height: 16rem;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}

@media (max-width: 639px) {
  .chart {
    height: 16rem;
  }
}
</style>
