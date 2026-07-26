<template>
    <Card>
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
import { RadarChart } from "echarts/charts";
import {
    TitleComponent,
    TooltipComponent,
    LegendComponent,
    RadarComponent,
} from "echarts/components";

use([
    CanvasRenderer,
    RadarChart,
    TitleComponent,
    TooltipComponent,
    LegendComponent,
    RadarComponent,
]);

const props = defineProps<{

}>()


const option = computed(() => ({
    title: {
        text: 'Freq muscolare'
    },
    legend: {
        data: ['Muscolo']
    },
    radar: {
        shape: 'circle',
        indicator: [
            { name: 'Petto', max: 3 },
            { name: 'Bicipiti', max: 4 },
            { name: 'Tricipiti', max: 4 },
        ]
    },
    series: [
        {
            name: 'Muscolo',
            type: 'radar',
            data: [
                {
                    value: [2, 3, 3],
                    name: 'Muscoli'
                }
            ]
        }
    ]

}));

</script>

<style scoped>
:deep(canvas) {
    border-radius: 8px;
}
</style>