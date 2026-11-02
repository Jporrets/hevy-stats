// This repository is responsible for estimated 1-rep max analysis, more generally strength progression specific analysis on specific exercises or muscles.
import getDb from '../database/db'
import { SetType } from '../types/dbTypes';

// NOTES 
// Some service will eventually use these functions to run actual analysis on them. It surely will run today's data against yesterday's.
// Historical analysis surely needs every function to filter by date.
// Other types of analysis will need to run PR calculations per workout, or over a period.
// Therefore, these function need to be interpreted as a starting point to test the maths.

// ----------------- PR SYSTEM -----------------

/**
 * This function runs an estimation of 1-rep max strength for the given exercises.
 * The e1RM is estimated indirectly using repetition testing on submax loads. Studies demonstrate that the estimation is somewhat reasonable.
 * 
 * The estimation is based on three common transformations: Epley (epl), Brzycki (Brz), and Lombardi (lbd).
 * These transformations are amongst the most common. They begin to differ when repetitions surpass 10.
 * Formulas are:
 * - e1RMepley = w(1 + r/30)
 * - e1RMbrzycki = w*36/(37 - r)
 * - e1RMlombardi = w*(r^0.1)
 * - e1RMrpe = w * (1 + (r + RIR)/30) with RIR = 10 - RPE
 * 
 * The SQL query looks for sets filtering by the given exercises and, if provided, by the specific date. Moreover:
 * - `weight_reps` exercise type with weight > 0
 * - reps between 1 and 9 (inclusive)
 * - only "normal" and "failure" set_types are considered
 * - if specificDate is provided, only sets from that day are considered
 * - in the case of a tie: 1/ weight wins 2/ if weight is the same latest wins 3/ highest id wins.
 * 
 * @param exerciseIds IDs of the exercises to estimate e1RM for.
 * @param specificDate Optional date to filter sets by. If null, sets from all dates are considered.
 * @returns Object containing best estimates for every transformation, defaulting to 0 if no sets are found.
 */
export async function e1rm(exerciseIds: number[], specificDate?: string) {
    if (exerciseIds.length === 0) {
        return [];
    }

    const db = await getDb();

    const exerciseIdPlaceholders = exerciseIds
        .map((_, index) => `$${index + 1}`)
        .join(", ");
    const specificDatePlaceholder = `$${exerciseIds.length + 1}`;
    const nextDatePlaceholder = `$${exerciseIds.length + 2}`;

    const nextDate = specificDate
        ? new Date(new Date(specificDate).getTime() + 24 * 60 * 60 * 1000)
            .toISOString()
            .split("T")[0]
        : null;

    const e1RMquery = `
        WITH ranked_sets AS (
            SELECT
                we.exercise_id,
                s.id AS set_id,
                s.weight_kg,
                s.reps,
                s.rpe,
                s.set_type,
                w.start_time,

                ROW_NUMBER() OVER (
                    PARTITION BY we.exercise_id, s.reps
                    ORDER BY
                        s.weight_kg DESC,
                        w.start_time DESC,
                        s.id DESC
                ) AS performance_rank

            FROM sets AS s

            JOIN workout_exercises AS we
                ON we.id = s.workout_exercise_id

            JOIN workouts AS w
                ON w.id = we.workout_id

            JOIN exercises AS e
                ON e.id = we.exercise_id

            WHERE
                we.exercise_id IN (${exerciseIdPlaceholders})
                AND (
                    ${specificDatePlaceholder} IS NULL
                    OR (
                        w.start_time >= ${specificDatePlaceholder}
                        AND w.start_time < ${nextDatePlaceholder}
                    )
                )
                AND e.exercise_type = 'weight_reps'
                AND s.weight_kg IS NOT NULL
                AND s.weight_kg > 0
                AND s.reps BETWEEN 1 AND 9
                AND s.set_type IN ('normal', 'failure')
        )

        SELECT
            exercise_id,
            set_id,
            reps,
            weight_kg,
            rpe,
            set_type,
            start_time

        FROM ranked_sets

        WHERE performance_rank = 1

        ORDER BY exercise_id, reps;
    `;

    try {
        const res: {
            exercise_id: number,
            set_id: number,
            reps: number,
            weight_kg: number,
            rpe: number,
            set_type: SetType,
            start_time: string
        }[] = await db.select(e1RMquery, [...exerciseIds, specificDate, nextDate]);

        const results = new Map<number, {
            exercise_id: number,
            e1RMepley: number,
            e1RMbrzycki: number,
            e1RMlombardi: number,
            e1RMrpe: number
        }>();

        for (const exerciseId of exerciseIds) {
            results.set(exerciseId, {
                exercise_id: exerciseId,
                e1RMepley: 0,
                e1RMbrzycki: 0,
                e1RMlombardi: 0,
                e1RMrpe: 0
            });
        }

        for (const set of res) {
            const exerciseResult = results.get(set.exercise_id);

            if (!exerciseResult) {
                continue;
            }

            const tempEpley = set.weight_kg * (1 + set.reps / 30);
            const tempBrzycki = set.weight_kg * 36 / (37 - set.reps);
            const tempLombardi = set.weight_kg * Math.pow(set.reps, 0.1);
            if (set.rpe) {
                const tempRpe = set.weight_kg * (1 + (set.reps + 10 - set.rpe) / 30);
                exerciseResult.e1RMrpe = Math.max(exerciseResult.e1RMrpe, tempRpe);
            }

            exerciseResult.e1RMepley = Math.max(exerciseResult.e1RMepley, tempEpley);
            exerciseResult.e1RMbrzycki = Math.max(exerciseResult.e1RMbrzycki, tempBrzycki);
            exerciseResult.e1RMlombardi = Math.max(exerciseResult.e1RMlombardi, tempLombardi);
        }

        return exerciseIds.map(exerciseId => results.get(exerciseId)!);

    } catch (error) {
        throw new Error('Error while estimating e1RM' + error)
    }

} // Should this fail if not enough data is found?

