// This file is the orchestrator of the CSV import pipeline.
// It also handles parsing.

import Papa from "papaparse";
import validateRow from "../measurements-import/csvValidationService";
import { parsedCsvMeasurement } from "../measurements-import/csvValidationService";
import {
    insertCsvMeasurementData,
    MeasurementImportResult,
} from "../../modules/measurements-import/csvMeasurementInsertionRepository";
import BodyMeasurementRow from "./csvRowSchema";
import { readTextFile, stat } from "@tauri-apps/plugin-fs";

/**
 * Attempts to insert CSV measurement data in dB.
 * @param csvMeasurementData Array of validated, parsed CSV measurement rows objects.
 * @returns A promise that resolves when the insertion is complete.
 * @throws An error if the dB query fails
 */
export async function importMeasurementsCsv(
    csvMeasurementData: parsedCsvMeasurement[],
): Promise<MeasurementImportResult> {
    try {
        const result = await insertCsvMeasurementData(csvMeasurementData);
        console.log('Measurement insertion completed successfully!');
        return result;
    } catch (error) {
        throw new Error('Error in importMeasurementsCsv function' + error);
    }
}

/**
 * Reads the content of a given CSV, parses and validates it. This is a standalone function to prevent multiple file readings.
 * @param filePath
 * @returns object containingparsed content as a ParsedCsvSet[] and the file statistics
 */
export async function getMeasurementRawData(filePath: string) {
    const fileContent = await readTextFile(filePath);
    const fileStats = await stat(filePath);
    console.log("File read successfully, lenght is: ", fileContent.length);

    const csvData: parsedCsvMeasurement[] = parseMeasurementCsv(fileContent);
    return { csvData, fileStats };
}

/**
 * Parses raw CSV text data into structured objects using PapaParse and validates each row.
 *  * Note:
 * - This function normalizes mixed CRLF/LF line endings so that papaparse does not merge rows.
 * * @param fileContent - The raw text content of the CSV file.
 * @returns An array of validated and parsed CSV set structures.
 * @throws An error if PapaParse encounters syntax issues or if row validation fails.
 */
function parseMeasurementCsv(fileContent: string): parsedCsvMeasurement[] {
    // Normalize mixed CRLF/LF line endings to LF so PapaParse doesn't merge rows and report false "Too many fields" errors.
    const normalizedContent = fileContent.replace(/\r\n/g, "\n");

    const result = Papa.parse<BodyMeasurementRow>(normalizedContent, {
        header: true,
        skipEmptyLines: false,
        transformHeader: (header) => header.trim(),
        transform: (value) => value.trim(),
    });

    if (result.errors.length > 0) {
        const messages = result.errors
            .map((e) => `Row ${e.row}: ${e.message}`)
            .join("\n");
        throw new Error(`CSV parse failed:\n${messages}`);
    }

    const measurements = result.data.map((row, index) => {
        try {
            if (Object.values(row).every((value) => value.trim() === '')) {
                throw new Error(`Empty measurement row at CSV row ${index + 2}.`);
            }
            return validateRow(row);
        } catch (error) {
            console.error(`Error validating row ${index + 1}:`, error);
            throw error;
        }
    });

    return measurements;
}
