// This repository is responsible for retrieving generic data from the dB
// Generic data includes: ...
import getDb from "../database/db"


/**
 * Returns aggregate training statistics for workouts started within a given
 * time period.
 *
 * The queried interval is start-inclusive and end-exclusive:
 * `startDate <= workout.start_time < endDate`.
 *
 * The returned statistics include:
 * - Total training duration in seconds.
 * - Total number of recorded sets.
 * - Total volume load, using the shared weighted and full-bodyweight rules.
 * - Average recorded RPE.
 * - Total number of exercise occurrences.
 * - Average number of sets per exercise occurrence.
 *
 * Sets without both `weight_kg` and `reps` do not contribute to volume load.
 * Sets without an RPE value are excluded from the average RPE calculation.
 *
 * `total_exercises` counts exercise occurrences within workouts, not distinct
 * exercise definitions. Performing the same exercise in multiple workouts
 * therefore counts as multiple exercise occurrences.
 *
 * @param startDate - Inclusive period start timestamp in
 * `YYYY-MM-DD HH:mm:ss` format.
 * @param endDate - Exclusive period end timestamp in
 * `YYYY-MM-DD HH:mm:ss` format.
 * @returns Aggregate training statistics for the requested period.
 * `average_rpe` is `null` when no set in the period has a recorded RPE.
 * @throws {Error} If the database query fails.
 */
export async function genericDataForPeriod(start_date: string, end_date: string) {
    const db = await getDb();

    const query = `
        WITH filtered_workouts AS (
            SELECT
                id,
                start_time,
                end_time
            FROM workouts
            WHERE start_time >= $1
            AND start_time < $2
        ),

        period_exercises AS (
            SELECT
                we.id,
                we.exercise_id,
                we.workout_id
            FROM workout_exercises AS we
            JOIN filtered_workouts AS fw
                ON fw.id = we.workout_id
        ),

        period_sets AS (
            SELECT
                s.id,
                s.workout_exercise_id,
                s.weight_kg,
                s.reps,
                s.rpe,
                s.distance_km,
                e.equipment,
                e.exercise_type,
                e.hundred_percent_bodyweight_exercise,
                fw.start_time
            FROM sets AS s
            JOIN period_exercises AS pe
                ON pe.id = s.workout_exercise_id
            JOIN exercises AS e
                ON e.id = pe.exercise_id
            JOIN filtered_workouts AS fw
                ON fw.id = pe.workout_id
        )

        SELECT
            COALESCE(
                (
                    SELECT SUM(
                        CAST(strftime('%s', end_time) AS INTEGER)
                        -
                        CAST(strftime('%s', start_time) AS INTEGER)
                    )
                    FROM filtered_workouts
                ),
                0
            ) AS total_training_seconds,

            (
                SELECT COUNT(*)
                FROM period_sets
            ) AS total_sets,

            COALESCE(
                (
                    SELECT SUM(
                        CASE
                            -- Standard weighted volume
                            WHEN exercise_type = 'weight_reps'
                                AND weight_kg IS NOT NULL THEN
                                weight_kg * reps

                            -- Short distance weight volume
                            WHEN exercise_type = 'short_distance_weight'
                                AND weight_kg IS NOT NULL
                                AND distance_km IS NOT NULL THEN
                                weight_kg * (distance_km * 1000)

                            -- Bodyweight reps volume
                            WHEN exercise_type = 'bodyweight_reps'
                                AND reps IS NOT NULL THEN
                                MAX(
                                    CASE
                                        WHEN hundred_percent_bodyweight_exercise = 1 THEN
                                            COALESCE(
                                                (
                                                    SELECT bm.weight_kg
                                                    FROM body_measurements bm
                                                    WHERE bm.weight_kg IS NOT NULL
                                                    AND bm.date <= period_sets.start_time
                                                    ORDER BY bm.date DESC
                                                    LIMIT 1
                                                ),
                                                0
                                            ) + COALESCE(weight_kg, 0)
                                        ELSE
                                            COALESCE(weight_kg, 0)
                                    END,
                                    0
                                ) * reps

                            -- Reps only volume
                            WHEN exercise_type = 'reps_only'
                                AND hundred_percent_bodyweight_exercise = 1
                                AND reps IS NOT NULL THEN
                                COALESCE(
                                    (
                                        SELECT bm.weight_kg
                                        FROM body_measurements bm
                                        WHERE bm.weight_kg IS NOT NULL
                                        AND bm.date <= period_sets.start_time
                                        ORDER BY bm.date DESC
                                        LIMIT 1
                                    ),
                                    0
                                ) * reps

                            -- Assisted-bodyweight volume
                            WHEN exercise_type = 'bodyweight_assisted_reps'
                                AND reps IS NOT NULL THEN
                                MAX(
                                    COALESCE(
                                        (
                                            SELECT bm.weight_kg
                                            FROM body_measurements bm
                                            WHERE bm.weight_kg IS NOT NULL
                                            AND bm.date <= period_sets.start_time
                                            ORDER BY bm.date DESC
                                            LIMIT 1
                                        ),
                                        0
                                    ) - COALESCE(weight_kg, 0),
                                    0
                                ) * reps

                            ELSE
                                0
                        END
                    )
                    FROM period_sets
                ),
                0
            ) AS total_volume_load,

            (
                SELECT AVG(rpe)
                FROM period_sets
                WHERE rpe IS NOT NULL
            ) AS average_rpe,

            (
                SELECT COUNT(*)
                FROM period_exercises
            ) AS total_exercises,

            COALESCE(
                (
                    SELECT
                        CAST(COUNT(*) AS REAL)
                        /
                        NULLIF(
                            COUNT(DISTINCT workout_exercise_id),
                            0
                        )
                    FROM period_sets
                ),
                0
            ) AS average_sets_per_exercise;
    `;

    try {
        const res: {
            total_training_seconds: number, total_sets: number, total_volume_load: number, average_rpe: number, total_exercises: number, average_sets_per_exercise: number
        }[] = await db.select(query, [start_date, end_date]);
        return res[0];
    } catch (error) {
        throw new Error('Error in genericDataForPeriod function' + error);
    }
} // CHECK OUTPUT CORRECTNESS.

/**
 * Retrieves the distinct dates an exercise was performed within a specified time period.
 * 
 * Can be optionally filtered by routine_title to only include dates where
 * the exercise was performed as part of a specific routine.
 * 
 * @param exerciseId - The ID of the exercise.
 * @param startDate - Inclusive start date in YYYY-MM-DD HH:mm:ss format.
 * @param routineTitle - Optional routine title to filter by.
 * @returns Array of dates in YYYY-MM-DD format.
 */
export async function getExerciseWorkoutDates(exerciseId: number, startDate: string, routineTitle?: string) {
    const db = await getDb();

    const query = `
        SELECT DISTINCT substr(w.start_time, 1, 10) as workout_date
        FROM workouts w
        JOIN workout_exercises we ON we.workout_id = w.id
        WHERE we.exercise_id = $1
          AND w.start_time >= $2
          AND ($3 IS NULL OR w.title = $3)
        ORDER BY workout_date ASC;
    `;

    try {
        const res: { workout_date: string }[] = await db.select(query, [exerciseId, startDate, routineTitle ?? null]);
        return res.map(r => r.workout_date);
    } catch (error) {
        throw new Error('Error in getExerciseWorkoutDates: ' + error);
    }
}
