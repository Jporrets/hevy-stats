<template>
  <main>

    <DashboardHeader />
    <CardLine />

    <div>
      <Select optionLabel="name" placeholder="Select a City" class="w-full md:w-56"></Select>
      <SelectButton :options="[1, 2]"></SelectButton>
    </div>

    <div style="display: flex;">
      <LineChart />
      <PrCard />
    </div>

    <ColumnChart />
    <button @click="TEST">TEST</button>
    <router-link to="/importdata">
      <button>GOTO</button>
    </router-link>

  </main>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { invoke } from "@tauri-apps/api/core";
import { retrieveSummaryData } from "../repositories/genericDataRepository.ts";

import { Select, SelectButton } from "primevue";

import DashboardHeader from "../components/DashboardHeader.vue";
import CardLine from "../components/CardLine.vue";
import LineChart from "../components/LineChart.vue";
import PrCard from "../components/PrCard.vue";
import ColumnChart from "../components/ColumnChart.vue";

// Variables for page control


//
async function TEST() {
  const startDateTime = "2026-05-04 00:00:00"; // Start of 4th May
  const endDateTime = "2026-05-10 23:59:59"; // End of 10th May
  let res = await retrieveSummaryData(startDateTime, endDateTime)
  console.log(`Total training duration: ${res?.totalTrainingDuration} || Total volume: ${res?.totalTrainingVolume} || Set count: ${res?.setCount}`)
}
</script>

<style scoped></style>