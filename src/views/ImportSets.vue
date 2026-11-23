<template>
    <div class="max-w-5xl mx-auto space-y-6">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div>
                <div class="flex items-center gap-3">
                    <router-link to="/home" aria-label="Torna alla dashboard">
                        <i class="pi pi-arrow-left"></i>
                    </router-link>
                    <h2>Importa allenamenti</h2>
                </div>
                <p>Carica l'esportazione CSV di Hevy e associa gli esercizi una sola volta.</p>
            </div>
            <Tag value="Storico allenamenti" severity="info" />
        </div>

        <Card v-if="currentStep == 'select'">
            <template #title>Seleziona il file di allenamento</template>
            <template #subtitle>Il file viene elaborato localmente e non lascia il tuo dispositivo.</template>
            <template #content>
                <div class="space-y-6">
                    <Message severity="info" :closable="false">
                        Il file CSV deve essere esportato dall'app Hevy con la lingua impostata in
                        <strong>italiano</strong>.
                    </Message>
                    <Message severity="info" :closable="false">
                        Le misure nel CSV devono essere in <strong>kg</strong> (peso),
                        <strong>km</strong> (distanza) e <strong>cm</strong> (circonferenze).
                        Verifica che l'app Hevy utilizzi il sistema metrico prima di esportare.
                    </Message>
                    <div class="flex items-start gap-4">
                        <i class="pi pi-cloud-upload text-xl"></i>
                        <span>Seleziona il CSV esportato dall'app Hevy.</span>
                    </div>
                    <Button icon="pi pi-file-plus" label="Scegli file CSV" severity="info" size="large" class="w-full"
                        @click="selectFile" />
                    <Divider />
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                        <Panel header="Privato">
                            <p>Elaborazione locale.</p>
                        </Panel>
                        <Panel header="Veloce">
                            <p>Pronto in pochi istanti.</p>
                        </Panel>
                        <Panel header="Assistito">
                            <p>Associa gli esercizi.</p>
                        </Panel>
                    </div>
                </div>
            </template>
        </Card>

        <Card v-if="currentStep == 'map' && csvMap">
            <template #title>Associa gli esercizi</template>
            <template #subtitle>{{ csvMap.unmappedTitles.length }} {{ csvMap.unmappedTitles.length === 1 ?
                'esercizio richiede' : 'esercizi richiedono' }} la tua conferma.</template>
            <template #content>
                <div class="space-y-4">
                    <Stepper value="2" linear>
                        <StepList>
                            <Step value="1">File</Step>
                            <Step value="2">Associazioni</Step>
                            <Step value="3">Conferma</Step>
                        </StepList>
                    </Stepper>
                    <div class="flex justify-end">
                        <Button icon="pi pi-arrow-left" label="Cambia file" severity="secondary" text
                            @click="currentStep = 'select'" />
                    </div>
                    <ProgressBar :value="progressValue" :show-value="true" />
                    <Panel v-if="createdExercisesByCsvTitle && Object.keys(createdExercisesByCsvTitle).length"
                        header="Esercizi creati">
                        <div v-for="created in createdExercisesByCsvTitle" :key="created.csvName"
                            class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2 py-2">
                            <span>{{ created.csvName }} → {{ created.alias }}</span>
                            <Tag severity="success" value="Creato" />
                        </div>
                    </Panel>
                    <Panel v-for="exerciseToMap in csvMap.unmappedTitles" :key="exerciseToMap" :header="exerciseToMap">
                        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                            <span>Seleziona l'esercizio corrispondente nel catalogo.</span>
                            <TreeSelect v-model="selectedExerciseNodes[exerciseToMap]" selection-mode="single"
                                :options="databaseExercisesToChooseFrom" filter filter-mode="lenient"
                                placeholder="Seleziona l'esercizio" class="w-full sm:w-80">
                                <template #header>Esercizi disponibili</template>
                                <template #footer>
                                    <div class="px-3 pt-1 pb-2"><Button label="Crea esercizio" severity="secondary" text
                                            size="small" icon="pi pi-plus"
                                            @click="toggleCustomExerciseDialog(true, exerciseToMap)" /></div>
                                </template>
                            </TreeSelect>
                        </div>
                        <Message v-if="suggestedExercises[exerciseToMap] && !selectedExerciseNodes[exerciseToMap]"
                            severity="secondary" :closable="false" class="mt-3">
                            <div class="flex items-center justify-between gap-3 w-full">
                                <span>
                                    <i class="pi pi-sparkles mr-1"></i>
                                    Suggerimento: <strong>{{ suggestedExercises[exerciseToMap].label }}</strong>
                                </span>
                                <Button label="Accetta" icon="pi pi-check" size="small" text
                                    @click="acceptSuggestion(exerciseToMap)" />
                            </div>
                        </Message>
                    </Panel>

                    <!-- Dialog modal -->
                    <Dialog v-model:visible="isAddingNewExercise" modal header="Nuovo esercizio"
                        :style="{ width: '25rem' }" @hide="toggleCustomExerciseDialog(false)">
                        <div class="flex flex-col gap-5 pt-2">
                            <IftaLabel>
                                <InputText id="alias" v-model="customExerciseAlias" />
                                <label for="alias">Nome</label>
                            </IftaLabel>
                            <IftaLabel>
                                <Select inputId="equipmentSelect" :options="equipmentOptions" optionLabel="label"
                                    optionValue="value" variant="filled" v-model="customExerciseEquipment" />
                                <label for="equipmentSelect">Equipaggiamento</label>
                            </IftaLabel>
                            <IftaLabel>
                                <Select inputId="typeSelect" :options="exerciseTypeOptions" optionLabel="label"
                                    optionValue="value" variant="filled" v-model="customExerciseType" />
                                <label for="typeSelect">Tipo di esercizio</label>
                            </IftaLabel>

                            <div v-if="showBodyweightToggle" class="flex items-center justify-between gap-3">
                                <label for="bodyweightSwitch" class="text-sm">
                                    Esercizio a corpo libero completo
                                    <i class="pi pi-info-circle ml-1 text-xs"
                                        v-tooltip="'Attiva se tutto il peso corporeo viene sollevato (es. trazioni, dip). Influisce sul calcolo del volume.'" />
                                </label>
                                <ToggleSwitch inputId="bodyweightSwitch" v-model="customExerciseIsFullBodyweight" />
                            </div>

                            <IftaLabel>
                                <Select inputId="primaryMuscleSelect" :options="savedMuscles" optionLabel="name"
                                    optionValue="id" variant="filled" v-model="customExercisePrimaryMuscle" />
                                <label for="primaryMuscleSelect">Muscolo principale</label>
                            </IftaLabel>
                            <IftaLabel>
                                <MultiSelect inputId="secondaryMuscleSelect"
                                    :options="savedMuscles?.filter(m => m.id !== customExercisePrimaryMuscle)"
                                    optionLabel="name" optionValue="id" variant="filled"
                                    v-model="customExerciseSecondaryMuscle" />
                                <label for="secondaryMuscleSelect">Muscoli secondari</label>
                            </IftaLabel>

                            <Button label="Crea e associa" icon="pi pi-check" @click="finalizeCustomExercise" />
                        </div>
                    </Dialog>

                    <!-- Duplicate Mappings Confirmation Dialog -->
                    <Dialog v-model:visible="isConfirmingDuplicates" modal header="Esercizi duplicati rilevati"
                        :style="{ width: '30rem' }">
                        <p class="mb-5">
                            Hai associato più voci del CSV allo stesso esercizio. Se si tratta di varianti dello stesso
                            esercizio (es.
                            "Panca Piana" e "Panca"), puoi procedere. Altrimenti, annulla per modificare la selezione.
                        </p>
                        <div class="flex justify-end gap-2">
                            <Button type="button" label="Annulla" severity="secondary"
                                @click="isConfirmingDuplicates = false" />
                            <Button type="button" label="Conferma" @click="proceedToReview" />
                        </div>
                    </Dialog>

                    <Button label="Continua alla verifica" icon="pi pi-arrow-right" icon-pos="right"
                        :disabled="!canFinalize" @click="finalizeMappings" class="w-full" />
                </div>
            </template>
        </Card>

        <!-- CONFIRM DIV -->
        <Card v-if="currentStep === 'review'">
            <template #title>Verifica e importa</template>
            <template #subtitle>Controlla il riepilogo prima di sostituire lo storico.</template>
            <template #content>
                <div class="space-y-4">
                    <Stepper value="3" linear>
                        <StepList>
                            <Step value="1">File</Step>
                            <Step value="2">Associazioni</Step>
                            <Step value="3">Conferma</Step>
                        </StepList>
                    </Stepper>
                    <div class="flex justify-end"><Button icon="pi pi-arrow-left" label="Modifica associazioni"
                            severity="secondary" text
                            @click="currentStep = csvMap?.unmappedTitles.length ? 'map' : 'select'" /></div>

                    <Message severity="warn" :closable="false">
                        L'importazione sostituirà tutti i dati presenti con i dati di questo file.
                    </Message>

                    <Message v-if="hasShortDistanceWeightExercises" severity="warn" :closable="false">
                        <strong>Attenzione — esercizi "{{ formatExerciseType('short_distance_weight') }}"
                            rilevati.</strong><br>
                        L'esportazione CSV di Hevy arrotonda la distanza a 2 decimali di km.
                        Distanze brevi (es. 25 m) diventano valori imprecisi (es. 0,03 km → 30 m invece di 25 m).
                        Questo è un limite dell'export di Hevy e non è correggibile in fase di importazione.
                    </Message>

                    <Panel header="File selezionato" toggleable>
                        <template #icons>
                            <Tag severity="success" value="CSV Hevy" />
                        </template>

                        <div class="flex justify-between w-full mb-2">
                            <span class="text-color-secondary">Serie rilevate</span>
                            <span class="font-semibold">{{ csvRawData?.length ?? 0 }}</span>
                        </div>

                        <div class="flex justify-between w-full mb-2">
                            <span class="text-color-secondary">Dimensione file</span>
                            <span class="font-semibold">{{ csvFileStats ? `${(csvFileStats.size / 1024).toFixed(1)} KB`
                                : '—' }}</span>
                        </div>

                        <div class="flex justify-between w-full">
                            <span class="text-color-secondary">Destinazione</span>
                            <span class="font-semibold">Storico allenamenti</span>
                        </div>
                    </Panel>

                    <Panel header="Mapping esercizi" toggleable class="mt-3">
                        <DataTable :value="Object.entries(finalResolvedMap).map(([name, id]) => ({ name, id })).sort((a, b) => {
                            const pa = selectedExerciseNodes[a.name]
                                ? 0
                                : createdExercisesByCsvTitle[a.name]
                                    ? 1
                                    : 2

                            const pb = selectedExerciseNodes[b.name]
                                ? 0
                                : createdExercisesByCsvTitle[b.name]
                                    ? 1
                                    : 2

                            return pa - pb
                        })" size="small" scrollable scrollHeight="220px" removableSort>
                            <Column field="name" header="CSV" sortable>
                                <template #body="{ data }">
                                    <span>{{ data.name }}</span>
                                </template>
                            </Column>
                            <Column field="target" header="Database">
                                <template #body="{ data }">
                                    <span>{{savedExercises.find(ex => ex.id === data.id)?.currentAlias ||
                                        savedExercises.find(ex => ex.id === data.id)?.name ||
                                        createdExercisesByCsvTitle[data.name]?.alias || 'N/D'}}</span>
                                </template>
                            </Column>
                            <Column header="Tipo">
                                <template #body="{ data }">
                                    <Tag v-if="getMappedExerciseType(data)"
                                        :value="formatExerciseType(getMappedExerciseType(data))" severity="secondary" />
                                </template>
                            </Column>
                            <Column header="Modalità">
                                <template #body="{ data }">
                                    <Tag :severity="selectedExerciseNodes[data.name] ? 'warn' : createdExercisesByCsvTitle[data.name] ? 'info' : 'success'"
                                        :value="selectedExerciseNodes[data.name] ? 'Linkato' : createdExercisesByCsvTitle[data.name] ? 'Custom' : 'Auto'" />
                                </template>
                            </Column>
                        </DataTable>
                    </Panel>

                    <Divider />

                    <div class="flex flex-col-reverse sm:flex-row sm:justify-between gap-3">
                        <Button label="Modifica mapping" icon="pi pi-pencil" severity="secondary" outlined
                            @click="currentStep = 'map'" />

                        <Button label="Importa dati" icon="pi pi-upload" severity="success" :loading="isImporting"
                            @click="finalizeImport" />
                    </div>
                </div>
            </template>
        </Card>

        <!-- DONE DIV -->
        <Card v-if="currentStep === 'done'">
            <template #title>Importazione completata</template>
            <template #content>
                <Message severity="success" :closable="false">Il tuo storico allenamenti è stato aggiornato con
                    successo.</Message>
                <div class="flex flex-col sm:flex-row gap-3 mt-5">
                    <Button label="Importa un altro file" icon="pi pi-plus" severity="secondary" outlined
                        @click="currentStep = 'select'" />
                    <router-link to="/home"><Button label="Torna alla dashboard" icon="pi pi-home"
                            severity="success" /></router-link>
                </div>
            </template>
        </Card>
    </div>
