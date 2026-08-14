<template>
   <div class="max-w-4xl mx-auto space-y-6">
      <h2 class="text-2xl font-bold text-white mb-6">Impostazioni</h2>

      <Card>
         <template #title>Account e profilo</template>
         <template #subtitle>Gestisci i tuoi dati personali e le preferenze del profilo.</template>
         <template #content><div class="flex flex-col gap-4">
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Nome Utente</p>
                  <p class="text-xs text-slate-400">Placeholder</p>
               </div>
               <Button label="Modifica" severity="secondary" outlined disabled />
            </div>
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Unità di Misura</p>
                  <p class="text-xs text-slate-400">Sistema Metrico (kg, cm)</p>
               </div>
               <Button label="Cambia" severity="secondary" outlined disabled />
            </div>
         </div></template>
      </Card>

      <Card>
         <template #title>Dati e sincronizzazione</template>
         <template #subtitle>Gestisci i backup e l'importazione dati.</template>
         <template #content><div class="flex flex-col gap-4">
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Esporta Dati</p>
                  <p class="text-xs text-slate-400">Scarica un backup CSV di tutti i tuoi allenamenti.</p>
               </div>
               <Button label="Esporta" severity="secondary" outlined disabled />
            </div>
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-red-400">Elimina Tutti i Dati</p>
                  <p class="text-xs text-slate-400">Rimuove permanentemente la cronologia allenamenti.</p>
               </div>
               <Button label="Elimina" severity="danger" outlined disabled />
            </div>
         </div></template>
      </Card>
   </div>
</template>

<script setup lang="ts">
import { Button, Card } from 'primevue';
</script>
