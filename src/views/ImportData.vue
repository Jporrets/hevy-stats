<template>
    <div v-if="currentStep == 'select'" class="import-page">
        <Card class="import-card">
            <!-- Header -->
            <template #title>
                <div class="header">
                    <div class="title-group">
                        <i class="pi pi-arrow-left back-icon" /> <!-- IMPLEMENT BUTTON -->
                        <span>Importazione dati</span>
                    </div>

                    <Button icon="pi pi-question-circle" text rounded severity="secondary" />
                </div>
            </template>

            <template #content>
                <h2>Inserisci i tuoi dati</h2>

                <p class="subtitle">
                    Porta lo storico dei tuoi allenamenti nella piattaforma in pochi secondi.
                </p>

                <!-- InsertButton -->
                <Button icon="pi pi-file-plus" label="Seleziona il file" severity="info" size="large"
                    style="width: 100%;" @click="selectFile" />

                <!-- Features -->
                <div class="features">
                    <div class="feature-card">
                        <i class="pi pi-shield shield"></i>

                        <div>
                            <h4>Secure Transfer</h4>
                            <p>
                                Local file processing. Data never leaves your device.
                            </p>
                        </div>
                    </div>

                    <div class="feature-card">
                        <i class="pi pi-bolt bolt"></i>

                        <div>
                            <h4>Fast Processing</h4>
                            <p>
                                Parse thousands of workout records in seconds.
                            </p>
                        </div>
                    </div>

                    <div class="feature-card">
                        <i class="pi pi-sparkles spark"></i>

                        <div>
                            <h4>Smart Mapping</h4>
                            <p>
                                Automatically matches exercises to your database.
                            </p>
                        </div>
                    </div>
                </div>

            </template>
        </Card>
    </div>

    <div v-if="currentStep == 'map' && csvMap" class="import-page">
        <Card class="import-card">
            <!-- Header -->
            <template #title>
                <div class="header">
                    <div class="title-group">
                        <i class="pi pi-arrow-left back-icon" /> <!-- IMPLEMENT BUTTON -->
                        <span>Validazione dati</span>
                    </div>

                    <Button icon="pi pi-question-circle" text rounded severity="secondary" />
                </div>
            </template>

            <template #content>
                <h2>Map Columns</h2>
                <p class="subtitle">
                    Review and confirm {{ csvMap.unmappedTitles.length }} source fields mapping to your system.
                </p>

                <!-- Newly created exercises, already resolved -->
                <Card v-for="created in createdExercisesByCsvTitle" :key="created.csvName" style="margin-bottom: 1rem;">
                    <template #title>
                        {{ created.csvName }}
                    </template>

                    <template #content>
                        <Message severity="success" :closable="false">
                            Creato e risolto come:
                            <strong>{{ created.alias }}</strong>
                        </Message>
                    </template>
                </Card>

                <!-- Exercises to resolve List -->
                <Card v-for="exerciseToMap in csvMap.unmappedTitles" :key="exerciseToMap" style="margin-bottom: 1rem;">
                    <template #title>{{ exerciseToMap }}</template>
                    <template #content>
                        <TreeSelect v-model="selectedExerciseNodes[exerciseToMap]" selection-mode="single"
                            :options="databaseExercisesToChooseFrom" filter filter-mode="lenient"
                            placeholder="Seleziona l'esercizio">
                            <template #header>
                                Available Files
                            </template>
                            <template #footer>
                                <div class="px-3 pt-1 pb-2 flex justify-between">
                                    <Button label="Add New" severity="secondary" text size="small" icon="pi pi-plus"
                                        @click="toggleCustomExerciseDialog(true, exerciseToMap)" />
                                </div>
                            </template>
                        </TreeSelect>
                    </template>
                </Card>

                <!-- Dialog modal -->
                <Dialog v-model:visible="isAddingNewExercise" modal maximizable header="Nuovo Esercizio"
                    :style="{ width: '25rem' }" @hide="toggleCustomExerciseDialog(false)">
                    <IftaLabel>
                        <InputText id="alias" v-model="customExerciseAlias" />
                        <label for="alias">Nome</label>
                    </IftaLabel>
                    <IftaLabel>
                        <Select inputId="equipmentSelect" :options="newExerciseEquipmentOptions" optionLabel="label"
                            optionValue="value" variant="filled" v-model="customExerciseEquipment" />
                        <label for="equipmentSelect">Equipaggiamento</label>
                    </IftaLabel>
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

                    <Button label="Crea e risolvi definitivamente" @click="finalizeCustomExercise" />


                </Dialog>

                <!-- Progress -->
                <ProgressBar :value="progressValue" :show-value="true" style="margin-bottom: 1rem;" />


                <Button label="Finalize Mapping" :disabled="!canFinalize" @click="finalizeMappings"
                    style="width: 100%;" />

            </template>
        </Card>
    </div>

    <!-- CONFIRM DIV -->
    <div v-if="currentStep === 'review'" class="import-page">
        <Card class="import-card">
            <template #title>
                <div class="header">
                    <div class="title-group">
                        <Button icon="pi pi-arrow-left" text rounded severity="secondary"
                            @click="currentStep = csvMap?.unmappedTitles.length ? 'map' : 'select'" />
                        <span>Conferma importazione</span>
                    </div>

                    <Button icon="pi pi-question-circle" text rounded severity="secondary" />
                </div>
            </template>

            <template #content>
                <Stepper value="3" linear>
                    <StepList>
                        <Step value="1">File</Step>
                        <Step value="2">Mapping</Step>
                        <Step value="3">Conferma</Step>
                    </StepList>
                </Stepper>

                <Message severity="warn" :closable="false" class="mb-3">
                    L'importazione sostituirà tutti i dati presenti con i dati di questo file.
                </Message>

                <Panel header="File selezionato" toggleable>
                    <template #icons>
                        <Tag severity="success" value="workout_data" />
                    </template>

                    <div class="flex justify-content-between w-full mb-2">
                        <span class="text-color-secondary">Rows detected</span>
                        <span class="font-semibold">67</span>
                    </div>

                    <div class="flex justify-content-between w-full mb-2">
                        <span class="text-color-secondary">Columns</span>
                        <span class="font-semibold">18</span>
                    </div>

                    <div class="flex justify-content-between w-full">
                        <span class="text-color-secondary">Target table</span>
                        <span class="font-semibold">Main_Database</span>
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
                                <span>{{savedExercises.find(ex => ex.id === data.id)?.name ||
                                    createdExercisesByCsvTitle[data.name].alias || 'N/A'}}</span>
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

                <div class="flex justify-content-between mt-3">
                    <Button label="Modifica mapping" icon="pi pi-pencil" severity="secondary" outlined
                        @click="currentStep = 'map'" />

                    <Button label="Importa dati" icon="pi pi-upload" severity="success" @click="finalizeImport" />
                </div>
            </template>
        </Card>
    </div>

    <!-- DONE DIV -->
    <div v-if="currentStep === 'done'" class="import-page">
        <Card class="import-card">
            <template #title>
                <div class="header">
                    <div class="title-group">
                        <Button icon="pi pi-arrow-left" text rounded severity="secondary"
                            @click="currentStep = 'select'" />
                        <span>Importazione completata</span>
                    </div>

                    <Button icon="pi pi-question-circle" text rounded severity="secondary" />
                </div>
            </template>

            <template #content>
                <h2>Importazione completata!</h2>
                <p class="subtitle">
                    I tuoi dati sono stati importati con successo.
                </p>

                <router-link to="/home">
                    <Button label="Torna alla home" icon="pi pi-home" severity="success" />
                </router-link>
            </template>
        </Card>

    </div>