</template>

<script setup lang="ts">
import { importCsv, mapCsvExercises, getCsvRawData } from "../modules/sets-import/csvImportService.ts";
import { open } from "@tauri-apps/plugin-dialog";
import { getAllExercisesForMapping, addExerciseAlias, insertCustomExercise, getTitlesForStringMatching } from "../modules/sets-import/csvInsertionRepository.ts";
import { retrieveMuscles, retrieveRawExercises } from "../repositories/retrieves.ts";
import { Muscle } from "../types/dbTypes.ts";
import { NewExercise, EquipmentType, ExerciseType } from "../types/dbTypes.ts";
import { ExerciseWithCurrentAlias } from "../types/frontendTypes.ts";
import { formatExerciseType, equipmentOptions, exerciseTypeOptions } from "../utils/formatters.ts";
import { invoke } from "@tauri-apps/api/core";
import useAppToast from '../services/toastService.ts';

import { ref, computed, onMounted, watch } from 'vue'
import {
    Button, Card, ProgressBar, TreeSelect, Message, DataTable, Dialog, InputText, IftaLabel, Select, MultiSelect, Column, Panel, Stepper, Tag, StepList, Step, Divider, ToggleSwitch
} from "primevue";

// onMounted
onMounted(async () => {
    savedMuscles.value = await retrieveMuscles()
    savedExercises.value = await retrieveRawExercises()
})

