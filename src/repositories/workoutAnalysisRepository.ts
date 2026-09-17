// This repository is responsible for statistics concerning workout / routine specific analysis.
import getDb from '../database/db'

// ----------------- WORKOUT ANALYSIS ------------------

/**
 * Computes aggregate statistics for a single workout.
 *
 * The returned metrics include:
 * - Total training volume using the shared weighted and full-bodyweight rules.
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
 * - `totalVolume`: Total volume load under the shared volume rules.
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

                ROUND(
                    SUM(
                        CASE
                            -- Standard weighted volume
                            WHEN e.exercise_type = 'weight_reps'
                                AND s.weight_kg IS NOT NULL THEN
                                s.weight_kg * s.reps

                            -- Short distance weight volume
                            WHEN e.exercise_type = 'short_distance_weight'
                                AND s.weight_kg IS NOT NULL
                                AND s.distance_km IS NOT NULL THEN
                                s.weight_kg * (s.distance_km * 1000)

                            -- Bodyweight reps volume
                            WHEN e.exercise_type = 'bodyweight_reps'
                                AND s.reps IS NOT NULL THEN
                                MAX(
                                    CASE
                                        WHEN e.hundred_percent_bodyweight_exercise = 1 THEN
                                            COALESCE(
                                                (
                                                    SELECT bm.weight_kg
                                                    FROM body_measurements bm
                                                    WHERE bm.weight_kg IS NOT NULL
                                                    AND bm.date <= w.start_time
                                                    ORDER BY bm.date DESC
                                                    LIMIT 1
                                                ),
                                                0
                                            ) + COALESCE(s.weight_kg, 0)
                                        ELSE
                                            COALESCE(s.weight_kg, 0)
                                    END,
                                    0
                                ) * s.reps

                            -- Reps only volume
                            WHEN e.exercise_type = 'reps_only'
                                AND e.hundred_percent_bodyweight_exercise = 1
                                AND s.reps IS NOT NULL THEN
                                COALESCE(
                                    (
                                        SELECT bm.weight_kg
                                        FROM body_measurements bm
                                        WHERE bm.weight_kg IS NOT NULL
                                        AND bm.date <= w.start_time
                                        ORDER BY bm.date DESC
                                        LIMIT 1
                                    ),
                                    0
                                ) * s.reps

                            -- Assisted-bodyweight volume
                            WHEN e.exercise_type = 'bodyweight_assisted_reps'
                                AND s.reps IS NOT NULL THEN
                                MAX(
                                    COALESCE(
                                        (
                                            SELECT bm.weight_kg
                                            FROM body_measurements bm
                                            WHERE bm.weight_kg IS NOT NULL
                                            AND bm.date <= w.start_time
                                            ORDER BY bm.date DESC
                                            LIMIT 1
                                        ),
                                        0
                                    ) - COALESCE(s.weight_kg, 0),
                                    0
                                ) * s.reps

                            ELSE
                                0
                        END
                    ),
                    2
                ) AS total_volume,

                COUNT(s.id) AS total_sets,

                CAST(strftime('%s', w.end_time) AS INTEGER) -
                CAST(strftime('%s', w.start_time) AS INTEGER) AS training_time_seconds

            FROM workouts w

            LEFT JOIN workout_exercises we
                ON we.workout_id = w.id

            LEFT JOIN exercises e
                ON e.id = we.exercise_id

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
        const res: { id: number, title: string, total_volume: number, training_time_seconds: number, total_sets: number, muscle_distribution: string }[] = await db.select(query, [workoutId, workoutId]);
        const stats = {
            workoutId: res[0].id,
            workoutTitle: res[0].title,
            totalVolume: res[0].total_volume,
            trainingTimeSeconds: res[0].training_time_seconds,
            totalSets: res[0].total_sets,
            muscleDistribution: JSON.parse(res[0].muscle_distribution) as Record<string, number>,
        };

        return stats;
    } catch (error) {
        throw new Error('Error in workoutGenericData' + error)
    }
} // If query ever changes, update the retrieveEnrichedWorkouts function accordingly

/**
 * Calculates the average and median number of days between consecutive workouts
 * whose `start_time` falls within the given date range.
 *
 * The interval is computed between adjacent workouts after filtering by the
 * provided period. If fewer than two workouts exist in the range, both values
 * will be `null`.
 *
 * @param start_date - Inclusive lower bound for `start_time` (e.g. `"2025-01-01 00:00:00"`).
 * @param end_date - Exclusive upper bound for `start_time` (e.g. `"2026-01-01 00:00:00"`).
 * @returns An object containing the average and median number of days between
 * consecutive workouts.
 * @throws {Error} If the database query fails.
 */