/**
 * Returns the heaviest recorded set for each repetition count of the requested exercises.
 * If multiple sets have the same weight for a given rep count, the most recent
 * one (by workout start time) is returned.
 *
 * @param exerciseIds The IDs of the exercises.
 * Only `weight_reps` exercises are eligible.
 *
 * @returns A list containing one personal-record set for each repetition count,
 * sorted by ascending repetition count.
 */
export async function bestSetForReps(exerciseIds: number[], lowerBoundDate: string | null = null, upperBoundDate: string | null = null) {
    // Validation: check that if you either don't have dates or have them both
    if ((lowerBoundDate === null) !== (upperBoundDate === null)) {
        throw new Error("Both lowerBoundDate and upperBoundDate must be provided together.");
    }

    if (exerciseIds.length === 0) {
        return [];
    }

    const db = await getDb();

    const exerciseIdPlaceholders = exerciseIds
        .map((_, index) => `$${index + 1}`)
        .join(", ");
    const lowerBoundDatePlaceholder = `$${exerciseIds.length + 1}`;
    const upperBoundDatePlaceholder = `$${exerciseIds.length + 2}`;

    const query = `
        SELECT
            ranked.exercise_id,
            ranked.reps,
            ranked.weight_kg,
            ranked.rpe,
            ranked.set_type,
            ranked.workout_title,
            ranked.start_time
        FROM (
            SELECT
                we.exercise_id,
                s.reps,
                s.weight_kg,
                s.rpe,
                s.set_type,
                w.id AS workout_id,
                w.title AS workout_title,
                w.start_time,
                ROW_NUMBER() OVER (
                    PARTITION BY we.exercise_id, s.reps
                    ORDER BY
                        s.weight_kg DESC,
                        w.start_time DESC
                ) AS rn
            FROM sets s
            JOIN workout_exercises we
                ON we.id = s.workout_exercise_id
            JOIN workouts w
                ON w.id = we.workout_id
            JOIN exercises e
                ON e.id = we.exercise_id
            WHERE
                we.exercise_id IN (${exerciseIdPlaceholders})
                AND (${lowerBoundDatePlaceholder} IS NULL OR w.start_time > ${lowerBoundDatePlaceholder})
                AND (${upperBoundDatePlaceholder} IS NULL OR w.start_time < ${upperBoundDatePlaceholder})
                AND s.reps IS NOT NULL
                AND s.weight_kg IS NOT NULL
                AND e.exercise_type = 'weight_reps'
        ) ranked
        WHERE ranked.rn = 1
        ORDER BY ranked.exercise_id, ranked.reps;
    `;

    try {
        const res: {
            exercise_id: number,
            reps: number,
            weight_kg: number,
            rpe: number,
            set_type: SetType,
            workout_title: string,
            start_time: string
        }[] = await db.select(query, [...exerciseIds, lowerBoundDate, upperBoundDate]);
        return res;
    } catch (error) {
        throw new Error('Error in bestSetForReps' + error);
    }
}

