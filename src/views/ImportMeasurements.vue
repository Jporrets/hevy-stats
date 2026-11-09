<template>
  <div class="max-w-4xl mx-auto space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
      <div>
        <div class="flex items-center gap-3">
          <router-link to="/home" aria-label="Torna alla dashboard">
            <i class="pi pi-arrow-left"></i>
          </router-link>
          <h2>Importa misurazioni</h2>
        </div>
        <p>Carica le misurazioni corporee esportate da Hevy.</p>
      </div>
      <Tag value="Misurazioni corporee" severity="info" />
    </div>

    <Card v-if="currentStep === 'select'">
      <template #title>Seleziona il file delle misurazioni</template>
      <template #subtitle>Sono supportati i CSV di Hevy con data, peso, percentuale di grasso e circonferenze.</template>
      <template #content><div class="space-y-5">
        <Message severity="warn" :closable="false">
          Il file CSV deve essere esportato dall'app Hevy con la lingua impostata in <strong>italiano</strong> (necessario per il formato delle date).
        </Message>
        <Button label="Scegli file CSV" icon="pi pi-file-plus" severity="info" size="large" class="w-full" @click="selectFile" />
        <Divider />
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
          <Panel header="Privato"><p>Elaborazione locale.</p></Panel>
          <Panel header="Reimportabile"><p>Sostituisce solo i dati importati.</p></Panel>
          <Panel header="Protetto"><p>Le misure manuali restano intatte.</p></Panel>
        </div>
      </div></template>
    </Card>

    <Card v-if="currentStep === 'review'">
      <template #title>Verifica il file</template>
      <template #subtitle>{{ csvData?.length ?? 0 }} misurazioni valide sono pronte per essere salvate.</template>
      <template #content><div class="space-y-4">
        <div class="flex justify-end"><Button label="Cambia file" icon="pi pi-arrow-left" severity="secondary" text @click="resetImport" /></div>
        <Message severity="warn" :closable="false">
          Le misurazioni importate in precedenza verranno sostituite. Le misurazioni inserite manualmente non verranno modificate.
        </Message>

        <Panel header="Riepilogo file">
          <template #icons>
            <Tag severity="success" value="CSV valido" />
          </template>
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
            <div><p>Misurazioni</p><strong>{{ csvData?.length ?? 0 }}</strong></div>
            <div><p>Dimensione</p><strong>{{ formattedFileSize }}</strong></div>
            <div><p>Destinazione</p><strong>Misurazioni corporee</strong></div>
          </div>
        </Panel>

        <Panel v-if="previewRows.length" header="Anteprima">
          <DataTable :value="previewRows" size="small" responsive-layout="scroll">
            <Column field="date" header="Data" />
            <Column header="Peso"><template #body="{ data }">{{ data.weightKg === undefined ? '—' : `${data.weightKg} kg` }}</template></Column>
            <Column header="Grasso"><template #body="{ data }">{{ data.fatPercent === undefined ? '—' : `${data.fatPercent}%` }}</template></Column>
          </DataTable>
        </Panel>

        <Button label="Importa misurazioni" icon="pi pi-upload" severity="success" class="w-full" :loading="isImporting" @click="finalizeImport" />
      </div></template>
    </Card>

    <Card v-if="currentStep === 'done' && importResult">
      <template #title>Misurazioni importate</template>
      <template #content>
      <Message severity="success" :closable="false">Le tue misurazioni corporee sono state aggiornate.</Message>
      <Panel header="Risultato importazione" class="mt-4">
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
          <div><p>Inserite</p><strong>{{ importResult.insertedRecords }}</strong></div>
          <div><p>Sostituite</p><strong>{{ importResult.removedImportedRecords }}</strong></div>
          <div><p>Manuali protette</p><strong>{{ importResult.preservedManualRecords }}</strong></div>
        </div>
      </Panel>
      <div class="flex flex-col sm:flex-row justify-center gap-3 mt-6"><Button label="Importa un altro file" icon="pi pi-plus" severity="secondary" outlined @click="resetImport" /><router-link to="/home"><Button label="Torna alla dashboard" icon="pi pi-home" severity="success" /></router-link></div>
      </template>
    </Card>
  </div>
</template>

<script setup lang="ts">
import { computed, ref } from 'vue';
import { open } from '@tauri-apps/plugin-dialog';
import { Button, Card, Column, DataTable, Divider, Message, Panel, Tag } from 'primevue';
import { getMeasurementRawData, importMeasurementsCsv } from '../modules/measurements-import/csvMeasurementImportService';
import useAppToast from '../services/toastService';

type ImportStep = 'select' | 'review' | 'done';
type MeasurementRawData = Awaited<ReturnType<typeof getMeasurementRawData>>;
type ParsedMeasurement = MeasurementRawData['csvData'][number];
type CsvFileStats = MeasurementRawData['fileStats'];
type ImportResult = Awaited<ReturnType<typeof importMeasurementsCsv>>;

const currentStep = ref<ImportStep>('select');
const csvData = ref<ParsedMeasurement[] | null>(null);
const csvFileStats = ref<CsvFileStats | null>(null);
const importResult = ref<ImportResult | null>(null);
const isImporting = ref(false);
const { showCustomToast } = useAppToast();

const previewRows = computed(() => csvData.value?.slice(0, 5) ?? []);
const formattedFileSize = computed(() => csvFileStats.value ? `${(csvFileStats.value.size / 1024).toFixed(1)} KB` : '—');

async function selectFile() {
  const path = await open({ multiple: false, directory: false, filters: [{ name: 'CSV', extensions: ['csv'] }] });
  if (!path || Array.isArray(path)) return;

  try {
    const rawData = await getMeasurementRawData(path);
    csvData.value = rawData.csvData;
    csvFileStats.value = rawData.fileStats;
    importResult.value = null;
    currentStep.value = 'review';
  } catch (error) {
    console.error('Errore durante la lettura del CSV delle misurazioni:', error);
    showCustomToast('File non valido', 'Controlla che il CSV sia valido e che sia stato esportato da Hevy in lingua italiana.', 'danger');
  }
}

async function finalizeImport() {
  if (!csvData.value || isImporting.value) return;

  isImporting.value = true;
  try {
    importResult.value = await importMeasurementsCsv(csvData.value);
    currentStep.value = 'done';
    showCustomToast('Importazione completata', 'Le misurazioni sono state aggiornate.', 'success');
  } catch (error) {
    console.error('Errore durante l’importazione delle misurazioni:', error);
    showCustomToast('Importazione non riuscita', 'Le misurazioni non sono state modificate.', 'danger');
  } finally {
    isImporting.value = false;
  }
}

function resetImport() {
  csvData.value = null;
  csvFileStats.value = null;
  importResult.value = null;
  currentStep.value = 'select';
}
</script>