export async function workoutIntervalStats(start_date: string, end_date: string) {
    const db = await getDb();

    const query = `
        WITH filtered_workouts AS (
            SELECT start_time
            FROM workouts
            WHERE start_time >= $1
            AND start_time < $2
        ),
        gaps AS (
            SELECT
                (
                    CAST(strftime('%s', start_time) AS INTEGER) -
                    CAST(strftime('%s', LAG(start_time) OVER (ORDER BY start_time)) AS INTEGER)
                ) / 86400.0 AS days_between
            FROM filtered_workouts
        ),
        ordered AS (
            SELECT
                days_between,
                ROW_NUMBER() OVER (ORDER BY days_between) AS rn,
                COUNT(*) OVER () AS cnt
            FROM gaps
            WHERE days_between IS NOT NULL
        )
        SELECT
            (SELECT AVG(days_between) FROM ordered) AS average_days_between_workouts,
            (
                SELECT AVG(days_between)
                FROM ordered
                WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2)
            ) AS median_days_between_workouts;
    `;

    try {
        const res: { average_days_between_workouts: number | null, median_days_between_workouts: number | null }[] = await db.select(query, [start_date, end_date]);
        return res[0];
    } catch (error) {
        throw new Error('Error in workoutIntervalStats function' + error);
    }
} // CHECK OUTPUT CORRECTNESS

// ----------------- **************** ------------------

// ----------------- ROUTINE ANALYSIS ------------------
// We identify routines by workout titles only.

/**
 * Retrieves summary information for a workout routine identified by its title.
 *
 * The returned overview includes:
 * - The total number of times the routine has been performed.
 * - The date/time of the most recent performance.
 * - A comma-separated string of "main" exercises, defined as exercises that
 *   appear in at least 80% of all performances of the routine. The exercises
 *   are ordered by their typical position within the workout.
 *
 * @param routine_title - The title of the workout routine.
 * @returns A promise resolving to the routine overview, or `undefined` if no
 * routine with the given title exists.
 *
 * @throws {Error} If the database query fails.
 */
export async function routineOverview(routine_title: string) {
    const db = await getDb();

    const query = `
        SELECT
            COUNT(*) AS times_performed,
            MAX(start_time) AS last_performed,
            (
                WITH routine_stats AS (
                    SELECT COUNT(*) AS total_workouts
                    FROM workouts
                    WHERE title = w.title
                )
                SELECT GROUP_CONCAT(name, ', ')
                FROM (
                    SELECT
                        e.name,
                        MIN(we.position_within_workout) AS pos
                    FROM workouts w2
                    JOIN workout_exercises we
                        ON we.workout_id = w2.id
                    JOIN exercises e
                        ON e.id = we.exercise_id
                    WHERE w2.title = w.title
                    GROUP BY e.id
                    HAVING COUNT(DISTINCT w2.id) >= (
                        SELECT total_workouts * 0.8
                        FROM routine_stats
                    )
                    ORDER BY pos
                )
            ) AS main_exercises
        FROM workouts w
        WHERE w.title = $1
        GROUP BY w.title;
    `;

    try {
        const res: { times_performed: number, last_performed: string, main_exercises: string }[] = await db.select(query, [routine_title]);
        if (res.length > 0) {
            return res[0];
        } else {
            return undefined
        }
    } catch (error) {
        throw new Error('Error in routineOverview function' + error);
    }
} // CHECK

/**
 * Returns the end time of the most recent workout performed for a routine.
 *
 * @param routine_title - The title of the routine to search for.
 * @returns The `end_time` of the latest matching workout.
 * @throws {Error} If the database query fails.
 */
export async function routineLastTrained(routine_title: string) {
    const db = await getDb();

    const query = `
        SELECT end_time
        FROM workouts
        WHERE title = $1
        ORDER BY end_time DESC
        LIMIT 1;
    `;

    try {
        const res: { end_time: string }[] = await db.select(query, [routine_title]);
        return res[0].end_time;
    } catch (error) {
        throw new Error('Error in lastTrained' + error);
    }
}

/**
 * Retrieves historical workout statistics for all sessions of a given routine.
 *
 * Each returned record includes:
 * - Workout start and end times
 * - Workout duration (seconds)
 * - Total volume load under the shared volume rules
 * - Total number of sets
 * - Average RPE
 * - Number of exercises performed
 * - Average sets per exercise
 *
 * Results are ordered chronologically by workout start time.
 *
 * @param routine_title - The title of the routine whose history should be retrieved.
 * @returns An array of workout history records with aggregated statistics.
 * @throws {Error} If the database query fails.
 */
