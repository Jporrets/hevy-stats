// This repository is responsible for statistics concerning workout / routine specific analysis.
import getDb from '../database/db'

// ----------------- ********* ------------------

/**
 * Computes aggregate statistics for a single workout.
 *
 * The returned metrics include:
 * - Total training volume (Σ weight × reps).
 * - Workout duration in seconds.
 * - Total number of performed sets.
 * - Muscle distribution, expressed as the percentage of weighted sets
 *   attributed to each muscle.
 *
 * Muscle distribution is calculated from the muscles associated with each
 * exercise:
 * - Primary muscles contribute a weight of **1.0** per performed set.
 * - Secondary muscles contribute a weight of **0.5** per performed set.
 *
 * The weighted contributions are normalized so that the percentages sum to 100.
 * This approach is preferred over using volume load, as absolute weight is
 * influenced by the exercise or machine rather than the muscles being trained.
 *
 * @param workoutId - The ID of the workout to summarize.
 * @returns An object containing:
 * - `workoutId`: Workout identifier.
 * - `workoutTitle`: Workout title.
 * - `totalVolume`: Total volume load (kg × reps).
 * - `trainingTimeSeconds`: Workout duration in seconds.
 * - `totalSets`: Number of performed sets.
 * - `muscleDistribution`: Mapping of muscle names to their percentage of the
 *   workout's weighted set contribution.
 *
 * @throws {Error} If the database query fails.
 */
export async function workoutGenericData(workoutId: number) {
    const db = await getDb();

    const query = `
        WITH
        workout_stats AS (
            SELECT
                w.id,
                w.title,
                ROUND(SUM(COALESCE(s.weight_kg, 0) * COALESCE(s.reps, 0)), 2) AS total_volume,
                COUNT(s.id) AS total_sets,
                CAST(strftime('%s', w.end_time) AS INTEGER) -
                CAST(strftime('%s', w.start_time) AS INTEGER) AS training_time_seconds
            FROM workouts w
            LEFT JOIN workout_exercises we
                ON we.workout_id = w.id
            LEFT JOIN sets s
                ON s.workout_exercise_id = we.id
            WHERE w.id = $1
            GROUP BY w.id
        ),

        muscle_sets AS (
            SELECT
                m.name AS muscle,
                SUM(
                    CASE em.role
                        WHEN 'primary' THEN 1.0
                        WHEN 'secondary' THEN 0.5
                    END
                ) AS weighted_sets
            FROM workout_exercises we
            JOIN sets s
                ON s.workout_exercise_id = we.id
            JOIN exercise_muscles em
                ON em.exercise_id = we.exercise_id
            JOIN muscles m
                ON m.id = em.muscle_id
            WHERE we.workout_id = $1
            GROUP BY m.id, m.name
        ),

        muscle_distribution AS (
            SELECT
                json_group_object(
                    muscle,
                    ROUND(
                        100.0 * weighted_sets /
                        (SELECT SUM(weighted_sets) FROM muscle_sets),
                        1
                    )
                ) AS muscle_distribution
            FROM muscle_sets
        )

        SELECT
            ws.id,
            ws.title,
            ws.total_volume,
            ws.training_time_seconds,
            ws.total_sets,
            md.muscle_distribution
        FROM workout_stats ws
        CROSS JOIN muscle_distribution md;
    `;

    try {
        const res: { workout_id: number, workout_title: string, total_volume: number, training_time_seconds: number, total_sets: number, muscle_distribution: string }[] = await db.select(query, [workoutId, workoutId]);
        const stats = {
            workoutId: res[0].workout_id,
            workoutTitle: res[0].workout_title,
            totalVolume: res[0].total_volume,
            trainingTimeSeconds: res[0].training_time_seconds,
            totalSets: res[0].total_sets,
            muscleDistribution: JSON.parse(res[0].muscle_distribution) as Record<string, number>,
        };

        return stats;
    } catch (error) {
        throw new Error('Error in workoutGenericData' + error)
    }
}

// ----------------- ********* ------------------

// ----------------- ROUTINE ANALYSIS ------------------
// We identify routines by workout titles only.

export async function lastTrained(routine_title: string) {
    const db = await getDb();

    const query = `
        SELECT end_time
        FROM workouts
        WHERE title = $1
        ORDER BY end_date DESC
        LIMIT 1;
    `;

    try {
        const res: { end_time: string }[] = await db.select(query, [routine_title]);
        return res[0].end_time;
    } catch (error) {
        throw new Error('Error in lastTrained' + error);
    }
}