/**
 * Returns the personal records (PRs) achieved before an optional cutoff date.
 *
 * Depending on the exercise, different PR types are computed (refer to pr-rules
 * for further clarifications):
 *
 * - **`weight_reps` exercises**:
 *   - `weight`: maximum weight lifted in a single set.
 *   - `volume`: maximum single-set volume (`weight × reps`).
 *
 * - **`bodyweight_reps` and `reps_only` exercises**:
 *   - `reps`: maximum repetitions completed in a single set.
 * 
 * This means that bodyweight exercises whose volume normally counts towards volume-load calculations, do not have a volume pr.
 *
 * Exercise classification is based on the catalogue's `exercise_type`, rather
 * than on the presence of historical weights. This prevents incomplete logs
 * from changing the metric assigned to an exercise.
 *
 * Results are ordered chronologically by when each PR was first achieved.
 *
 * @param upperBoundDate Optional exclusive upper bound (`workout.start_time < upperBoundDate`).
 * Pass `null` to consider all workouts.
 * @param exerciseIds Exercise ids to include.
 *
 * @returns An array of PRs, where each entry contains:
 * - `exercise_id`: Exercise identifier.
 * - `pr_type`: `"weight"`, `"volume"`, or `"reps"`.
 * - `pr_value`: Numeric value of the PR.
 * - `achieved_at`: Timestamp of the workout in which the PR was first achieved.
 */
export async function prsUntil(exerciseIds: number[], upperBoundDate: string | null = null,) {
    if (exerciseIds.length === 0) {
        return [];
    }

    const db = await getDb();

    const exerciseIdPlaceholders = exerciseIds
        .map((_, index) => `$${index + 2}`)
        .join(", ");

    const query = `
        WITH eligible_sets AS (
            SELECT
                s.id AS internal_set_id,

                s.weight_kg,
                s.reps,
                s.weight_kg * s.reps AS volume,

                we.exercise_id,
                we.workout_id,
                we.position_within_workout,
                e.exercise_type,

                w.start_time AS achieved_at

            FROM sets AS s

            JOIN workout_exercises AS we
                ON we.id = s.workout_exercise_id

            JOIN workouts AS w
                ON w.id = we.workout_id

            JOIN exercises AS e
                ON e.id = we.exercise_id

            WHERE
                ($1 IS NULL OR w.start_time < $1)
                AND we.exercise_id IN (${exerciseIdPlaceholders})
                AND s.reps IS NOT NULL
                AND s.reps > 0
        ),

        pr_candidates AS (

            -- Weight PRs
            SELECT
                exercise_id,
                'weight' AS pr_type,
                weight_kg AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Volume PRs
            SELECT
                exercise_id,
                'volume' AS pr_type,
                volume AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Repetition PRs for the supported repetitions-only exercise types.
            SELECT
                exercise_id,
                'reps' AS pr_type,
                reps AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type IN ('bodyweight_reps', 'reps_only')
        ),

        ranked_prs AS (
            SELECT
                *,
                ROW_NUMBER() OVER (
                    PARTITION BY exercise_id, pr_type
                    ORDER BY
                        pr_value DESC,
                        achieved_at ASC,
                        workout_id ASC,
                        position_within_workout ASC,
                        internal_set_id ASC
                ) AS pr_rank
            FROM pr_candidates
        )

        SELECT
            exercise_id,
            pr_type,
            pr_value,
            achieved_at
        FROM ranked_prs
        WHERE pr_rank = 1
        ORDER BY
            achieved_at ASC,
            exercise_id ASC,
            CASE pr_type
                WHEN 'weight' THEN 1
                WHEN 'volume' THEN 2
                WHEN 'reps' THEN 3
            END;
    `;

    try {
        const res: {
            exercise_id: number,
            pr_type: "weight" | "volume" | "reps",
            pr_value: number,
            achieved_at: string
        }[] = await db.select(query, [upperBoundDate, ...exerciseIds]);
        return res;
    } catch (error) {
        throw new Error('Error in prsUntil function' + error);
    }
} // ADD duration handler (not weight case)