export async function routineGenericHistory(routine_title: string) {
    const db = await getDb();

    const query = `
        SELECT
            w.id,
            w.title,
            w.start_time,
            w.end_time,

            -- Duration in seconds
            CAST(strftime('%s', w.end_time) AS INTEGER) -
            CAST(strftime('%s', w.start_time) AS INTEGER) AS duration_seconds,

            -- Total volume load
            COALESCE(
                SUM(
                    CASE
                        -- Standard weighted volume
                        WHEN e.exercise_type = 'weight_reps'
                            AND s.weight_kg IS NOT NULL THEN
                            s.weight_kg * s.reps

                        -- Short distance weight volume
                        WHEN e.exercise_type = 'short_distance_weight'
                            AND s.weight_kg IS NOT NULL
                            AND s.distance_km IS NOT NULL THEN
                            s.weight_kg * (s.distance_km * 1000)

                        -- Bodyweight reps volume
                        WHEN e.exercise_type = 'bodyweight_reps'
                            AND s.reps IS NOT NULL THEN
                            MAX(
                                CASE
                                    WHEN e.hundred_percent_bodyweight_exercise = 1 THEN
                                        COALESCE(
                                            (
                                                SELECT bm.weight_kg
                                                FROM body_measurements bm
                                                WHERE bm.weight_kg IS NOT NULL
                                                AND bm.date <= w.start_time
                                                ORDER BY bm.date DESC
                                                LIMIT 1
                                            ),
                                            0
                                        ) + COALESCE(s.weight_kg, 0)
                                    ELSE
                                        COALESCE(s.weight_kg, 0)
                                END,
                                0
                            ) * s.reps

                        -- Reps only volume
                        WHEN e.exercise_type = 'reps_only'
                            AND e.hundred_percent_bodyweight_exercise = 1
                            AND s.reps IS NOT NULL THEN
                            COALESCE(
                                (
                                    SELECT bm.weight_kg
                                    FROM body_measurements bm
                                    WHERE bm.weight_kg IS NOT NULL
                                    AND bm.date <= w.start_time
                                    ORDER BY bm.date DESC
                                    LIMIT 1
                                ),
                                0
                            ) * s.reps

                        -- Assisted-bodyweight volume
                        WHEN e.exercise_type = 'bodyweight_assisted_reps'
                            AND s.reps IS NOT NULL THEN
                            MAX(
                                COALESCE(
                                    (
                                        SELECT bm.weight_kg
                                        FROM body_measurements bm
                                        WHERE bm.weight_kg IS NOT NULL
                                        AND bm.date <= w.start_time
                                        ORDER BY bm.date DESC
                                        LIMIT 1
                                    ),
                                    0
                                ) - COALESCE(s.weight_kg, 0),
                                0
                            ) * s.reps

                        ELSE
                            0
                    END
                ),
                0
            ) AS volume_load,

            -- Total sets
            COUNT(s.id) AS total_sets,

            -- Average RPE
            AVG(s.rpe) AS average_rpe,

            -- Number of exercises
            COUNT(DISTINCT we.id) AS total_exercises,

            -- Average sets per exercise
            CASE
                WHEN COUNT(DISTINCT we.id) = 0 THEN 0
                ELSE CAST(COUNT(s.id) AS REAL) / COUNT(DISTINCT we.id)
            END AS average_sets_per_exercise

        FROM workouts w

        LEFT JOIN workout_exercises we
            ON we.workout_id = w.id

        LEFT JOIN exercises e
            ON e.id = we.exercise_id

        LEFT JOIN sets s
            ON s.workout_exercise_id = we.id

        WHERE w.title = $1

        GROUP BY
            w.id,
            w.title,
            w.start_time,
            w.end_time

        ORDER BY w.start_time;
    `;

    try {
        const res: {
            id: number, title: string, start_time: string, end_time: string, duration_seconds: number, volume_load: number, total_sets: number, average_rpe: number, total_exercises: number, average_sets_per_exercise: number
        }[] = await db.select(query, [routine_title]);
        return res;
    } catch (error) {
        throw new Error('Error in lastTrained function' + error);
    }
}

/**
 * Calculates the training density distribution across days of the week
 * and broad time periods of the day.
 * 
 * If a `routine_title` is provided, it filters the heatmap specifically for that routine.
 * If `start_date` and `end_date` are provided, it filters the heatmap for that date range.
 * 
 * @param routine_title - (Optional) The workout title identifying the routine to analyze.
 * @param start_date - (Optional) Inclusive lower bound for `start_time`.
 * @param end_date - (Optional) Exclusive upper bound for `start_time`.
 */
