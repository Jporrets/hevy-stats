//
import getDb from '../../database/db';
import { parsedCsvMeasurement } from "../measurements-import/csvValidationService";


/**
 * Imports body measurement data into the database from a CSV-parsed dataset.
 *
 * This function performs a full replacement import:
 * - Opens a database transaction.
 * - Deletes all existing rows from the `body_measurements` table.
 * - Inserts every provided measurement row.
 * - Commits the transaction if all inserts succeed.
 * - Rolls back the transaction if any insert fails.
 *
 * Expected input data:
 * - `date` must be provided and must match the expected date format.
 * - All measurement fields are optional and may be omitted.
 * - Numeric measurements should already be validated before reaching this
 *   function.
 *
 * Database constraints:
 * - The `date` column in `body_measurements` is unique.
 * - Duplicate dates will cause the insert transaction to fail.
 * - Invalid numeric values may fail due to database CHECK constraints.
 *
 * @param {NewBodyMeasurement[]} data
 * Array of validated body measurement objects to insert.
 *
 * @throws {Error}
 * Throws the original database error after rolling back the transaction.
 */
export async function insertCsvMeasurementData(data: parsedCsvMeasurement[]) {
    const db = await getDb();

    // Begin transaction to ensure atomicity
    await db.execute('BEGIN TRANSACTION');

    try {
        // Attempt to clear existing data
        await db.execute('DELETE FROM workouts');

        for (const measurement of data) {
            await db.execute(
                `
                    INSERT INTO body_measurements (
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
                        $17
                    );
                `,
                [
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
        }

        //
        await db.execute('COMMIT');
    } catch (error) {
        console.error("ORIGINAL ERROR:", error);
        await db.execute('ROLLBACK')
        throw error;
    }
}
