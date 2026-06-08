import { getDb } from '../database/db';
import WorkoutSet from '../types/workoutSet';

/**
* Inserts workout set data from a parsed CSV into the SQLite database in batched form.
*
* This function performs a full replacement of the `sets` table:
* - Begins a transaction to ensure atomicity (all-or-nothing behavior)
* - Deletes all existing rows in the `sets` table
* - Inserts new rows in batches for performance reasons
*
* Each batch is inserted using a single multi-row INSERT statement with parameterized values
* to reduce the number of database round-trips.
*
* @param csvData - Array of workout sets parsed and normalized from CSV input
* @throws Throws an error if any insert fails; triggers rollback of the transaction
*/
export async function insertCsvData(csvData: WorkoutSet[]) {
    const db = await getDb();

    // Begin transaction to ensure atomicity
    await db.execute('BEGIN TRANSACTION');
    // Insert new data from CSV in batches
    try {
        // Attempt to clear existing data
        await db.execute('DELETE FROM sets');

        const BATCH_SIZE = 40;

        for (let i = 0; i < csvData.length; i += BATCH_SIZE) {
            const batch = csvData.slice(i, i + BATCH_SIZE);

            const placeholders = batch.map(() => '(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)').join(', ');
            const values = batch.flatMap((set: WorkoutSet) => [
                set.title,
                set.startTime,
                set.endTime,
                set.exerciseTitle,
                set.referenceExerciseId,
                set.setIndex,
                set.setType,
                set.description ?? null,
                set.supersetId ?? null,
                set.exerciseNotes ?? null,
                set.weightKg ?? null,
                set.reps ?? null,
                set.distanceKm ?? null,
                set.durationSeconds ?? null,
                set.rpe ?? null
            ]);
            console.log(`Batch ${i / BATCH_SIZE}`);
            console.log(batch);

            await db.execute(
                `
                INSERT INTO sets
                (title, start_time, end_time, exercise_title, reference_exercise_id, set_index, set_type, description, superset_id, exercise_notes, weight_kg, reps, distance_km, duration_seconds, rpe)
                VALUES ${placeholders}
                `, values
            );
        }

        await db.execute('COMMIT');
    } catch (error) {
        console.error("ORIGINAL ERROR:", error);
        await db.execute('ROLLBACK')
        throw error;
    }
}

// Helper function

/**
 * This function returns the id of an exercise given a title. It searches thru aliases (italian) first, then names (eng).
 * @param exerciseTitle
 * @returns number: id
 * @returns null, if no id is found
 */
export async function getExerciseId(exerciseTitle: string) {
    const db = await getDb();

    // Tries to retrieve exercise id by searching thru aliases first
    const aliasQuery = "SELECT id FROM exercises WHERE alias = $1"
    try {
        const res: { id: number }[] = await db.select(aliasQuery, [exerciseTitle])
        if (res.length > 0) {
            return res[0].id
        }
    } catch (error) {
        throw new Error("Error in getExerciseId, csvInsertionRepository" + error)
    }

    // Tries to retrieve exercise id by searching thru original english names
    const ogQuery = "SELECT id FROM exercises WHERE name = $1"
    try {
        const res: { id: number }[] = await db.select(ogQuery, [exerciseTitle])
        if (res.length > 0) {
            return res[0].id
        }
    } catch (error) {
        throw new Error("Error in getExerciseId, csvInsertionRepository" + error)
    }

    return null;
}

/**
 * Updates the alias of an exercise in the database, but only if the alias is currently empty (NULL).
 *
 * This function will:
 * - Set the `alias` column to `newAlias` for the row where `name` matches.
 * - Only perform the update if `alias` is currently `NULL`.
 *
 * @param name - The name of the exercise to update.
 * @param newAlias - The new alias to assign to the exercise.
 * @throws Will throw an error if the database update fails (e.g., due to a UNIQUE constraint violation).
 */
export async function updateExerciseAlias(name: string, newAlias: string) {
    const db = await getDb();
    const query = "UPDATE exercises SET alias = $1 WHERE name = $2 AND alias IS NULL"
    await db.execute(query, [newAlias, name])
    // FUNC NEEDS TESTING AND CONFIRMATION
}