/**
 * Identifies which sets within a single workout are personal records (PRs).
 *
 * Implements the PR rules specified in `src/repositories/pr-rules.md`:
 *
 * 1. PR Eligibility by Exercise Catalogue:
 *    - `weight_reps`: `weight` PR (highest weight_kg) and `volume` PR (weight_kg × reps).
 *      Only sets with weight_kg > 0 and reps > 0 are considered.
 *    - `bodyweight_reps` & `reps_only`: `reps` PR (highest reps).
 *      Only sets with reps > 0 are considered.
 *    - Other exercise types: no PRs currently.
 *
 * 2. Strict Improvement:
 *    A set achieves a PR if its value strictly exceeds all values recorded
 *    for that exercise and PR type across all prior workouts.
 *    If no prior records exist for the exercise, the best qualifying set in the
 *    workout achieves the initial PR.
 *
 * 3. Tie-breaking Order (earliest achievement wins):
 *    1. highest PR value
 *    2. earliest workout start time
 *    3. lowest workout id
 *    4. lowest exercise position within workout
 *    5. lowest set id
 *
 *    Within the workout, if multiple sets tie for the best value, only the
 *    earliest set (lowest position_within_workout, then lowest set id) is
 *    awarded the PR.
 *
 * @param workoutId The ID of the workout to inspect.
 * @returns An array of PR entries: `{ set_id: number, pr_type: "weight" | "volume" | "reps" }`.
 */
export async function prsForWorkout(workoutId: number) {
    const db = await getDb();

    const query = `
        WITH

        /* ── 1. Target workout metadata ────────────────────────────── */
        target_workout AS (
            SELECT id, start_time
            FROM workouts
            WHERE id = $1
        ),

        /* ── 2. All eligible sets in history up to target workout ──── */
        eligible_sets AS (
            SELECT
                s.id AS internal_set_id,
                s.weight_kg,
                s.reps,
                s.weight_kg * s.reps AS volume,
                we.exercise_id,
                we.workout_id,
                we.position_within_workout,
                e.exercise_type,
                w.start_time AS achieved_at
            FROM sets AS s
            JOIN workout_exercises AS we
                ON we.id = s.workout_exercise_id
            JOIN workouts AS w
                ON w.id = we.workout_id
            JOIN exercises AS e
                ON e.id = we.exercise_id
            CROSS JOIN target_workout AS tw
            WHERE
                -- Only examine exercises that appear in the target workout
                we.exercise_id IN (
                    SELECT DISTINCT we_inner.exercise_id
                    FROM workout_exercises AS we_inner
                    WHERE we_inner.workout_id = tw.id
                )
                -- Only consider history up to and including the target workout
                AND (
                    w.start_time < tw.start_time
                    OR (w.start_time = tw.start_time AND w.id <= tw.id)
                )
                AND s.reps IS NOT NULL
                AND s.reps > 0
        ),

        /* ── 3. Categorized PR candidates matching pr-rules.md ─────── */
        pr_candidates AS (
            -- Weight PRs: weight_reps only, weight_kg > 0 and reps > 0
            SELECT
                exercise_id,
                'weight' AS pr_type,
                weight_kg AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Volume PRs: weight_reps only, weight_kg > 0 and reps > 0
            SELECT
                exercise_id,
                'volume' AS pr_type,
                volume AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Repetition PRs: bodyweight_reps and reps_only, reps > 0
            SELECT
                exercise_id,
                'reps' AS pr_type,
                reps AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type IN ('bodyweight_reps', 'reps_only')
        ),

        /* ── 4. Best PR value achieved strictly before target workout ─ */
        previous_prs AS (
            SELECT
                c.exercise_id,
                c.pr_type,
                MAX(c.pr_value) AS best_prev_value
            FROM pr_candidates AS c
            CROSS JOIN target_workout AS tw
            WHERE
                c.achieved_at < tw.start_time
                OR (c.achieved_at = tw.start_time AND c.workout_id < tw.id)
            GROUP BY c.exercise_id, c.pr_type
        ),

        /* ── 5. Rank target workout sets that beat previous PRs ────── */
        workout_pr_candidates AS (
            SELECT
                c.internal_set_id AS set_id,
                c.exercise_id,
                c.pr_type,
                c.pr_value,
                ROW_NUMBER() OVER (
                    PARTITION BY c.exercise_id, c.pr_type
                    ORDER BY
                        c.pr_value DESC,
                        c.position_within_workout ASC,
                        c.internal_set_id ASC
                ) AS pr_rank
            FROM pr_candidates AS c
            CROSS JOIN target_workout AS tw
            LEFT JOIN previous_prs AS pp
                ON pp.exercise_id = c.exercise_id
               AND pp.pr_type = c.pr_type
            WHERE
                c.workout_id = tw.id
                -- Strict improvement over prior workouts (or initial PR if none exist)
                AND (pp.best_prev_value IS NULL OR c.pr_value > pp.best_prev_value)
        )

        SELECT
            set_id,
            pr_type
        FROM workout_pr_candidates
        WHERE pr_rank = 1
        ORDER BY
            set_id ASC,
            CASE pr_type
                WHEN 'weight' THEN 1
                WHEN 'volume' THEN 2
                WHEN 'reps' THEN 3
            END;
    `;

    try {
        const res: {
            set_id: number,
            pr_type: "weight" | "volume" | "reps"
        }[] = await db.select(query, [workoutId]);
        return res;
    } catch (error) {
        throw new Error('Error in prsForWorkout: ' + error);
    }
}