// General vars
let savedExercises = ref<ExerciseWithCurrentAlias[]>([]);
let savedMuscles = ref<Muscle[]>();

// Var for page control
type ImportStep = 'select' | 'map' | 'review' | 'done';
let currentStep = ref<ImportStep>('select');
let isAddingNewExercise = ref<boolean>(false);
let isConfirmingDuplicates = ref<boolean>(false);
let pendingManuallyResolvedMap = ref<Record<string, number> | null>(null);
let isImporting = ref<boolean>(false);

const { showCustomToast } = useAppToast();

// Import VARS
type CsvMapResult = Awaited<ReturnType<typeof mapCsvExercises>>; // Infer type from mapCsvExercises func
type ParsedCsvSet = Awaited<ReturnType<typeof getCsvRawData>>['csvData'][number]; // Infer type from getCsvRawData func
type CsvFileStats = Awaited<ReturnType<typeof getCsvRawData>>['fileStats']; // Infer type from getCsvRawData func

let csvRawData = ref<ParsedCsvSet[] | null>(null);
let csvFileStats = ref<CsvFileStats | null>(null);
let csvMap = ref<CsvMapResult | null>(null);

type TreeSelectSelection = Record<string, boolean> | null;
let selectedExerciseNodes = ref<Record<string, TreeSelectSelection>>({}); // This record keeps track of user selected mappings from dB
let suggestedExercises = ref<Record<string, { id: number; label: string }>>({}); // Holds matcher suggestions before user acceptance
let databaseExercisesToChooseFrom = ref<TreeNode[]>();

