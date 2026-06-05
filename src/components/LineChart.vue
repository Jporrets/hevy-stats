<template>
    <Card>
        <template #title>Progressione forza</template>
        <template #content>
            <Divider></Divider>
            <Chart
                type="line"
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
import { Divider } from 'primevue';

const chartData = ref({
    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
    datasets: [
        {
            label: 'Allenamenti',
            data: [8, 12, 10, 15, 18, 24],
            borderColor: '#3B82F6',
            backgroundColor: 'rgba(59, 130, 246, 0.15)',
            tension: 0.4,
            fill: true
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