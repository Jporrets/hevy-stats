import { getDb } from '../database/db';
import WorkoutSet from '../types/workoutSet';

export default async function insertCsvData(csvData: WorkoutSet[]) {
    const db = await getDb();

    // Begin transaction to ensure atomicity
    await db.execute('BEGIN TRANSACTION');

    // Attempt to clear existing data
    try {
        await db.execute('DELETE FROM sets');
    } catch (error) {
        await db.execute('ROLLBACK');
        console.error('Error clearing existing data:', error);
        throw error;
    }

    // Insert new data from CSV in batches
    try {
        const BATCH_SIZE = 50;

        for (let i = 0; i < csvData.length; i += BATCH_SIZE) {
            const batch = csvData.slice(i, i + BATCH_SIZE);
            
            const placeholders = batch.map(() => '(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)').join(', ');
            const values = batch.flatMap((set: WorkoutSet) => [
                set.title,
                set.startTime,
                set.endTime,
                set.exerciseTitle,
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

            await db.execute(
                `
                INSERT INTO sets
                (title, start_time, end_time, exercise_title, set_index, set_type, description, superset_id, exercise_notes, weight_kg, reps, distance_km, duration_seconds, rpe)
                VALUES ${placeholders}
                `, values
            );
        }
        await db.execute('COMMIT');
    } catch (error) {
        await db.execute('ROLLBACK');
        console.error('Error inserting CSV data:', error);
        throw error;
    }
}