// vars for map stage validation and review / confirm. IMPORTANT these vars hold the final mapping data, do not interfere.
let userResolvedMap = ref<Record<string, number>>({}); // This record keeps track of user selected mappings from dB.
let finalResolvedMap = ref<Record<string, number>>({}); // This record keeps track of ALL mappings, by merging user and auto resolved mappings.
// Note: as stated elsewhere within the import pipeline, finalResolvedMap holds CSV titles as keys and dB exercise ids as values.

type CreatedExerciseResolution = {
    id: number;
    csvName: string;
    alias: string;
    equipment: EquipmentType;
    exerciseType: ExerciseType;
    primaryMuscle: number;
    secondaryMuscle?: number[];
};
let createdExercisesByCsvTitle = ref<Record<string, CreatedExerciseResolution>>({});

// computed
const canFinalize = computed(() => {
    if (!csvMap.value) return false;

    return csvMap.value.unmappedTitles.every((title) => {
        return selectedTreeValueToExerciseId(selectedExerciseNodes.value[title]) !== null;
    });
});

const progressValue = computed(() => {
    if (!csvMap.value) return 0;

    const total = csvMap.value.unmappedTitles.length;
    if (total === 0) return 100;

    const completed = csvMap.value.unmappedTitles.filter((title) => {
        return selectedTreeValueToExerciseId(selectedExerciseNodes.value[title]) !== null;
    }).length;

    return Math.round((completed / total) * 100);
});