/**
 * Calculates the total volume load performed across all exercises within a
 * time period.
 *
 * Volume follows the shared rules.
 *
 * @param start_date Inclusive lower bound of the workout start time.
 * @param end_date Exclusive upper bound of the workout start time.
 * @param countWarmups Whether warm-up sets should be included. Defaults to `true`.
 * @returns The total volume load for the specified period. Returns `0` if no
 * qualifying sets exist.
 */
export async function volumeLoadTimePeriod(start_date: string, end_date: string, countWarmups: boolean = true) {
    const db = await getDb();

    const warmupFilter = countWarmups ? "" : "AND s.set_type != 'warmup'";

    const query = `
        SELECT COALESCE(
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
        ) AS total_volume_load
        FROM sets s
        JOIN workout_exercises we
            ON s.workout_exercise_id = we.id
        JOIN workouts w
            ON we.workout_id = w.id
        JOIN exercises e
            ON we.exercise_id = e.id
        WHERE w.start_time >= $1
        AND w.start_time < $2
        ${warmupFilter};
    `;

    try {
        const res: { total_volume_load: number }[] = await db.select(query, [start_date, end_date]);
        return res[0].total_volume_load;
    } catch (error) {
        throw new Error('Error in volumeLoadTimePeriod func' + error);
    }
} // CHECK OUTPUTS

/**
 * Calculates the total volume load for the requested exercises within a time period.
 *
 * Volume follows the shared rules.
 *
 * @param exerciseIds The IDs of the exercises.
 * @param start_date Inclusive lower bound of the workout start time.
 * @param end_date Exclusive upper bound of the workout start time.
 * @param countWarmups Whether warm-up sets should be included. Defaults to `true`.
 * @returns One total per requested exercise. Exercises without qualifying sets return `0`.
 */
export async function volumeLoadExercise(exerciseIds: number[], start_date: string, end_date: string, countWarmups: boolean = true) {
    if (exerciseIds.length === 0) {
        return [];
    }

    const db = await getDb();

    const warmupFilter = countWarmups ? "" : "AND s.set_type != 'warmup'";
    const exerciseIdPlaceholders = exerciseIds
        .map((_, index) => `$${index + 3}`)
        .join(", ");

    const query = `
        SELECT
            we.exercise_id,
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
            ) AS total_volume_load
        FROM sets s
        JOIN workout_exercises we ON s.workout_exercise_id = we.id
        JOIN workouts w ON we.workout_id = w.id
        JOIN exercises e ON e.id = we.exercise_id
        WHERE w.start_time >= $1
        AND w.start_time < $2
        AND we.exercise_id IN (${exerciseIdPlaceholders})
        ${warmupFilter}
        GROUP BY we.exercise_id
        ORDER BY we.exercise_id;
    `;

    try {
        const res: {
            exercise_id: number,
            total_volume_load: number
        }[] = await db.select(query, [start_date, end_date, ...exerciseIds]);

        const volumeByExercise = new Map(
            res.map(result => [result.exercise_id, result.total_volume_load])
        );

        return exerciseIds.map(exerciseId => ({
            exercise_id: exerciseId,
            total_volume_load: volumeByExercise.get(exerciseId) ?? 0
        }));
    } catch (error) {
        throw new Error('Error in volumeLoadTimePeriod func' + error);
    }
} // CHECK OUTPUTS

