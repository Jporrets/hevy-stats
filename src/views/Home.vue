<template>
  <main>

    <DashboardHeader />
    <CardLine />

    <VolumeProgressionByRoutine />
    <MuscleFreqRadar />

    <div>
      <Select optionLabel="name" placeholder="Select a City" class="w-full md:w-56"></Select>
      <SelectButton :options="[1, 2]"></SelectButton>
    </div>

    <div style="display: flex;">
      <LineChart />
      <PrCard />
    </div>

    <!-- <div>
      <CalendarHeatmapECH />
      <p>CIA</p>
    </div> -->

    <ColumnChart />
    <Button @click="TEST">test</Button>
    <Button @click="t">importBM</Button>
    <router-link to="/importdata">
      <Button>GOTO</Button>
    </router-link>
    <router-link to="/temp">
      <Button>temp</Button>
    </router-link>

  </main>
</template>

<script setup lang="ts">
// import { invoke } from "@tauri-apps/api/core";
import useAppToast from "../services/toastService.ts";

import { routineGenericHistory, routineHourlyDensity, routineLastTrained } from "../repositories/workoutAnalysisRepository.ts";
import { getMeasurementRawData, importMeasurementsCsv } from "../modules/measurements-import/csvMeasurementImportService.ts";
import { open } from "@tauri-apps/plugin-dialog";

import { Select, SelectButton } from "primevue";

import DashboardHeader from "../components/DashboardHeader.vue";
import CardLine from "../components/CardLine.vue";
import LineChart from "../components/LineChart.vue";
import { Button } from 'primevue';
import PrCard from "../components/PrCard.vue";
import ColumnChart from "../components/ColumnChart.vue";
import CalendarHeatmapECH from "../components/CalendarHeatmapECH.vue";
import VolumeProgressionByRoutine from "../components/VolumeProgressionByRoutine.vue";
import MuscleFreqRadar from "../components/MuscleFreqRadar.vue";
import { genericDataForPeriod } from "../repositories/genericDataRepository.ts";

// Variables for page control


//
const { showCustomToast } = useAppToast();
async function TEST() {
  const res = await routineLastTrained("Push 2")
  console.log(res)
  const r = await routineGenericHistory("Push 2")
  console.log(Object.values(r))
  const r2 = await routineHourlyDensity("Push 2")
  console.log(Object.values(r2))
  const r3 = await genericDataForPeriod("2026-01-01 00:00:00", "2026-03-01 00:00:00")
  console.log(Object.values(r3))
}

async function t() {
  const path = await open({
    multiple: false,
    directory: false,
    filters: [{
      name: 'CSV', // was . || is this needed? could be properly counterproductive
      extensions: ['csv']
    }]
  })

  if (!path) {
    console.error('No valid path inserted')
    return;
  }

  try {
    const content = await getMeasurementRawData(path);
    const res = await importMeasurementsCsv(content.csvData);
    console.log('r', res.insertedRecords, res.preservedManualRecords, res.removedImportedRecords);
  } catch (error) {
    showCustomToast('errore', '', 'danger')
  }
}
</script>

<style scoped></style>