const hasShortDistanceWeightExercises = computed(() => {
    if (!finalResolvedMap.value) return false;

    const mappedExerciseIds = new Set(Object.values(finalResolvedMap.value));

    const inSaved = savedExercises.value.some(
        ex => mappedExerciseIds.has(ex.id) && ex.exerciseType === 'short_distance_weight'
    );
    if (inSaved) return true;

    return Object.values(createdExercisesByCsvTitle.value).some(
        ex => mappedExerciseIds.has(ex.id) && ex.exerciseType === 'short_distance_weight'
    );
});

// Import FUNCS
async function selectFile() {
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

    // Clear old data
    csvMap.value = null;
    selectedExerciseNodes.value = {};
    suggestedExercises.value = {};
    createdExercisesByCsvTitle.value = {};
    databaseExercisesToChooseFrom.value = [];

    // Load file raw data trycatch
    try {
        const res = await getCsvRawData(path);
        csvRawData.value = res.csvData;
        csvFileStats.value = res.fileStats;
    } catch (error) {
        console.error('Error reading CSV file:', error);
        showCustomToast('Errore durante la lettura del file CSV', 'Verifica che il file sia valido e che l\'esportazione da Hevy sia in lingua italiana.', 'error');
        return;
    }


    // fire loading process
    await mapFile()
}

async function mapFile() {
    // Check if raw data is available
    if (!csvRawData.value) {
        console.error('No CSV raw data available for mapping');
        showCustomToast('Errore critico: dati CSV non disponibili', '', 'error');
        return;
    }

    // Acess raw data var and map it
    try {
        csvMap.value = await mapCsvExercises(csvRawData.value)
    } catch (error) {
        console.error('Error mapping CSV data:', error);
        showCustomToast('Errore durante la mappatura dei dati CSV', '', 'error');
        return;
    }


    // If everything is already mapped, skip ahead immediately. ISSUE IF WE ADD NEW CUSTOM EX
    // if (csvMap.value.unmappedTitles.length === 0) {
    //     return;
    // }

    // Fills various treeSelect nodes with unmapped exercises, while keeping track of previous selections
    const previousSelections = selectedExerciseNodes.value;

    selectedExerciseNodes.value = Object.fromEntries(
        csvMap.value.unmappedTitles.map((title) => [
            title,
            previousSelections[title] ?? null,
        ])
    );

    // Gets available exercises for mapping
    const rows = await getAllExercisesForMapping();
    databaseExercisesToChooseFrom.value = exercisesToTree(rows ?? []);

    // Suggest exercises via fuzzy matcher — stored separately so the user must explicitly accept
    const availableTitlesForMatching = await getTitlesForStringMatching();
    suggestedExercises.value = {};

    const titlesToMatch = csvMap.value.unmappedTitles.filter(t => !selectedExerciseNodes.value[t]);
    if (titlesToMatch.length > 0) {
        const results: ({ id: string; unmapped_title: string; score: number } | null)[] = await invoke('exercise_matcher', { exerciseTitles: titlesToMatch, availableExercises: availableTitlesForMatching });
        for (const r of results) {
            if (!r) continue;
            const matchId = Number(r.id);
            const matchedExercise = savedExercises.value.find(ex => ex.id === matchId);
            const label = matchedExercise?.currentAlias || matchedExercise?.name || r.unmapped_title;
            suggestedExercises.value[r.unmapped_title] = { id: matchId, label };
            console.log(`string matcher suggests for title ${r.unmapped_title} → ${label} (id: ${matchId}, score: ${r.score})`);
        }
    }

    currentStep.value = "map";
}

