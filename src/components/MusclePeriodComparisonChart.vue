<template>
  <Card class="chart-card">
    <template #title>Confronto con il periodo precedente</template>
    <template #subtitle>
      {{ previousPeriodLabel || 'Periodo precedente della stessa durata' }}
    </template>

    <template #content>
      <div v-if="hasData" class="comparison-content">
        <div class="comparison-summary" aria-label="Riepilogo del confronto">
          <div
            v-for="metric in comparisonMetrics"
            :key="metric.key"
            class="comparison-metric"
          >
            <div class="comparison-metric__header">
              <span>{{ metric.label }}</span>
              <span
                class="comparison-metric__delta"
                :class="`comparison-metric__delta--${metric.deltaType}`"
              >
                {{ metric.deltaLabel }}
              </span>
            </div>

            <div class="comparison-metric__values">
              <div>
                <small>Precedente</small>
                <strong>{{ metric.previousLabel }}</strong>
              </div>

              <i class="pi pi-arrow-right" aria-hidden="true" />

              <div>
                <small>Selezionato</small>
                <strong>{{ metric.currentLabel }}</strong>
              </div>
            </div>
          </div>
        </div>

        <p class="chart-note">
          Ogni coppia di barre è scalata sulla propria metrica: confronta le proporzioni,
          mentre i valori reali sono riportati sopra.
        </p>

        <VChart
          :option="option"
          :theme="theme"
          autoresize
          class="analysis-chart"
          aria-label="Confronto tra periodo selezionato e periodo precedente"
        />
      </div>

      <div v-else class="chart-empty">
        Nessun dato nel periodo selezionato né in quello precedente.
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { BarChart } from 'echarts/charts';
import type { BarSeriesOption } from 'echarts/charts';
import {
  GridComponent,
  LegendComponent,
  TooltipComponent,
} from 'echarts/components';
import type {
  GridComponentOption,
  LegendComponentOption,
  TooltipComponentOption,
} from 'echarts/components';
import { use } from 'echarts/core';
import type { ComposeOption } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import VChart from 'vue-echarts';
import { Card } from 'primevue';

use([
  CanvasRenderer,
  BarChart,
  GridComponent,
  LegendComponent,
  TooltipComponent,
]);

type ECOption = ComposeOption<
  | BarSeriesOption
  | GridComponentOption
  | LegendComponentOption
  | TooltipComponentOption
>;

interface MuscleMetrics {
  volumeLoad: number;
  rawSets: number;
  weightedSets: number;
  directWorkouts: number;
}

type MetricKey = keyof MuscleMetrics;
type DeltaType = 'up' | 'down' | 'same' | 'new';

interface MetricDefinition {
  key: MetricKey;
  label: string;
  format: (value: number) => string;
}

const props = defineProps<{
  current: MuscleMetrics | null;
  previous: MuscleMetrics | null;
  previousPeriodLabel?: string;
  theme?: string;
}>();

const metricDefinitions: MetricDefinition[] = [
  {
    key: 'volumeLoad',
    label: 'Volume attribuito',
    format: (value) => `${Math.round(value).toLocaleString('it-IT')} kg`,
  },
  {
    key: 'weightedSets',
    label: 'Serie ponderate',
    format: (value) => value.toLocaleString('it-IT', { maximumFractionDigits: 1 }),
  },
  {
    key: 'rawSets',
    label: 'Serie coinvolte',
    format: (value) => Math.round(value).toLocaleString('it-IT'),
  },
  {
    key: 'directWorkouts',
    label: 'Allenamenti diretti',
    format: (value) => Math.round(value).toLocaleString('it-IT'),
  },
];

const comparisonMetrics = computed(() => {
  return metricDefinitions.map((definition) => {
    const current = Math.max(0, props.current?.[definition.key] ?? 0);
    const previous = Math.max(0, props.previous?.[definition.key] ?? 0);
    const scale = Math.max(current, previous, 1);

    let deltaLabel = '0%';
    let deltaType: DeltaType = 'same';

    if (previous === 0 && current > 0) {
      deltaLabel = 'Nuovo';
      deltaType = 'new';
    } else if (previous > 0) {
      const delta = ((current - previous) / previous) * 100;
      const roundedDelta = Number(delta.toFixed(1));

      deltaLabel = `${roundedDelta > 0 ? '+' : ''}${roundedDelta.toLocaleString('it-IT')}%`;
      deltaType = roundedDelta > 0 ? 'up' : roundedDelta < 0 ? 'down' : 'same';
    }

    return {
      key: definition.key,
      label: definition.label,
      current,
      previous,
      currentLabel: definition.format(current),
      previousLabel: definition.format(previous),
      currentShare: (current / scale) * 100,
      previousShare: (previous / scale) * 100,
      deltaLabel,
      deltaType,
    };
  });
});

const hasData = computed(() => {
  return comparisonMetrics.value.some((metric) => {
    return metric.current > 0 || metric.previous > 0;
  });
});