/**
 * Calculates the maximum weight lifted for each of the specified exercises.
 * 
 * If a date range is specified, only workouts within that period are considered
 * (start_date is inclusive, end_date is exclusive). If no dates are specified,
 * the maximum weight is evaluated across the entire history.
 * 
 * Exercises without any recorded sets with weight (where weight is null) 
 * in the specified period are excluded from the returned results.
 * 
 * @param exerciseIds - The IDs of the exercises to query.
 * @param start_date - Optional inclusive start date/time (format: YYYY-MM-DD HH:mm:ss).
 * @param end_date - Optional exclusive end date/time (format: YYYY-MM-DD HH:mm:ss).
 * @returns A list of exercises with their corresponding maximum weight.
 */
export async function maxWeightExercise(exerciseIds: number[], start_date?: string, end_date?: string) {
    if (exerciseIds.length === 0) {
        return [];
    }

    const db = await getDb();

    const exerciseIdPlaceholders = exerciseIds
        .map((_, index) => `$${index + 3}`)
        .join(", ");

    const query = `
        SELECT
            we.exercise_id,
            MAX(s.weight_kg) AS max_weight
        FROM sets s
        JOIN workout_exercises we ON s.workout_exercise_id = we.id
        JOIN workouts w ON we.workout_id = w.id
        JOIN exercises e ON e.id = we.exercise_id
        WHERE we.exercise_id IN (${exerciseIdPlaceholders})
          AND ($1 IS NULL OR w.start_time >= $1)
          AND ($2 IS NULL OR w.start_time < $2)
          AND s.weight_kg IS NOT NULL
          AND e.exercise_type = 'weight_reps'
        GROUP BY we.exercise_id
        ORDER BY we.exercise_id;
    `;

    try {
        const res: {
            exercise_id: number,
            max_weight: number
        }[] = await db.select(query, [start_date ?? null, end_date ?? null, ...exerciseIds]);
        return res;
    } catch (error) {
        throw new Error('Error in maxWeightExercise: ' + error);
    }
}

// ----------------- ********* ------------------

// ----------------- DENSITY ------------------ Don't like motivations as to why it's currently needed
// export async function weeklyMuscleDensity(muscleId: number) {
//     const db = await getDb();

//     const query = ``;
// }

// ----------------- ******* ------------------

// ----------------- MUSCLE-SPECIFIC ANALYSIS ------------------

/**
 * Computes the total weighted training volume attributed to a muscle over a
 * specified date range.
 *
 * Each set's shared volume contribution is attributed to the specified muscle
 * using the following multipliers:
 * - Primary muscle: 1.0×
 * - Secondary muscle: 0.5×
 *
 * Only workouts whose `start_time` falls within the given date range are
 * included.
 *
 * @param muscleId - The ID of the muscle to compute exposure for.
 * @param start_date - Inclusive lower bound for workout start time (ISO-8601 string).
 * @param end_date - Exclusive upper bound for workout start time (ISO-8601 string).
 * @returns An object containing the muscle ID, name, and total weighted volume,
 * or `undefined` if no matching records are found.
 * @throws {Error} If the database query fails.
 */
export async function muscleVolumeExposure(muscleId: number, start_date: string, end_date: string) {
    const db = await getDb();

    const query = `
        SELECT
            m.id,
            m.name,
            COALESCE(
                SUM(
                    (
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
                    ) *
                    CASE em.role
                        WHEN 'primary' THEN 1.0
                        WHEN 'secondary' THEN 0.5
                    END
                ),
                0
            ) AS muscle_volume
        FROM workouts w
        JOIN workout_exercises we
            ON we.workout_id = w.id
        JOIN exercises e
            ON e.id = we.exercise_id
        JOIN sets s
            ON s.workout_exercise_id = we.id
        JOIN exercise_muscles em
            ON em.exercise_id = we.exercise_id
        JOIN muscles m
            ON m.id = em.muscle_id
        WHERE em.muscle_id = $1
        AND w.start_time >= $2
        AND w.start_time < $3
        GROUP BY m.id, m.name;
    `;

    try {
        const res: { id: number, name: string, muscle_volume: number }[] = await db.select(query, [muscleId, start_date, end_date]);
        return res[0];
    } catch (error) {
        throw new Error('Error in muscleVolumeExposure' + error);
    }
} // CHECK OUTPUTS

