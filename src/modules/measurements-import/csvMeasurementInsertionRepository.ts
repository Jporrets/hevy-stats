//
import getDb from '../../database/db';
import { parsedCsvMeasurement } from "../measurements-import/csvValidationService";

const IMPORT_SOURCE = 'import';

export interface MeasurementImportResult {
    removedImportedRecords: number;
    insertedRecords: number;
    preservedManualRecords: number;
}

/**
 * Imports body measurement data into the database from a CSV-parsed dataset.
 *
 * This function replaces only data from a previous CSV import:
 * - Opens a database transaction.
 * - Deletes existing `body_measurements` rows whose source is `import`.
 * - Inserts every provided measurement row with source `import`.
 * - Preserves manual rows. If a manual row has the same date, the manual row wins.
 * - Commits the transaction if all inserts succeed.
 * - Rolls back the transaction if any insert fails.
 *
 * Expected input data:
 * - `date` must be provided, normalized, and unique within the import.
 * - All measurement fields are optional and may be omitted.
 * - Numeric measurements should already be validated before reaching this
 *   function.
 *
 * Database constraints:
 * - The `date` column in `body_measurements` is unique.
 * - A manual record at the same date is preserved and the incoming record is skipped.
 * - Invalid numeric values may fail due to database CHECK constraints.
 *
 * @param data Array of validated body measurement objects to insert.
 * @returns Counts of removed import records, inserted records, and preserved manual records.
 *
 * @throws {Error}
 * Throws the original database error after rolling back the transaction.
 */
export async function insertCsvMeasurementData(
    data: parsedCsvMeasurement[],
): Promise<MeasurementImportResult> {
    const db = await getDb();

    // Begin transaction to ensure atomicity
    await db.execute('BEGIN TRANSACTION');

    try {
        const deleteResult = await db.execute(
            'DELETE FROM body_measurements WHERE source = $1',
            [IMPORT_SOURCE],
        );
        let insertedRecords = 0;
        let preservedManualRecords = 0;

        for (const measurement of data) {
            const insertResult = await db.execute(
                `
                    INSERT INTO body_measurements (
                        source,
                        date,
                        weight_kg,
                        fat_percent,
                        neck_cm,
                        shoulder_cm,
                        chest_cm,
                        left_bicep_cm,
                        right_bicep_cm,
                        left_forearm_cm,
                        right_forearm_cm,
                        abdomen_cm,
                        waist_cm,
                        hips_cm,
                        left_thigh_cm,
                        right_thigh_cm,
                        left_calf_cm,
                        right_calf_cm
                    )
                    VALUES (
                        $1,
                        $2,
                        $3,
                        $4,
                        $5,
                        $6,
                        $7,
                        $8,
                        $9,
                        $10,
                        $11,
                        $12,
                        $13,
                        $14,
                        $15,
                        $16,
                        $17,
                        $18
                    ) ON CONFLICT(date) DO NOTHING;
                `,
                [
                    IMPORT_SOURCE,
                    measurement.date,

                    measurement.weightKg ?? null,
                    measurement.fatPercent ?? null,
                    measurement.neckCm ?? null,
                    measurement.shoulderCm ?? null,
                    measurement.chestCm ?? null,
                    measurement.leftBicepCm ?? null,
                    measurement.rightBicepCm ?? null,
                    measurement.leftForearmCm ?? null,
                    measurement.rightForearmCm ?? null,
                    measurement.abdomenCm ?? null,
                    measurement.waistCm ?? null,
                    measurement.hipsCm ?? null,
                    measurement.leftThighCm ?? null,
                    measurement.rightThighCm ?? null,
                    measurement.leftCalfCm ?? null,
                    measurement.rightCalfCm ?? null,
                ]
            );

            if (insertResult.rowsAffected === 1) {
                insertedRecords++;
            } else {
                preservedManualRecords++;
            }
        }

        await db.execute('COMMIT');
        return {
            removedImportedRecords: deleteResult.rowsAffected,
            insertedRecords,
            preservedManualRecords,
        };
    } catch (error) {
        console.error("ORIGINAL ERROR:", error);
        await db.execute('ROLLBACK')
        throw error;
    }
}
