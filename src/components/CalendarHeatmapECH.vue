<template>
    <div class="h-full w-full">
        <v-chart class="heatmap" :option="option" autoresize />
    </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { use } from 'echarts/core';

import { CanvasRenderer } from 'echarts/renderers';

import { HeatmapChart } from 'echarts/charts';

import {
    GridComponent,
    TooltipComponent,
    VisualMapComponent
} from 'echarts/components';

use([
    CanvasRenderer,
    HeatmapChart,
    GridComponent,
    TooltipComponent,
    VisualMapComponent
]);

const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const hours = Array.from({ length: 24 }, (_, i) => `${i}:00`);

// [dayIndex, hourIndex, value]
const data = [
    [0, 8, 12], [0, 9, 18], [0, 10, 25],
    [1, 14, 35], [2, 18, 60], [4, 20, 90], [6, 12, 45],
];

const option = computed(() => ({
    tooltip: {
        trigger: 'item',
        backgroundColor: '#1e293b',
        borderColor: '#334155',
        textStyle: { color: '#f8fafc' },
        formatter: (params: any) => {
            const [day, hour, value] = params.value;
            return `<strong>${days[day]}</strong><br>${hours[hour]}<br>Activity: ${value}`;
        }
    },
    grid: {
        top: 10,
        left: 40,
        right: 10,
        bottom: 40
    },
    xAxis: {
        type: 'category',
        data: days,
        splitArea: { show: true, areaStyle: { color: ['transparent'] } },
        axisLine: { lineStyle: { color: '#334155' } },
        axisLabel: { color: '#94a3b8' }
    },
    yAxis: {
        type: 'category',
        data: hours,
        inverse: true,
        splitArea: { show: true, areaStyle: { color: ['transparent'] } },
        axisLine: { lineStyle: { color: '#334155' } },
        axisLabel: { color: '#94a3b8' }
    },
    visualMap: {
        min: 0,
        max: 100,
        calculable: true,
        orient: 'horizontal',
        left: 'right',
        top: 0,
        itemWidth: 10,
        itemHeight: 60,
        textStyle: { color: '#94a3b8', fontSize: 10 },
        inRange: {
            color: [
                '#1e293b', // slate-800
                '#2563eb', // blue-600
                '#3b82f6', // blue-500
                '#60a5fa'  // blue-400
            ]
        }
    },
    series: [{
        type: 'heatmap',
        data,
        itemStyle: {
            borderColor: '#334155',
            borderWidth: 1,
            borderRadius: 2,
        },
        emphasis: {
            itemStyle: {
                shadowBlur: 10,
                shadowColor: 'rgba(59, 130, 246, 0.5)',
                borderColor: '#60a5fa',
                borderWidth: 2
            }
        }
    }]
}));
</script>

<style scoped>
.heatmap {
    height: 300px;
}
</style>