/**
 * Calculates the weighted set exposure for a muscle within a given time period.
 *
 * Each set contributes to the total exposure according to the muscle's role
 * in the associated exercise:
 * - Primary muscle: 1.0 set
 * - Secondary muscle: 0.5 sets
 *
 * The time interval is start-inclusive and end-exclusive:
 * `startDate <= workout.start_time < endDate`.
 *
 * @param muscleId - ID of the muscle whose set exposure should be calculated.
 * @param startDate - Inclusive period start timestamp in `YYYY-MM-DD HH:mm:ss` format.
 * @param endDate - Exclusive period end timestamp in `YYYY-MM-DD HH:mm:ss` format.
 * @returns The muscle ID, raw number of matching sets, and weighted set exposure.
 * Returns `undefined` when no matching sets are found.
 * @throws {Error} If the database query fails.
 */
export async function muscleSetExposure(muscleId: number, start_date: string, end_date: string) {
    const db = await getDb();

    const query = `
        SELECT
            em.muscle_id,
            COUNT(s.id) AS raw_set_count,
            SUM(
                CASE em.role
                    WHEN 'primary' THEN 1.0
                    WHEN 'secondary' THEN 0.5
                END
            ) AS total_set_exposure
        FROM sets AS s
        JOIN workout_exercises AS we
            ON we.id = s.workout_exercise_id
        JOIN workouts AS w
            ON w.id = we.workout_id
        JOIN exercise_muscles AS em
            ON em.exercise_id = we.exercise_id
        WHERE em.muscle_id = $1
        AND w.start_time >= $2
        AND w.start_time <  $3
        GROUP BY em.muscle_id;
    `;

    try {
        const res: { muscle_id: number, raw_set_count: number, total_set_exposure: number }[] = await db.select(query, [muscleId, start_date, end_date]);
        return res[0];
    } catch (error) {
        throw new Error('Error muscleTotalSets function' + error);
    }
}

/**
 * Returns the number of workouts in which a muscle was directly trained
 * within the specified date range.
 *
 * A workout contributes to the count if:
 * - It falls within the `[start_date, end_date)` interval.
 * - It contains at least one exercise where the specified muscle is a
 *   **primary** target.
 * - That exercise has at least one recorded set.
 *
 * Multiple qualifying exercises within the same workout are counted only once.
 *
 * @param muscleId - The ID of the muscle to evaluate.
 * @param start_date - Inclusive start of the date range (ISO 8601 string).
 * @param end_date - Exclusive end of the date range (ISO 8601 string).
 * @returns An object containing the number of qualifying workouts:
 * `{ times_worked: number }`.
 * @throws {Error} If the database query fails.
 */
export async function muscleFrequencyExposure(muscleId: number, start_date: string, end_date: string) {
    const db = await getDb();

    const query = `
        SELECT COUNT(DISTINCT w.id) AS times_worked
        FROM workouts w
        JOIN workout_exercises we
            ON we.workout_id = w.id
        JOIN exercise_muscles em
            ON em.exercise_id = we.exercise_id
        WHERE em.muscle_id = $1
        AND em.role = 'primary'
        AND w.start_time >= $2
        AND w.start_time < $3
        AND EXISTS (
            SELECT 1
            FROM sets s
            WHERE s.workout_exercise_id = we.id
        );
    `;

    try {
        const res: { times_worked: number }[] = await db.select(query, [muscleId, start_date, end_date]);
        return res[0];
    } catch (error) {
        throw new Error('Error in muscleFrequencyExposure function' + error);
    }
} // CHECK

// // ----------------- HOW MANY TIMES HAVE I WORKED MUSCLE TIMEPERIOD ------------------
// ?? is a have / have not worked out or HOW MUCH have i worked it out? ->>>>>>>>>>>>>>> overlaps with workoutanalysisrepository
