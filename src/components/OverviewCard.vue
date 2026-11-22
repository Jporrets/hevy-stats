<template>
  <Card class="overview-kpi-card">
    <template #content>
      <div class="flex flex-col gap-1.5">
        <div class="flex justify-between items-center">
          <span class="text-[0.7rem] font-semibold tracking-wider text-slate-400 uppercase">{{ title }}</span>
          <div class="flex h-7 w-7 items-center justify-center rounded-md bg-emphasis text-primary text-xs shrink-0">
            <i :class="iconClass"></i>
          </div>
        </div>
        <div>
          <div class="text-xl font-bold text-white flex items-baseline gap-1 tabular-nums">
            {{ value }}
            <span v-if="unit" class="text-xs font-medium text-slate-400">{{ unit }}</span>
          </div>
        </div>
        <div v-if="trendValue && trendValue !== '-'" class="flex items-center gap-1 text-[0.7rem]">
          <i :class="trendIcon" :style="{ color: trendColor }"></i>
          <span :style="{ color: trendColor }" class="font-medium tabular-nums">{{ trendValue }}</span>
          <span class="text-slate-400 truncate ml-0.5">{{ trendLabel }}</span>
        </div>
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import { computed } from 'vue';
import { Card } from 'primevue';

const props = withDefaults(defineProps<{
  title: string;
  value: string | number;
  unit?: string;
  iconClass: string;
  trendDirection?: 'up' | 'down' | 'neutral';
  trendValue: string;
  trendLabel: string;
}>(), { trendDirection: 'neutral' });

const trendIcon = computed(() => {
  if (props.trendDirection === 'up') return 'pi pi-arrow-up-right text-[10px]';
  if (props.trendDirection === 'down') return 'pi pi-arrow-down-right text-[10px]';
  return 'pi pi-minus text-[10px]';
});

const trendColor = computed(() => {
  if (props.trendDirection === 'up') return '#10b981'; // emerald-500
  if (props.trendDirection === 'down') return '#ef4444'; // red-500
  return '#94a3b8'; // slate-400
});
</script>

<style scoped>
.overview-kpi-card :deep(.p-card-body) {
  padding: 0.65rem 0.85rem;
}
</style>
