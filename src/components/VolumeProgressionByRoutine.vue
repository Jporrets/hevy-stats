<template>
    <Card style="max-width: 800px; max-height: 400px;">
        <template #content>
            <v-chart :option="option" autoresize style="width: 100%; height: 400px" />
        </template>
    </Card>
</template>

<script setup lang="ts">
import { computed } from "vue";
import { Card } from "primevue";
import VChart from "vue-echarts";

import { use } from "echarts/core";
import { CanvasRenderer } from "echarts/renderers";
import { LineChart } from "echarts/charts";
import {
    GridComponent,
    TooltipComponent,
    LegendComponent,
    TitleComponent,
} from "echarts/components";

use([
    CanvasRenderer,
    LineChart,
    GridComponent,
    TooltipComponent,
    LegendComponent,
    TitleComponent
]);

// const props = defineProps<{
//     xAxis: string[],
//     dataseries: { series: number[], fieldName: string }[]
// }>()


const option = computed(() => ({
    color: ["#80FFA5", "#00DDFF", "#37A2FF", "#FF0087", "#FFBF00"],

    title: {
        text: "Volume nel tempo",
        left: "center",
    },

    tooltip: {
        trigger: "axis",
        axisPointer: {
            type: "cross",
            label: {
                backgroundColor: "#ff7900",
            },
        },
    },

    legend: {
        top: 30,
        data: ["Line 1", "Line 2"],
    },

    grid: {
        left: "3%",
        right: "4%",
        bottom: "3%",
        containLabel: true,
    },

    xAxis: {
        type: "category",
        boundaryGap: false,
        data: ["Gen", "Feb", "Mar", "Apr"],
    },

    yAxis: {
        type: "value",
    },

    series: [
        {
            name: "Line 1",
            type: "line",
            stack: "Total",
            smooth: true,
            showSymbol: false,
            lineStyle: {
                width: 0,
            },
            areaStyle: {
                opacity: 0.8,
                color: {
                    type: "linear",
                    x: 0,
                    y: 0,
                    x2: 0,
                    y2: 1,
                    colorStops: [
                        {
                            offset: 0,
                            color: "rgb(128,255,165)",
                        },
                        {
                            offset: 1,
                            color: "rgb(1,191,236)",
                        },
                    ],
                },
            },
            emphasis: {
                focus: "series",
            },
            data: [140, 232, 101, 264],
        },
        {
            name: "Line 2",
            type: "line",
            stack: "Total",
            smooth: true,
            showSymbol: false,
            lineStyle: {
                width: 0,
            },
            areaStyle: {
                opacity: 0.8,
                color: {
                    type: "linear",
                    x: 0,
                    y: 0,
                    x2: 0,
                    y2: 1,
                    colorStops: [
                        {
                            offset: 0,
                            color: "rgb(0,221,255)",
                        },
                        {
                            offset: 1,
                            color: "rgb(77,119,255)",
                        },
                    ],
                },
            },
            emphasis: {
                focus: "series",
            },
            data: [120, 282, 111, 234],
        },
    ],
}));

console.log(window.devicePixelRatio, 'pixelratio')

</script>

<style scoped>
:deep(canvas) {
    border-radius: 8px;
}
</style>