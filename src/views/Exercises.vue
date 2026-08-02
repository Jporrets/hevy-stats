<!--
  ESERCIZI VIEW
  Sources:
  - Exercises list: retrieves.ts (or a new exercise listing repo)
  - e1rm(exerciseId) → { e1RMepley, e1RMbrzycki, e1RMlombardi, e1RMrpe }
  - prsUntil(null, exerciseId) → { pr_type: 'weight'|'volume'|'reps', pr_value, achieved_at }
  - volumeLoadExercise(exerciseId, startDate, endDate) → total_volume_load for a period
  - bestSetForReps(exerciseId) → rep-by-rep PRs
  On row click → exercise detail panel (charts, PR history)
-->
<template>
  <div class="max-w-7xl mx-auto space-y-6">

    <!-- Header + Filters -->
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
      <div>
        <h2 class="text-2xl font-semibold text-white tracking-tight">Esercizi</h2>
        <p class="text-sm text-slate-400 mt-0.5">Progressione, PR ed e1RM per esercizio</p>
      </div>
      <div class="flex gap-3 flex-wrap">
        <div class="relative">
          <i class="pi pi-search absolute left-3 top-1/2 -translate-y-1/2 text-slate-500 text-xs"></i>
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Cerca esercizio..."
            class="pl-9 pr-4 py-2 bg-slate-800 border border-slate-700 rounded-lg text-sm text-white focus:outline-none focus:border-blue-500 w-56 transition-all"
          >
        </div>
        <select v-model="filterMuscle" class="px-3 py-2 bg-slate-800 border border-slate-700 rounded-lg text-sm text-slate-300 focus:outline-none focus:border-blue-500 cursor-pointer">
          <option value="">Tutti i muscoli</option>
          <option value="petto">Petto</option>
          <option value="schiena">Schiena</option>
          <option value="gambe">Gambe</option>
          <option value="spalle">Spalle</option>
          <option value="braccia">Braccia</option>
        </select>
      </div>
    </div>

    <!-- Exercises Table -->
    <div class="bg-slate-800 border border-slate-700/60 rounded-xl overflow-hidden shadow-sm">
      <div class="overflow-x-auto">
        <table class="w-full text-sm">
          <thead>
            <tr class="border-b border-slate-700 text-xs text-slate-400 uppercase tracking-wider">
              <th class="px-5 py-3.5 text-left font-semibold">Esercizio</th>
              <th class="px-5 py-3.5 text-left font-semibold">Gruppo Muscolare</th>
              <th class="px-5 py-3.5 text-right font-semibold">PR Peso</th>
              <th class="px-5 py-3.5 text-right font-semibold">e1RM (Epley)</th>
              <th class="px-5 py-3.5 text-right font-semibold">PR Volume</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-700/40">
            <tr
              v-for="ex in filteredExercises"
              :key="ex.id"
              class="hover:bg-slate-700/25 transition-colors cursor-pointer"
              @click="selectedExercise = ex"
            >
              <td class="px-5 py-3.5">
                <p class="font-medium text-white">{{ ex.name }}</p>
                <p class="text-xs text-slate-500 mt-0.5">{{ ex.equipment }}</p>
              </td>
              <td class="px-5 py-3.5 text-slate-300">{{ ex.primaryMuscle }}</td>
              <!-- prsUntil(null, ex.id) → pr_type='weight' pr_value -->
              <td class="px-5 py-3.5 text-right font-semibold text-white">{{ ex.prWeight }}</td>
              <!-- e1rm(ex.id).e1RMepley -->
              <td class="px-5 py-3.5 text-right text-blue-400 font-medium">{{ ex.e1rm }}</td>
              <!-- prsUntil(null, ex.id) → pr_type='volume' pr_value -->
              <td class="px-5 py-3.5 text-right text-slate-300">{{ ex.prVolume }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Exercise Detail Panel (shown on row click) -->
    <div v-if="selectedExercise" class="bg-slate-800 border border-slate-700/60 rounded-xl overflow-hidden shadow-sm">
      <div class="px-5 py-4 border-b border-slate-700 flex items-center justify-between">
        <div>
          <h3 class="text-base font-semibold text-white">{{ selectedExercise.name }}</h3>
          <p class="text-xs text-slate-400 mt-0.5">{{ selectedExercise.primaryMuscle }} · {{ selectedExercise.equipment }}</p>
        </div>
        <button @click="selectedExercise = null" class="text-slate-400 hover:text-white transition-colors cursor-pointer p-1">
          <i class="pi pi-times text-sm"></i>
        </button>
      </div>

      <div class="p-5 grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- PR Card -->
        <!-- prsUntil(null, exerciseId) -->
        <div class="space-y-3">
          <h4 class="text-xs font-semibold text-slate-400 uppercase tracking-wider">Record Personali</h4>
          <div class="grid grid-cols-2 gap-2">
            <div class="bg-slate-900/60 rounded-lg p-3 border border-slate-700/40">
              <p class="text-xs text-slate-400 mb-1">Peso Max</p>
              <p class="text-lg font-bold text-white">{{ selectedExercise.prWeight }}</p>
            </div>
            <div class="bg-slate-900/60 rounded-lg p-3 border border-slate-700/40">
              <p class="text-xs text-slate-400 mb-1">Volume Max</p>
              <p class="text-lg font-bold text-white">{{ selectedExercise.prVolume }}</p>
            </div>
          </div>
          <!-- e1rm() - all formulas -->
          <h4 class="text-xs font-semibold text-slate-400 uppercase tracking-wider pt-2">1RM Stimato</h4>
          <div class="space-y-1.5">
            <div class="flex justify-between items-center text-sm">
              <span class="text-slate-400">Epley</span>
              <span class="text-white font-medium">{{ selectedExercise.e1rm }}</span>
            </div>
            <div class="flex justify-between items-center text-sm">
              <span class="text-slate-400">Brzycki</span>
              <span class="text-white font-medium">{{ selectedExercise.e1rmBrzycki }}</span>
            </div>
            <div class="flex justify-between items-center text-sm">
              <span class="text-slate-400">Lombardi</span>
              <span class="text-white font-medium">{{ selectedExercise.e1rmLombardi }}</span>
            </div>
          </div>
        </div>

        <!-- bestSetForReps chart -->
        <!-- bestSetForReps(exerciseId) → reps, weight_kg per rep count -->
        <div class="lg:col-span-2">
          <h4 class="text-xs font-semibold text-slate-400 uppercase tracking-wider mb-3">Miglior Set per Ripetizioni</h4>
          <BestSetForRepsChart :exerciseId="selectedExercise.id" />
        </div>
      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue';
import BestSetForRepsChart from '../components/BestSetForRepsChart.vue';

const searchQuery = ref('');
const filterMuscle = ref('');
const selectedExercise = ref<(typeof mockExercises[0]) | null>(null);

// TODO: Replace with DB-fetched exercise list joined with:
// - prsUntil(null, exerciseId) for PR data (pr_type, pr_value)
// - e1rm(exerciseId) for estimated 1RM values
// exercise.id must map to the exercises table primary key
const mockExercises = [
  {
    id: 1, name: 'Squat', primaryMuscle: 'Quadricipiti', equipment: 'Bilanciere',
    prWeight: '142 kg',     // prsUntil(null, 1) where pr_type='weight'
    prVolume: '1.136 kg',   // prsUntil(null, 1) where pr_type='volume'
    e1rm: '155 kg',         // e1rm(1).e1RMepley
    e1rmBrzycki: '153 kg',  // e1rm(1).e1RMbrzycki
    e1rmLombardi: '149 kg', // e1rm(1).e1RMlombardi
  },
  {
    id: 2, name: 'Panca Piana', primaryMuscle: 'Petto', equipment: 'Bilanciere',
    prWeight: '100 kg',
    prVolume: '700 kg',
    e1rm: '108 kg',
    e1rmBrzycki: '107 kg',
    e1rmLombardi: '104 kg',
  },
  {
    id: 3, name: 'Stacco da Terra', primaryMuscle: 'Femorali / Schiena', equipment: 'Bilanciere',
    prWeight: '180 kg',
    prVolume: '1.440 kg',
    e1rm: '195 kg',
    e1rmBrzycki: '193 kg',
    e1rmLombardi: '190 kg',
  },
  {
    id: 4, name: 'Military Press', primaryMuscle: 'Spalle', equipment: 'Bilanciere',
    prWeight: '72 kg',
    prVolume: '432 kg',
    e1rm: '79 kg',
    e1rmBrzycki: '78 kg',
    e1rmLombardi: '76 kg',
  },
  {
    id: 5, name: 'Trazioni', primaryMuscle: 'Dorsali', equipment: 'Bodyweight',
    prWeight: '—',
    prVolume: '—',
    e1rm: '—',
    e1rmBrzycki: '—',
    e1rmLombardi: '—',
  },
];

const filteredExercises = computed(() =>
  mockExercises.filter(ex =>
    ex.name.toLowerCase().includes(searchQuery.value.toLowerCase()) &&
    (filterMuscle.value === '' || ex.primaryMuscle.toLowerCase().includes(filterMuscle.value))
  )
);
</script>
