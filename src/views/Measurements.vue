<template>
  <main class="mx-auto flex w-full max-w-7xl flex-col gap-6">
    <div class="flex items-center justify-between flex-wrap gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Misurazioni Corporee</h2>
        <p class="text-sm text-slate-400 mt-0.5">Andamento peso e misure nel tempo</p>
      </div>
    </div>

    <!-- Empty State -->
    <div v-if="!loading && measurements.length === 0"
      class="flex flex-col items-center justify-center p-12 text-center bg-slate-800/50 rounded-xl border border-slate-700/50">
      <i class="pi pi-chart-line text-4xl text-slate-500 mb-4"></i>
      <h3 class="text-xl font-semibold text-white mb-2">Nessuna misurazione trovata</h3>
      <p class="text-slate-400 max-w-md mb-6">Non ci sono misurazioni nel database. Importa i tuoi dati per iniziare a
        tracciare i tuoi progressi.</p>
      <router-link to="/import-measurements">
        <Button label="Importa Misurazioni" icon="pi pi-cloud-upload" />
      </router-link>
    </div>

    <template v-else-if="!loading">
      <!-- Summary Cards -->
      <div class="grid grid-cols-2 lg:grid-cols-4 gap-3" v-if="latestMeasurement">
        <OverviewCard title="Peso Attuale" :value="latestMeasurement.weightKg?.toString() || '-'" unit="kg"
          iconClass="pi pi-user" trendDirection="neutral" trendValue="-" trendLabel="Ultima rilevazione" />
        <OverviewCard title="Grasso Corporeo" :value="latestMeasurement.fatPercent?.toString() || '-'" unit="%"
          iconClass="pi pi-percentage" trendDirection="neutral" trendValue="-" trendLabel="Ultima rilevazione" />
        <OverviewCard title="Misurazioni Totali" :value="measurements.length.toString()" unit="" iconClass="pi pi-list"
          trendDirection="neutral" trendValue="-" trendLabel="Nel database" />
        <OverviewCard title="Ultimo Aggiornamento" :value="latestMeasurement.date.substring(0, 10)" unit=""
          iconClass="pi pi-calendar" trendDirection="neutral" trendValue="-" trendLabel="Data" />
      </div>

      <!-- Charts Row -->
      <MeasurementsChart v-if="lineChartData.length" :data="lineChartData" />

      <!-- Data Table -->
      <Card v-if="measurements.length">
        <template #title>Cronologia Misurazioni</template>
        <template #content>
          <DataTable :value="measurements" paginator :rows="10" tableStyle="min-width: 50rem"
            class="p-datatable-sm mt-4">
            <Column field="date" header="Data" sortable>
              <template #body="slotProps">
                {{ slotProps.data.date.substring(0, 10) }}
              </template>
            </Column>
            <Column field="weightKg" header="Peso (kg)" sortable v-if="hasData('weightKg')"></Column>
            <Column field="fatPercent" header="Grasso (%)" sortable v-if="hasData('fatPercent')"></Column>
            <Column field="neckCm" header="Collo (cm)" sortable v-if="hasData('neckCm')"></Column>
            <Column field="shoulderCm" header="Spalle (cm)" sortable v-if="hasData('shoulderCm')"></Column>
            <Column field="chestCm" header="Torace (cm)" sortable v-if="hasData('chestCm')"></Column>
            <Column field="leftBicepCm" header="Bicipite Sx (cm)" sortable v-if="hasData('leftBicepCm')"></Column>
            <Column field="rightBicepCm" header="Bicipite Dx (cm)" sortable v-if="hasData('rightBicepCm')"></Column>
            <Column field="leftForearmCm" header="Avambraccio Sx (cm)" sortable v-if="hasData('leftForearmCm')">
            </Column>
            <Column field="rightForearmCm" header="Avambraccio Dx (cm)" sortable v-if="hasData('rightForearmCm')">
            </Column>
            <Column field="abdomenCm" header="Addome (cm)" sortable v-if="hasData('abdomenCm')"></Column>
            <Column field="waistCm" header="Vita (cm)" sortable v-if="hasData('waistCm')"></Column>
            <Column field="hipsCm" header="Fianchi (cm)" sortable v-if="hasData('hipsCm')"></Column>
            <Column field="leftThighCm" header="Coscia Sx (cm)" sortable v-if="hasData('leftThighCm')"></Column>
            <Column field="rightThighCm" header="Coscia Dx (cm)" sortable v-if="hasData('rightThighCm')"></Column>
            <Column field="leftCalfCm" header="Polpaccio Sx (cm)" sortable v-if="hasData('leftCalfCm')"></Column>
            <Column field="rightCalfCm" header="Polpaccio Dx (cm)" sortable v-if="hasData('rightCalfCm')"></Column>
          </DataTable>
        </template>
      </Card>
    </template>
  </main>
</template>

<script setup lang="ts">
import { ref, onMounted, computed } from 'vue';
import { Card, DataTable, Column, Button } from 'primevue';
import OverviewCard from '../components/OverviewCard.vue';
import MeasurementsChart from '../components/MeasurementsChart.vue';
import { retrieveAllMeasurements } from '../repositories/measurementsRepository';
import type { BodyMeasurement } from '../types/dbTypes';
import useAppToast from '../services/toastService';

const measurements = ref<BodyMeasurement[]>([]);
const loading = ref(true);
const { showCustomToast } = useAppToast();

const latestMeasurement = computed(() => {
  return measurements.value.length > 0 ? measurements.value[0] : null;
});

const lineChartData = computed(() =>
  measurements.value.map(m => ({
    date: m.date,
    weightKg: m.weightKg,
    fatPercent: m.fatPercent,
  }))
);

const hasData = (field: keyof BodyMeasurement) => {
  return measurements.value.some(m => m[field] !== null && m[field] !== undefined);
};

onMounted(async () => {
  loading.value = true;
  try {
    measurements.value = await retrieveAllMeasurements();
  } catch (error) {
    console.error("Error loading measurements:", error);
    showCustomToast('Errore di caricamento', 'Impossibile caricare le misurazioni corporee.', 'error');
  } finally {
    loading.value = false;
  }
});
</script>
