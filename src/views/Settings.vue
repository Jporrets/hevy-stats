<template>
   <div class="max-w-4xl mx-auto space-y-6">
      <h2 class="text-2xl font-bold text-white mb-6">Impostazioni</h2>

      <div class="bg-slate-800 border border-slate-700 rounded-xl shadow-sm overflow-hidden">
         <div class="p-6 border-b border-slate-700">
            <h3 class="text-lg font-medium text-white mb-1">Account e Profilo</h3>
            <p class="text-sm text-slate-400">Gestisci i tuoi dati personali e le preferenze del profilo.</p>
         </div>
         <div class="p-6 space-y-4">
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Nome Utente</p>
                  <p class="text-xs text-slate-400">Placeholder</p>
               </div>
               <button
                  class="px-4 py-2 bg-slate-700 hover:bg-slate-600 rounded-lg text-sm text-white transition-colors cursor-pointer border border-slate-600">Modifica</button>
            </div>
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Unità di Misura</p>
                  <p class="text-xs text-slate-400">Sistema Metrico (kg, cm)</p>
               </div>
               <button
                  class="px-4 py-2 bg-slate-700 hover:bg-slate-600 rounded-lg text-sm text-white transition-colors cursor-pointer border border-slate-600">Cambia</button>
            </div>
         </div>
      </div>

      <div class="bg-slate-800 border border-slate-700 rounded-xl shadow-sm overflow-hidden">
         <div class="p-6 border-b border-slate-700">
            <h3 class="text-lg font-medium text-white mb-1">Dati e Sincronizzazione</h3>
            <p class="text-sm text-slate-400">Gestisci i backup e l'importazione dati.</p>
         </div>
         <div class="p-6 space-y-4">
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-white">Esporta Dati</p>
                  <p class="text-xs text-slate-400">Scarica un backup CSV di tutti i tuoi allenamenti.</p>
               </div>
               <button
                  class="px-4 py-2 bg-slate-700 hover:bg-slate-600 rounded-lg text-sm text-white transition-colors cursor-pointer border border-slate-600">Esporta</button>
            </div>
            <div class="flex items-center justify-between">
               <div>
                  <p class="text-sm font-medium text-red-400">Elimina Tutti i Dati</p>
                  <p class="text-xs text-slate-400">Rimuove permanentemente la cronologia allenamenti.</p>
               </div>
               <button
                  class="px-4 py-2 bg-red-900/30 hover:bg-red-900/50 border border-red-800 rounded-lg text-sm text-red-400 transition-colors cursor-pointer">Elimina</button>
            </div>
         </div>
      </div>
   </div>
</template>

<script setup lang="ts">
// Mock data component per Impostazioni
</script>