export async function routineHourlyDensity(routine_title?: string, start_date?: string, end_date?: string) {
    const db = await getDb();

    let whereClauses = [];
    let params: any[] = [];
    
    if (routine_title) {
        whereClauses.push(`title = $${params.length + 1}`);
        params.push(routine_title);
    }
    if (start_date && end_date) {
        whereClauses.push(`start_time >= $${params.length + 1} AND start_time < $${params.length + 2}`);
        params.push(start_date, end_date);
    }
    
    const whereSql = whereClauses.length > 0 ? `WHERE ${whereClauses.join(' AND ')}` : '';

    const query = `
        WITH RECURSIVE
            days(day_of_week) AS (
                VALUES (0),(1),(2),(3),(4),(5),(6)
            ),
            time_periods(time_period) AS (
                VALUES (0),(1),(2),(3)
            ),
            heatmap AS (
                SELECT
                    (CAST(strftime('%w', start_time) AS INTEGER) + 6) % 7 AS day_of_week,

                    CASE
                        WHEN CAST(strftime('%H', start_time) AS INTEGER) BETWEEN 5 AND 11
                            THEN 0 -- morning
                        WHEN CAST(strftime('%H', start_time) AS INTEGER) BETWEEN 12 AND 16
                            THEN 1 -- afternoon
                        WHEN CAST(strftime('%H', start_time) AS INTEGER) BETWEEN 17 AND 20
                            THEN 2 -- evening
                        ELSE 3 -- night
                    END AS time_period,

                    COUNT(*) AS workout_count

                FROM workouts

                ${whereSql}

                GROUP BY
                    day_of_week,
                    time_period
            )

            SELECT
                d.day_of_week,
                t.time_period,
                COALESCE(h.workout_count, 0) AS workout_count

            FROM days d
            CROSS JOIN time_periods t

            LEFT JOIN heatmap h
                ON h.day_of_week = d.day_of_week
                AND h.time_period = t.time_period

            ORDER BY
                d.day_of_week,
                t.time_period;
    `;

    try {
        const res: { day_of_week: number, time_period: number, workout_count: number }[] = await db.select(query, params);
        return res
    } catch (error) {
        throw new Error('Error in routineHourlyDensity function' + error);
    }
}

/**
 * Calculates the average and median number of days between consecutive workouts
 * belonging to a specific workout routine whose `start_time` falls within the
 * given date range.
 *
 * The interval is computed between adjacent workouts with the specified `title`
 * after filtering by both the workout routine and the provided period. If fewer
 * than two matching workouts exist in the range, both values will be `null`.
 *
 * @param title - The workout routine title to filter by.
 * @param start_date - Inclusive lower bound for `start_time` (e.g. `"2025-01-01 00:00:00"`).
 * @param end_date - Exclusive upper bound for `start_time` (e.g. `"2026-01-01 00:00:00"`).
 * @returns An object containing the average and median number of days between
 * consecutive workouts for the specified routine.
 * @throws {Error} If the database query fails.
 */
export async function workoutRoutineIntervalStats(
    title: string,
    start_date: string,
    end_date: string
) {
    const db = await getDb();

    const query = `
        WITH filtered_workouts AS (
            SELECT start_time
            FROM workouts
            WHERE title = $1
              AND start_time >= $2
              AND start_time < $3
        ),
        gaps AS (
            SELECT
                (
                    CAST(strftime('%s', start_time) AS INTEGER) -
                    CAST(strftime('%s', LAG(start_time) OVER (ORDER BY start_time)) AS INTEGER)
                ) / 86400.0 AS days_between
            FROM filtered_workouts
        ),
        ordered AS (
            SELECT
                days_between,
                ROW_NUMBER() OVER (ORDER BY days_between) AS rn,
                COUNT(*) OVER () AS cnt
            FROM gaps
            WHERE days_between IS NOT NULL
        )
        SELECT
            (SELECT AVG(days_between) FROM ordered) AS average_days_between_workouts,
            (
                SELECT AVG(days_between)
                FROM ordered
                WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2)
            ) AS median_days_between_workouts;
    `;

    try {
        const res: {
            average_days_between_workouts: number | null;
            median_days_between_workouts: number | null;
        }[] = await db.select(query, [title, start_date, end_date]);

        return res[0];
    } catch (error) {
        throw new Error("Error in workoutRoutineIntervalStats function: " + error);
    }
} // CHECK OUTPUT CORRECTNESS

// ----------------- **************** ------------------
