<template>
    <div class="cards-container">
        <Card class="button-card">
            <template #title>Allenamenti totali</template>
            <template #content>
                <span class="stat-value">9</span>
                <span class="stat-label"> questo mese</span>
            </template>
        </Card>

        <Card class="button-card">
            <template #title>Volume totale</template>
            <template #content>
                <span class="stat-value">67k</span>
                <span class="stat-label"> questo mese</span>
            </template>
        </Card>

        <Card class="button-card">
            <template #title>Record personali</template>
            <template #content>
                <span class="stat-value">16</span>
                <span class="stat-label"> questo mese</span>
            </template>
        </Card>
    </div>
</template>

<script setup lang="ts">
import { Card } from 'primevue';

</script>

<style scoped>
.cards-container {
    display: flex;
    gap: 1rem;
}

.cards-container :deep(.p-card) {
    flex: 1;
}

.stat-value {
    font-size: 3rem;
    font-weight: 700;
    line-height: 1;
}

.stat-label {
    color: var(--text-color-secondary);
    margin-top: 0.5rem;
}


</style>