</template>

<script setup lang="ts">
import { importCsv, mapCsvExercises, getCsvRawData } from "../modules/sets-import/csvImportService.ts";
import { open } from "@tauri-apps/plugin-dialog";
import { getExercisesWithoutAlias, updateExerciseAlias, insertCustomExercise } from "../modules/sets-import/csvInsertionRepository.ts";
import { retrieveMuscles, retrieveExercises } from "../repositories/retrieves.ts";
import { Muscle, Exercise } from "../types/dbTypes.ts";
import { NewExercise, EquipmentType } from "../types/dbTypes.ts";
import useAppToast from '../services/toastService.ts';

import { ref, computed, onMounted } from 'vue'
import {
    Button, Card, ProgressBar, TreeSelect, Message, DataTable, Dialog, InputText, IftaLabel, Select, MultiSelect, Column, Panel, Stepper, Tag, StepList, Step, Divider
} from "primevue";

// onMounted
onMounted(async () => {
    savedMuscles.value = await retrieveMuscles()
    savedExercises.value = await retrieveExercises()
})

// General vars
let savedExercises = ref<Exercise[]>([]);
let savedMuscles = ref<Muscle[]>();

// Var for page control
type ImportStep = 'select' | 'map' | 'review' | 'done';
let currentStep = ref<ImportStep>('select');
let isAddingNewExercise = ref<boolean>(false);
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
    primaryMuscle: number;
    secondaryMuscle?: number[];
};
let createdExercisesByCsvTitle = ref<Record<string, CreatedExerciseResolution>>({});