function acceptSuggestion(csvTitle: string) {
    const suggestion = suggestedExercises.value[csvTitle];
    if (!suggestion) return;
    selectedExerciseNodes.value[csvTitle] = { [suggestion.id]: true };
    delete suggestedExercises.value[csvTitle];
}

async function finalizeMappings() {
    if (!csvMap.value) {
        showCustomToast('Errore critico!', '', 'error');
        return;
    }

    const manuallyResolvedMap: Record<string, number> = {}

    for (const title of csvMap.value.unmappedTitles) {
        const selectedNode = selectedExerciseNodes.value[title];
        const exerciseId = selectedTreeValueToExerciseId(selectedNode);

        if (exerciseId === null) {
            showCustomToast(
                'Missing mapping',
                `Select an exercise for "${title}" before importing.`,
                'warn'
            );
            return;
        }

        manuallyResolvedMap[title] = exerciseId;
    }

    // Check for duplicate mappings
    const mappedIds = Object.values(manuallyResolvedMap);
    if (new Set(mappedIds).size !== mappedIds.length) {
        pendingManuallyResolvedMap.value = manuallyResolvedMap;
        isConfirmingDuplicates.value = true;
        return;
    }

    pendingManuallyResolvedMap.value = manuallyResolvedMap;
    proceedToReview();
}

function proceedToReview() {
    isConfirmingDuplicates.value = false;

    if (!csvMap.value || !pendingManuallyResolvedMap.value) {
        showCustomToast('Errore critico!', '', 'error');
        return;
    }

    // Form the complete map, that we will use in dB insert. Assign to relevant variables for later use in finalizeImport()
    const completeResolvedMap: Record<string, number> = {
        ...csvMap.value.resolvedMap,
        ...pendingManuallyResolvedMap.value,
    };

    userResolvedMap.value = pendingManuallyResolvedMap.value;
    finalResolvedMap.value = completeResolvedMap;
    pendingManuallyResolvedMap.value = null;

    // Move to review step
    currentStep.value = "review";
}

async function finalizeImport() {
    isImporting.value = true;

    // 
    if (!userResolvedMap.value || !finalResolvedMap.value || !csvRawData.value) {
        showCustomToast('Errore critico!', '', 'error');
        return;
    }


    try {
        for (const [newAlias, id] of Object.entries(userResolvedMap.value)) {
            await addExerciseAlias(id, newAlias)
        }
        await importCsv(csvRawData.value, finalResolvedMap.value);
        showCustomToast('Importazione completata', 'I dati degli allenamenti sono stati importati.', 'success');
        currentStep.value = 'done';
    } catch (error) {
        console.error(error);
        showCustomToast('Importazione non riuscita', 'I dati degli allenamenti non sono stati modificati.', 'error');
    } finally {
        isImporting.value = false;
    }
}

// Helper to access the exercise id selected from the treeselect component
function selectedTreeValueToExerciseId(value: TreeSelectSelection | undefined | null): number | null {
    if (!value) return null;

    const key = Object.keys(value)[0];
    const id = Number(key);

    return Number.isFinite(id) ? id : null;
}

// Helper to map exercises without alias. Used in treeselect.
type TreeNode = {
    key: string;
    label: string;
    selectable: boolean;
    data?: {
        exerciseId?: number;
    };
    children?: TreeNode[];
}

function exercisesToTree(rows: { muscle_id: number, muscle_name: string, exercise_id: number, exercise_name: string }[]): TreeNode[] {
    const muscles = new Map<number, TreeNode>();

    for (const row of rows) {
        if (!muscles.has(row.muscle_id)) {
            muscles.set(row.muscle_id, {
                key: `${row.muscle_id}`,
                label: row.muscle_name,
                selectable: false,
                children: []
            });
        }

        muscles.get(row.muscle_id)!.children!.push({
            key: `${row.exercise_id}`,
            selectable: true,
            label: row.exercise_name,
            data: {
                exerciseId: row.exercise_id
            }
        });
    }

    return [...muscles.values()];
}

