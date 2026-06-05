<template>
  <main>

    <DashboardHeader />
    <CardLine />

    <div>
      <Select optionLabel="name" placeholder="Select a City" class="w-full md:w-56" ></Select>
      <SelectButton :options="[1, 2]"></SelectButton>
    </div>

    <div style="display: flex;">
      <LineChart />
      <PrCard />
    </div>

    <ColumnChart />

  </main>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { invoke } from "@tauri-apps/api/core";

import { Select, SelectButton } from "primevue";

import DashboardHeader from "./components/DashboardHeader.vue";
import CardLine from "./components/CardLine.vue";
import LineChart from "./components/LineChart.vue";
import PrCard from "./components/PrCard.vue";
import ColumnChart from "./components/ColumnChart.vue";

// Variables for page control

</script>

<style scoped></style>