const canFinalize = computed(() => {
    if (!csvMap.value) return false;

    for (const title of csvMap.value.unmappedTitles) {
        const selected = selectedExerciseNodes.value[title];
        const id = selectedTreeValueToExerciseId(selected);

        console.log(title, selected, id);
    }
    console.log('deb' + csvMap.value.unmappedTitles.every((title) => {
        return selectedTreeValueToExerciseId(selectedExerciseNodes.value[title]) !== null;
    }))
    return csvMap.value.unmappedTitles.every((title) => {
        return selectedTreeValueToExerciseId(selectedExerciseNodes.value[title]) !== null;
    });
});

const progressValue = computed(() => {
    if (!csvMap.value) return 0;

    const total = csvMap.value.unmappedTitles.length;
    if (total === 0) return 100;

    const completed = csvMap.value.unmappedTitles.filter((title) => {
        console.log('debug123', selectedExerciseNodes.value[title])
        return selectedTreeValueToExerciseId(selectedExerciseNodes.value[title]) !== null;
    }).length;

    return Math.round((completed / total) * 100);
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
    createdExercisesByCsvTitle.value = {};
    databaseExercisesToChooseFrom.value = [];

    // Load file raw data trycatch
    try {
        const res = await getCsvRawData(path);
        csvRawData.value = res.csvData;
        csvFileStats.value = res.fileStats;
    } catch (error) {
        console.error('Error reading CSV file:', error);
        showCustomToast('Errore durante la lettura del file CSV', '', 'danger');
        return;
    }


    // fire loading process
    await mapFile()
}

async function mapFile() {
    // Check if raw data is available
    if (!csvRawData.value) {
        console.error('No CSV raw data available for mapping');
        showCustomToast('Errore critico: dati CSV non disponibili', '', 'danger');
        return;
    }

    // Acess raw data var and map it
    try {
        csvMap.value = await mapCsvExercises(csvRawData.value)
    } catch (error) {
        console.error('Error mapping CSV data:', error);
        showCustomToast('Errore durante la mappatura dei dati CSV', '', 'danger');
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

    // Gets available exercises that dont have an alias
    const rows = await getExercisesWithoutAlias();
    databaseExercisesToChooseFrom.value = exercisesToTree(rows ?? []);



    currentStep.value = "map";
}

async function finalizeMappings() {
    if (!csvMap.value) {
        showCustomToast('Errore critico!', '', 'danger');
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

    // Validation: we only check for duplicates in the user inserted Record<string, number> manuallyResolvedMap.
    // This is because while importing csv data, mapCsvExercises MAY return
    // duplicate strings pointing to the same exercise where the first is english and the latter the italian alias. That is consistent with dB setup.
    // We only want to prevent user from inserting two aliases to an exercise, which is not allowed at dB level.
    if (new Set(Object.values(manuallyResolvedMap)).size !== Object.values(manuallyResolvedMap).length) {
        showCustomToast('Ci sono esercizi duplicati', 'Cambiare mapping', 'warn');
        return;
    }

    // Form the complete map, that we will use in dB insert. Assign to relevant variables for later use in finalizeImport()
    const completeResolvedMap: Record<string, number> = {
        ...csvMap.value.resolvedMap,
        ...manuallyResolvedMap,
    };

    userResolvedMap.value = manuallyResolvedMap;
    finalResolvedMap.value = completeResolvedMap;
    console.log('Final resolved map:', finalResolvedMap.value);

    // Move to review step
    currentStep.value = "review";
}

async function finalizeImport() {
    // 
    if (!userResolvedMap.value || !finalResolvedMap.value || !csvRawData.value) {
        showCustomToast('Errore critico!', '', 'danger');
        return;
    }


    try {
        for (const [newAlias, id] of Object.entries(userResolvedMap.value)) {
            await updateExerciseAlias(id, newAlias)
        }
        await importCsv(csvRawData.value, finalResolvedMap.value);
        showCustomToast('Import completed', 'CSV data imported successfully.', 'success');
        currentStep.value = 'done';
    } catch (error) {
        console.error(error);
        showCustomToast('Import failed', 'Could not import CSV data.', 'danger');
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

type EquipmentOption = {
    label: string;
    value: EquipmentType;
};

const customExerciseEquipment = ref<EquipmentType | null>(null);

const newExerciseEquipmentLabels: Record<EquipmentType, string> = {
    Barbell: 'Bilanciere',
    Bodyweight: 'Corpo libero',
    Cable: 'Cavi',
    Dumbbell: 'Manubri',
    Gymnastics: 'Ginnastica',
    Kettlebell: 'Kettlebell',
    Machine: 'Macchina',
    Other: 'Altro',
    Plate: 'Disco',
    'Resistance Band': 'Elastico',
    Suspension: 'Sospensione',
};

const newExerciseEquipmentOptions: EquipmentOption[] = Object.entries(
    newExerciseEquipmentLabels
).map(([value, label]) => ({
    label,
    value: value as EquipmentType,
}));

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
    if (!customExerciseEquipment.value || !customExerciseAlias.value || !customExerciseCsvName.value || !customExercisePrimaryMuscle.value) {
        console.log(customExerciseCsvName.value, customExerciseAlias.value, customExerciseEquipment.value)
        showCustomToast('Compila tutti i campi!', '', 'warn')
        return
    }

    // Insertion logic
    try {
        const customExercise: NewExercise = { name: customExerciseCsvName.value, alias: customExerciseAlias.value, equipment: customExerciseEquipment.value }
        const customExerciseId = await insertCustomExercise(customExercise, customExercisePrimaryMuscle.value, customExerciseSecondaryMuscle.value)

        createdExercisesByCsvTitle.value[customExerciseCsvName.value] = {
            id: customExerciseId,
            csvName: customExerciseCsvName.value,
            alias: customExerciseAlias.value,
            equipment: customExerciseEquipment.value,
            primaryMuscle: customExercisePrimaryMuscle.value,
            secondaryMuscle: customExerciseSecondaryMuscle.value
        };
        await mapFile()
        showCustomToast('Esercizio inserito con successo!', '', 'success')
    } catch {
        showCustomToast('Errore critico', '', 'danger')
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
    customExercisePrimaryMuscle.value = undefined;
    customExerciseSecondaryMuscle.value = [];

    // open or close dialog
    customExerciseCsvName.value = csvName ?? undefined
    isAddingNewExercise.value = b
}

</script>

<style scoped>
.import-page {
    display: flex;
    justify-content: center;
    padding: 2rem;
    min-height: 100vh;
}

.import-card {
    width: 100%;
    max-width: 480px;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.title-group {
    display: flex;
    align-items: center;
    gap: 0.75rem;
    font-size: 1.25rem;
    font-weight: 700;
}

.back-icon {
    cursor: pointer;
}

h2 {
    text-align: center;
    margin-bottom: 0.5rem;
}

.subtitle {
    text-align: center;
    opacity: 0.8;
    margin-bottom: 2rem;
}

.features {
    margin-top: 2rem;
    display: flex;
    flex-direction: column;
    gap: 0.75rem;
}

.feature-card {
    display: flex;
    gap: 1rem;
    padding: 1rem;
    border: 1px solid var(--p-surface-border);
    border-radius: 0.75rem;
}

.feature-card i {
    font-size: 1.25rem;
    margin-top: 0.25rem;
}

.feature-card h4 {
    margin: 0;
    font-size: 0.95rem;
}

.feature-card p {
    margin: 0.25rem 0 0;
    opacity: 0.7;
    font-size: 0.85rem;
}
</style>