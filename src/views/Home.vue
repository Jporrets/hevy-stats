<template>
  <main>

    <DashboardHeader />
    <CardLine />

    <!-- <VolumeProgressionByRoutine /> -->
    <MuscleFreqRadar />

    <div>
      <Select optionLabel="name" placeholder="Select a City" class="w-full md:w-56"></Select>
      <SelectButton :options="[1, 2]"></SelectButton>
    </div>

    <div style="display: flex;">
      <LineChart />
      <PrCard />
    </div>

    <div>
      <CalendarHeatmapECH />
      <p>CIA</p>
    </div>

    <ColumnChart />
    <button @click="TEST">TEST</button>
    <router-link to="/importdata">
      <button>GOTO</button>
    </router-link>

  </main>
</template>

<script setup lang="ts">
// import { invoke } from "@tauri-apps/api/core";
import useAppToast from "../services/toastService.ts";

import { routineGenericHistory, routineHourlyDensity, routineLastTrained } from "../repositories/workoutAnalysisRepository.ts";

import { Select, SelectButton } from "primevue";

import DashboardHeader from "../components/DashboardHeader.vue";
import CardLine from "../components/CardLine.vue";
import LineChart from "../components/LineChart.vue";
import PrCard from "../components/PrCard.vue";
import ColumnChart from "../components/ColumnChart.vue";
import CalendarHeatmapECH from "../components/CalendarHeatmapECH.vue";
import VolumeProgressionByRoutine from "../components/VolumeProgressionByRoutine.vue";
import MuscleFreqRadar from "../components/MuscleFreqRadar.vue";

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
}
</script>

<style scoped></style>