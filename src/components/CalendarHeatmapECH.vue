<template>
    <v-chart class="heatmap" :option="option" autoresize />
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

const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
];

const hours = Array.from({ length: 24 }, (_, i) => `${i}:00`);

// [dayIndex, hourIndex, value]
const data = [
    [0, 8, 12],
    [0, 9, 18],
    [0, 10, 25],
    [1, 14, 35],
    [2, 18, 60],
    [4, 20, 90],
    [6, 12, 45],
];

const option = computed(() => ({
    tooltip: {
        trigger: 'item',
        formatter: (params: any) => {
            const [day, hour, value] = params.value;

            return `
      <strong>${days[day]}</strong><br>
      ${hours[hour]}<br>
      Value: ${value}
    `;
        }
    },

    grid: {
        top: 40,
        left: 80,
        right: 20,
        bottom: 20
    },

    xAxis: {
        type: 'category',
        data: days,
        splitArea: {
            show: true
        }
    },

    yAxis: {
        type: 'category',
        data: hours,
        inverse: true,
        splitArea: {
            show: true
        }
    },

    visualMap: {
        min: 0,
        max: 100,
        calculable: true,
        orient: 'horizontal',
        realtime: false,
        left: 'center',
        bottom: 0,
        inRange: {
            color: [
                '#f7fbff',
                '#c6dbef',
                '#6baed6',
                '#2171b5',
                '#08306b'
            ]
        }
    },

    series: [{
        type: 'heatmap',
        data,
        itemStyle: {
            borderColor: '#fff',
            borderWidth: 1
        },
        emphasis: {
            itemStyle: {
                shadowBlur: 8,
                shadowColor: 'rgba(0,0,0,.35)'
            }
        }
    }]
}));
</script>

<style scoped>
.heatmap {
    height: 700px;
}
</style>