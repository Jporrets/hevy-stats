<template>
  <Card>
    <template #content>
      <div class="flex flex-col gap-3">
    <div class="flex justify-between items-start mb-2">
      <span class="text-xs font-semibold tracking-wider text-slate-400 uppercase">{{ title }}</span>
      <i :class="[iconClass, 'text-blue-500 opacity-80 text-lg']"></i>
    </div>
    <div class="mt-2">
      <div class="text-2xl font-bold text-white flex items-baseline gap-1">
        {{ value }}
        <span v-if="unit" class="text-sm font-medium text-slate-400">{{ unit }}</span>
      </div>
    </div>
    <div class="flex items-center gap-1 text-xs">
      <i :class="trendIcon" :style="{ color: trendColor }"></i>
      <span :style="{ color: trendColor }" class="font-medium">{{ trendValue }}</span>
      <span class="text-slate-500 ml-1">{{ trendLabel }}</span>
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
