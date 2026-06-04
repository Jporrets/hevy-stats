// This file is the orchestrator of the CSV import pipeline.
// It also handles parsing.
import Papa from "papaparse";
import validateRow from "./csvValidationService";
import insertCsvData from "../repositories/csvInsertionRepository";
import WorkoutSet from "../types/workoutSet";
import csvRow from "../types/csvRowSchema";
import { readTextFile } from '@tauri-apps/plugin-fs';

export default async function importCsv(filePath: string): Promise<void> {
    const fileContent = await readTextFile(filePath);
    console.log('File read successfully, lenght is: ', fileContent.length)

    try {
        const csvData: WorkoutSet[] = parseCsv(fileContent);
        console.log('parsing complete, validation complete! \n\nBeginning insertions')

        await insertCsvData(csvData);
        console.log('CSV data imported successfully!');
        return;
    } catch (error) {
        console.error('Error importing CSV data:', error);
        throw error;
    }
}

function parseCsv(fileContent: string): WorkoutSet[] {
    const result = Papa.parse<csvRow>(fileContent, {
        header: true,
        skipEmptyLines: true,
        transformHeader: (header) => header.trim(),
        transform: (value) => value.trim(),
    });

    if (result.errors.length > 0) {
        const messages = result.errors.map(e => `Row ${e.row}: ${e.message}`).join('\n');
        throw new Error(`CSV parse failed:\n${messages}`);
    }

    
    return result.data.map((row, index) => {
        try {
            return validateRow(row);
        } catch (error) {
            console.error(`Error validating row ${index + 1}:`, error);
            throw error;
        }
    });
}