// Custom exercise logic
let customExerciseCsvName = ref<string | undefined>();
let customExerciseAlias = ref<string | undefined>();
let customExercisePrimaryMuscle = ref<number>();
let customExerciseSecondaryMuscle = ref<number[]>([]);
let customExerciseType = ref<ExerciseType | null>(null);
let customExerciseIsFullBodyweight = ref<boolean>(false);

const customExerciseEquipment = ref<EquipmentType | null>(null);

const showBodyweightToggle = computed(() => {
    const type = customExerciseType.value;
    return type === 'reps_only' || type === 'bodyweight_assisted_reps' || type === 'bodyweight_reps';
});

watch(customExerciseType, (newType: ExerciseType | null) => {
    if (newType !== 'reps_only' && newType !== 'bodyweight_assisted_reps' && newType !== 'bodyweight_reps') {
        customExerciseIsFullBodyweight.value = false;
    }
});

/**
 * Finalizes the creation of a custom exercise.
 *
 * This function:
 * - Validates that all required fields have been filled.
 * - Creates a `NewExercise` object from the form data.
 * - Inserts the custom exercise into the database.
 * - Displays a success or error toast depending on the outcome.
 * 
 * Note:
 * The user only inputs the alias of this new exercise: doing otherwise would allow the user to typo and the whole thing breaks.
 *
 * @async
 * @returns {Promise<void>} Resolves when the operation is complete.
 */
async function finalizeCustomExercise() {
    // Validation
    if (!customExerciseEquipment.value || !customExerciseType.value || !customExerciseAlias.value || !customExerciseCsvName.value || !customExercisePrimaryMuscle.value) {
        console.log(customExerciseCsvName.value, customExerciseAlias.value, customExerciseEquipment.value, customExerciseType.value)
        showCustomToast('Compila tutti i campi!', '', 'warn')
        return
    }

    // Insertion logic
    try {
        const customExercise: NewExercise = {
            name: customExerciseCsvName.value,
            exerciseType: customExerciseType.value,
            equipment: customExerciseEquipment.value,
            hundredPercentBodyweightExercise: customExerciseIsFullBodyweight.value ? 1 : 0,
            volumeDoublingSupported: 0,
            comparableExercise: 0,
        };
        const customExerciseId = await insertCustomExercise(customExercise, customExerciseAlias.value, customExercisePrimaryMuscle.value, customExerciseSecondaryMuscle.value)

        // The following object is used to display the newly created exercise to the user.
        createdExercisesByCsvTitle.value[customExerciseCsvName.value] = {
            id: customExerciseId,
            csvName: customExerciseCsvName.value,
            alias: customExerciseAlias.value,
            equipment: customExerciseEquipment.value,
            exerciseType: customExerciseType.value,
            primaryMuscle: customExercisePrimaryMuscle.value,
            secondaryMuscle: customExerciseSecondaryMuscle.value
        };
        await mapFile()
        showCustomToast('Esercizio inserito con successo!', '', 'success')
    } catch (error) {
        console.error('Error inserting custom exercise:', error);
        showCustomToast('Errore durante l\'inserimento dell\'esercizio', '', 'error')
        return
    } finally {
        toggleCustomExerciseDialog(false)
    }


}

function toggleCustomExerciseDialog(b: boolean, csvName?: string) {
    // Clear data
    customExerciseCsvName.value = undefined;
    customExerciseAlias.value = undefined;
    customExerciseEquipment.value = null;
    customExerciseType.value = null;
    customExercisePrimaryMuscle.value = undefined;
    customExerciseSecondaryMuscle.value = [];

    // open or close dialog
    customExerciseCsvName.value = csvName ?? undefined
    isAddingNewExercise.value = b
}

function getMappedExerciseType(data: { name: string; id: number }): ExerciseType | undefined {
    return savedExercises.value.find(ex => ex.id === data.id)?.exerciseType || createdExercisesByCsvTitle.value[data.name]?.exerciseType;
}

</script>
