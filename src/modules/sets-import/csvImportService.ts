// This file is the orchestrator of the CSV import pipeline.
// It also handles parsing.

import Papa from "papaparse";
import validateRow from "../sets-import/csvValidationService";
import { ParsedCsvSet } from "../sets-import/csvValidationService";
import {
  insertCsvData,
  getExerciseId,
} from "../../modules/sets-import/csvInsertionRepository";
import SetCsvRow from "./csvRowSchema";
import normalizeCsvData from "./csvNormalizationService";
import { readTextFile, stat } from "@tauri-apps/plugin-fs";

/**
 * Normalizes the parsed CSV data to follow dB schema, reference exercise IDs, and inserts it into the database.
 * @param csvData - Array of validated, parsed CSV row objects.
 * @param exerciseIdMap - A key-value map linking exercise titles to their database IDs.
 * @returns A promise that resolves when the insertion is complete.
 * @throws An error if a mapping is missing for an exercise or if the insertion fails.
 */
export async function importCsv(
  csvData: ParsedCsvSet[],
  exerciseIdMap: Record<string, number>,
): Promise<void> {
  try {
    // Call the normalization function, which will handle enriching the CSV data with database exercise IDs and structuring it for insertion.
    const normalizedData = normalizeCsvData(csvData, exerciseIdMap);
    console.log('Data successfully normalized. Proceeding to insertion stage.');

    await insertCsvData(normalizedData);
    console.log("CSV data imported successfully!");
    return;
  } catch (error) {
    console.error("Error importing CSV data:", error);
    throw error;
  }
}

/**
 * Reads the content of a given CSV, parses and validates it. This is a standalone function to prevent multiple file readings.
 * @param filePath
 * @returns object containingparsed content as a ParsedCsvSet[] and the file statistics
 */
export async function getCsvRawData(filePath: string) {
  const fileContent = await readTextFile(filePath);
  const fileStats = await stat(filePath);
  console.log("File read successfully, lenght is: ", fileContent.length);

  const csvData: ParsedCsvSet[] = parseCsv(fileContent);
  return { csvData, fileStats };
}

/**
 * Checks which exercises already exist in the database.
 * Separates found exercises from unmapped titles so the UI can request user clarification.
 * - Note: Two different titles may point to the same exercise: That is not a dB feature (only one alias per exercise is allowed),
 * but is rather due to the fact that exercise names are allowed in italian (alias) and english (exercise_title). Therefore,
 * frontend must assume that user is reviewing only italian aliases as exercises present in their csv with english titles have already been properly mapped.
 * @param csvData - File content of the CSV file.
 * @returns An object containing successfully resolved maps and unmapped titles.
 */
export async function mapCsvExercises(csvData: ParsedCsvSet[]) {
  // Read data, loop thru every line and check if we can find the exercise in the dB.
  const uniqueTitles = Array.from(
    new Set(csvData.map((row) => row.exerciseTitle)),
  );

  const mappingResults = [];
  for (const title of uniqueTitles) {
    const id = await getExerciseId(title);
    mappingResults.push({ title, id });
  }

  const resolvedMap: Record<string, number> = {};
  const unmappedTitles: string[] = [];

  for (const result of mappingResults) {
    if (result.id) {
      console.log(result.title, result.id, "MAPPED");
      resolvedMap[result.title] = result.id;
    } else {
      console.warn(result.title, "UNMAPPED");
      unmappedTitles.push(result.title);
    }
  }

  // Return the parsed data AND the mapping status to the UI
  return {
    resolvedMap, // { "Bench Press": "123", "Squat": "456" }
    unmappedTitles, // ["", "Squatting"] -> Needs user input
  };
}

/**
 * Parses raw CSV text data into structured objects using PapaParse and validates each row.
 * Note:
 * - This function normalizes mixed CRLF/LF line endings so that papaparse does not merge rows.
 * * @param fileContent - The raw text content of the CSV file.
 * @returns An array of validated and parsed CSV set structures.
 * @throws An error if PapaParse encounters syntax issues or if row validation fails.
 */
function parseCsv(fileContent: string): ParsedCsvSet[] {
  // Normalize mixed CRLF/LF line endings to LF so PapaParse doesn't merge rows and report false "Too many fields" errors.
  const normalizedContent = fileContent.replace(/\r\n/g, "\n");

  const result = Papa.parse<SetCsvRow>(normalizedContent, {
    header: true,
    skipEmptyLines: true,
    delimiter: ",",
    newline: "\n",
    transformHeader: (header) => header.trim(),
    transform: (value) => value.trim(),
  });

  if (result.errors.length > 0) {
    const messages = result.errors
      .map((e) => `Row ${e.row}: ${e.message}`)
      .join("\n");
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
