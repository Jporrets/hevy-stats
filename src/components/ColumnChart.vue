<template>
    <Card>
        <template #title>Volume di allenamento</template>

        <template #content>
            <Divider />

            <Chart
                type="bar"
                :data="chartData"
                :options="chartOptions"
                style="height: 300px"
            />
        </template>
    </Card>
</template>

<script setup lang="ts">
import { ref } from 'vue';

import Card from 'primevue/card';
import Chart from 'primevue/chart';
import Divider from 'primevue/divider';

const chartData = ref({
    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
    datasets: [
        {
            label: 'Allenamenti',
            data: [8, 12, 10, 15, 18, 24],
            backgroundColor: 'rgba(59, 130, 246, 0.7)',
            borderColor: '#3B82F6',
            borderWidth: 1
        }
    ]
});

const chartOptions = ref({
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
        legend: {
            display: false
        }
    },
    scales: {
        x: {
            grid: {
                display: false
            }
        },
        y: {
            beginAtZero: true,
            grid: {
                color: '#e5e7eb'
            }
        }
    }
});
</script>