const chartColors = computed(() => {
  const isDark = props.theme === 'dark';

  if (typeof window === 'undefined') {
    return {
      current: isDark ? '#60a5fa' : '#2563eb',
      previous: isDark ? '#94a3b8' : '#64748b',
      divider: isDark ? '#475569' : '#cbd5e1',
    };
  }

  const styles = getComputedStyle(document.documentElement);

  return {
    current:
      styles.getPropertyValue('--p-primary-color').trim() ||
      (isDark ? '#60a5fa' : '#2563eb'),
    previous:
      styles.getPropertyValue('--p-text-muted-color').trim() ||
      (isDark ? '#94a3b8' : '#64748b'),
    divider:
      styles.getPropertyValue('--p-content-border-color').trim() ||
      (isDark ? '#475569' : '#cbd5e1'),
  };
});

const option = computed<ECOption>(() => ({
  animationDuration: 450,
  tooltip: {
    trigger: 'axis',
    axisPointer: { type: 'shadow' },
    formatter: (params) => {
      const entries = Array.isArray(params) ? params : [params];
      const metric = comparisonMetrics.value[entries[0]?.dataIndex ?? 0];

      if (!metric) {
        return '';
      }

      return [
        `<strong>${metric.label}</strong>`,
        `Periodo selezionato: <strong>${metric.currentLabel}</strong>`,
        `Periodo precedente: ${metric.previousLabel}`,
        `Variazione: ${metric.deltaLabel}`,
      ].join('<br>');
    },
  },
  legend: {
    top: 0,
    data: ['Periodo precedente', 'Periodo selezionato'],
  },
  grid: {
    left: 8,
    right: 8,
    top: 48,
    bottom: 8,
    containLabel: true,
  },
  xAxis: {
    type: 'value',
    min: -100,
    max: 100,
    axisLabel: { show: false },
    axisLine: { show: false },
    axisTick: { show: false },
    splitLine: { show: false },
  },
  yAxis: {
    type: 'category',
    inverse: true,
    data: comparisonMetrics.value.map((metric) => metric.label),
    axisTick: { show: false },
    axisLine: {
      show: true,
      onZero: true,
      lineStyle: {
        color: chartColors.value.divider,
      },
    },
    axisLabel: {
      margin: 14,
    },
  },
  series: [
    {
      name: 'Periodo precedente',
      type: 'bar',
      stack: 'comparison',
      barWidth: 22,
      itemStyle: {
        color: chartColors.value.previous,
        opacity: 0.58,
        borderRadius: [5, 0, 0, 5],
      },
      emphasis: { focus: 'series' },
      data: comparisonMetrics.value.map((metric) => -metric.previousShare),
    },
    {
      name: 'Periodo selezionato',
      type: 'bar',
      stack: 'comparison',
      barWidth: 22,
      itemStyle: {
        color: chartColors.value.current,
        borderRadius: [0, 5, 5, 0],
      },
      emphasis: { focus: 'series' },
      data: comparisonMetrics.value.map((metric) => metric.currentShare),
    },
  ],
}));
</script>

<style scoped>
.chart-card {
  min-width: 0;
}

.comparison-content {
  display: grid;
  gap: 1rem;
}

.comparison-summary {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 0.75rem;
}

.comparison-metric {
  min-width: 0;
  padding: 0.85rem;
  border: 1px solid var(--p-content-border-color);
  border-radius: var(--p-border-radius-md);
}

.comparison-metric__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.75rem;
  font-size: 0.78rem;
  font-weight: 600;
}

.comparison-metric__delta {
  flex: 0 0 auto;
  font-variant-numeric: tabular-nums;
}

.comparison-metric__delta--up::before {
  content: '↑ ';
}

.comparison-metric__delta--down::before {
  content: '↓ ';
}

.comparison-metric__delta--up,
.comparison-metric__delta--down,
.comparison-metric__delta--new {
  color: var(--p-primary-color);
}

.comparison-metric__delta--same {
  color: var(--p-text-muted-color);
}

.comparison-metric__values {
  margin-top: 0.75rem;
  display: grid;
  grid-template-columns: minmax(0, 1fr) auto minmax(0, 1fr);
  align-items: center;
  gap: 0.55rem;
}

.comparison-metric__values > div {
  min-width: 0;
}

.comparison-metric__values > div:last-child {
  text-align: right;
}

.comparison-metric__values small {
  display: block;
  color: var(--p-text-muted-color);
  font-size: 0.68rem;
}

.comparison-metric__values strong {
  display: block;
  margin-top: 0.15rem;
  overflow: hidden;
  font-size: 0.92rem;
  font-variant-numeric: tabular-nums;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.comparison-metric__values > i {
  color: var(--p-text-muted-color);
  font-size: 0.75rem;
}

.chart-note {
  color: var(--p-text-muted-color);
  font-size: 0.78rem;
  line-height: 1.4;
}

.analysis-chart {
  width: 100%;
  height: 19rem;
}

.chart-empty {
  min-height: 19rem;
  display: grid;
  place-items: center;
  text-align: center;
  color: var(--p-text-muted-color);
}

@media (max-width: 999px) {
  .comparison-summary {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 639px) {
  .comparison-summary {
    grid-template-columns: 1fr;
  }

  .analysis-chart,
  .chart-empty {
    height: 18rem;
    min-height: 18rem;
  }
}
</style>
