// This repository is responsible for generic retrieves.
import getDb from "../database/db";
import { Muscle, SetType, EquipmentType, Set, ExerciseType } from "../types/dbTypes";
import { EnrichedExercises, EnrichedWorkouts, ExerciseWithCurrentAlias } from "../types/frontendTypes";
import {
    exerciseDisplayName,
    muscleRoleWeight,
    RESOLVED_ALIASES_CTE,
    volumeLoadCase,
} from "./sql";

/**
 * This function retrieves all muscles from dB.
 * @returns an array of Muscle objects
 */
export async function retrieveMuscles() {
    const db = await getDb()

    const query = `SELECT * FROM muscles`;
    const res: Muscle[] = await db.select(query);
    return res;
}

/**
 * This function retrieves all exercises from dB.
 * @returns an array of Exercise objects
 */
export async function retrieveRawExercises(): Promise<ExerciseWithCurrentAlias[]> {
    const db = await getDb()

    const query = `
        WITH ${RESOLVED_ALIASES_CTE}
        SELECT
            e.id,
            e.name,
            e.exercise_type AS exerciseType,
            e.equipment,
            e.volume_doubling_supported AS volumeDoublingSupported,
            e.hundred_percent_bodyweight_exercise AS hundredPercentBodyweightExercise,
            e.comparable_exercise AS comparableExercise,
            e.hevy_id AS hevyId,
            e.category,
            e.video,
            e.thumbnail,
            ra.alias AS currentAlias
        FROM exercises AS e
        LEFT JOIN resolved_aliases AS ra
            ON ra.exercise_id = e.id
        ORDER BY COALESCE(ra.alias, e.name) COLLATE NOCASE ASC;
    `;
    const res: ExerciseWithCurrentAlias[] = await db.select(query);
    return res;
}

/**
 * Retrieves exercises enriched with their associated muscle groups.
 * It filters for exercises where at least one set has been performed.
 *
 * Each exercise includes:
 * - A single `primaryMuscle`.
 * - A comma-separated list of `secondaryMuscles` produced by SQLite's
 *   `GROUP_CONCAT` function. If an exercise has no secondary muscles,
 *   this value is `null`.
 *
 * @returns A promise resolving to an array of enriched exercise records.
 */
export async function retrieveEnrichedExercises(): Promise<EnrichedExercises[]> {
    const db = await getDb();

    const query = `
        WITH exercise_usage AS (
            SELECT
                we.exercise_id,
                COUNT(s.id) AS set_count

            FROM workout_exercises AS we

            INNER JOIN sets AS s
                ON s.workout_exercise_id = we.id

            GROUP BY we.exercise_id
        ),

        ${RESOLVED_ALIASES_CTE}

        SELECT
            e.id,
            e.name,
            e.exercise_type AS exerciseType,
            e.hundred_percent_bodyweight_exercise AS hundredPercentBodyweightExercise,
            ra.alias AS currentAlias,
            e.equipment,
            e.video,
            e.thumbnail,

            MAX(
                CASE
                    WHEN em.role = 'primary' THEN m.name
                END
            ) AS primaryMuscle,

            GROUP_CONCAT(
                CASE
                    WHEN em.role = 'secondary' THEN m.name
                END
            ) AS secondaryMuscles

        FROM exercises AS e

        INNER JOIN exercise_usage AS eu
            ON eu.exercise_id = e.id

        LEFT JOIN exercise_muscles AS em
            ON em.exercise_id = e.id

        LEFT JOIN resolved_aliases AS ra
            ON ra.exercise_id = e.id

        LEFT JOIN muscles AS m
            ON m.id = em.muscle_id

        GROUP BY
            e.id,
            e.name,
            e.exercise_type,
            e.hundred_percent_bodyweight_exercise,
            ra.alias,
            e.equipment,
            e.video,
            e.thumbnail,
            eu.set_count

        ORDER BY
            eu.set_count DESC,
            COALESCE(ra.alias, e.name) COLLATE NOCASE ASC;
    `;

    const res: {
        id: number;
        name: string;
        currentAlias?: string;
        exerciseType: ExerciseType;
        hundredPercentBodyweightExercise: number;
        equipment: EquipmentType;
        video?: string;
        thumbnail: string;
        primaryMuscle: string;
        secondaryMuscles: string;
    }[] = await db.select(query);

    return res.map(row => ({
        ...row,
        secondaryMuscles: row.secondaryMuscles
            ? row.secondaryMuscles.split(",")
            : [],
    }));
}

/**
 * Retrieves a chronologically ordered page of enriched workout summaries.
 *
 * The function is intended for use with a lazy PrimeVue `VirtualScroller`.
 * Pagination is applied before the aggregation CTEs so that statistics are
 * computed only for the requested workout page rather than for the entire
 * workout history.
 *
 * Each returned workout includes:
 *
 * - Basic workout metadata.
 * - Training duration in seconds.
 * - Total number of recorded sets.
 * - Total volume load.
 * - Weighted muscle distribution.
 * - Ordered workout-exercise occurrence IDs.
 * - Ordered user-facing exercise names.
 *
 * Volume load is calculated using the rules defined in the volume-rules.md
 * file.
 *
 * Muscle distribution is calculated from the number of sets performed:
 *
 * - Primary muscles receive a weight of `1.0` per set.
 * - Secondary muscles receive a weight of `0.5` per set.
 * - The resulting values are normalized into percentages per workout.
 *
 * `workoutExercisesIds` contains `workout_exercises.id`, not `exercises.id`.
 * This identifies the specific occurrence of an exercise inside a workout and
 * can therefore be used to retrieve its sets, notes and superset information.
 *
 * Exercise IDs and names are ordered by `position_within_workout`, so the two
 * returned arrays remain aligned by index.
 *
 * Workouts are ordered by `start_time DESC` and then `id DESC`. The secondary
 * ID ordering guarantees stable results when multiple workouts have the same
 * start time, which is important for paginated virtual scrolling.
 *
 * Workouts without exercises or sets are still returned with empty or
 * zero-valued aggregates.
 *
 * @param first Zero-based offset of the first workout to retrieve.
 * Maps to the first requested item index of the virtual scroller.
 *
 * @param rows Maximum number of workouts to retrieve.
 * Maps to the requested virtual-scroller page size.
 *
 * @returns A page of enriched workout summaries ordered from newest to oldest.
 *
 * @throws {Error} When the database query or result conversion fails.
 */
export async function retrieveEnrichedWorkouts(
    first: number = 0,
    rows: number = 50
): Promise<EnrichedWorkouts[]> {
    const db = await getDb();

    const query = `
        WITH

        /*
         * Select the page first, so the expensive aggregations below only run
         * for workouts currently requested by the VirtualScroller.
         */
        selected_workouts AS (
            SELECT
                w.id,
                w.title,
                w.start_time,
                w.end_time,
                COALESCE(w.description, '') AS description

            FROM workouts AS w

            ORDER BY
                w.start_time DESC,
                w.id DESC

            LIMIT $1
            OFFSET $2
        ),

        ${RESOLVED_ALIASES_CTE},

        workout_stats AS (
            SELECT
                sw.id AS workout_id,

                ROUND(
                    COALESCE(
                        SUM(
                            ${volumeLoadCase({ workoutTime: 'sw.start_time' })}
                        ),
                        0
                    ),
                    2
                ) AS volume_load,

                COUNT(s.id) AS total_sets

            FROM selected_workouts AS sw

            LEFT JOIN workout_exercises AS we
                ON we.workout_id = sw.id

            LEFT JOIN exercises AS e
                ON e.id = we.exercise_id

            LEFT JOIN sets AS s
                ON s.workout_exercise_id = we.id

            GROUP BY sw.id
        ),

        /*
         * Count the weighted contribution of each muscle.
         *
         * Each set contributes:
         * - 1.0 to the primary muscle;
         * - 0.5 to every secondary muscle.
         */
        muscle_sets AS (
            SELECT
                we.workout_id,
                m.name AS muscle,

                SUM(
                    ${muscleRoleWeight()}
                ) AS weighted_sets

            FROM selected_workouts AS sw

            JOIN workout_exercises AS we
                ON we.workout_id = sw.id

            JOIN sets AS s
                ON s.workout_exercise_id = we.id

            JOIN exercise_muscles AS em
                ON em.exercise_id = we.exercise_id

            JOIN muscles AS m
                ON m.id = em.muscle_id

            GROUP BY
                we.workout_id,
                m.id,
                m.name
        ),

        /*
         * Turn weighted muscle-set values into percentages separately
         * for each workout.
         */
        muscle_percentages AS (
            SELECT
                workout_id,
                muscle,

                ROUND(
                    100.0 * weighted_sets /
                    NULLIF(
                        SUM(weighted_sets) OVER (
                            PARTITION BY workout_id
                        ),
                        0
                    ),
                    1
                ) AS percentage

            FROM muscle_sets
        ),

        muscle_distribution AS (
            SELECT
                workout_id,
                muscle,

                json_group_object(
                    muscle,
                    percentage
                ) AS muscle_distribution

            FROM muscle_percentages

            GROUP BY workout_id
        ),

        /*
         * Aggregate workout-exercise occurrence IDs and display names.
         *
         * These are window aggregates so their ordering explicitly follows
         * position_within_workout. The two arrays therefore remain aligned.
         */
        workout_exercise_lists_ranked AS (
            SELECT
                we.workout_id,

                json_group_array(we.id) OVER (
                    PARTITION BY we.workout_id
                    ORDER BY we.position_within_workout ASC
                    ROWS BETWEEN
                        UNBOUNDED PRECEDING
                        AND UNBOUNDED FOLLOWING
                ) AS workout_exercise_ids,

                json_group_array(
                    ${exerciseDisplayName()}
                ) OVER (
                    PARTITION BY we.workout_id
                    ORDER BY we.position_within_workout ASC
                    ROWS BETWEEN
                        UNBOUNDED PRECEDING
                        AND UNBOUNDED FOLLOWING
                ) AS workout_exercise_names,

                json_group_array(we.superset_id) OVER (
                    PARTITION BY we.workout_id
                    ORDER BY we.position_within_workout ASC
                    ROWS BETWEEN
                        UNBOUNDED PRECEDING
                        AND UNBOUNDED FOLLOWING
                ) AS workout_exercise_supersets,

                json_group_array(e.exercise_type) OVER (
                    PARTITION BY we.workout_id
                    ORDER BY we.position_within_workout ASC
                    ROWS BETWEEN
                        UNBOUNDED PRECEDING
                        AND UNBOUNDED FOLLOWING
                ) AS workout_exercise_types,

                ROW_NUMBER() OVER (
                    PARTITION BY we.workout_id
                    ORDER BY
                        we.position_within_workout DESC,
                        we.id DESC
                ) AS row_rank

            FROM selected_workouts AS sw

            JOIN workout_exercises AS we
                ON we.workout_id = sw.id

            JOIN exercises AS e
                ON e.id = we.exercise_id

            LEFT JOIN resolved_aliases AS ra
                ON ra.exercise_id = e.id
        ),

        workout_exercise_lists AS (
            SELECT
                workout_id,
                workout_exercise_ids,
                workout_exercise_names,
                workout_exercise_supersets,
                workout_exercise_types

            FROM workout_exercise_lists_ranked

            WHERE row_rank = 1
        )

        SELECT
            sw.id,
            sw.title,
            sw.start_time,
            sw.end_time,
            sw.description,

            CAST(strftime('%s', sw.end_time) AS INTEGER) -
            CAST(strftime('%s', sw.start_time) AS INTEGER)
                AS training_time_seconds,

            COALESCE(ws.volume_load, 0)
                AS volume_load,

            COALESCE(ws.total_sets, 0)
                AS total_sets,

            COALESCE(md.muscle_distribution, '{}')
                AS muscle_distribution,

            COALESCE(wel.workout_exercise_ids, '[]')
                AS workout_exercise_ids,

            COALESCE(wel.workout_exercise_names, '[]')
                AS workout_exercise_names,

            COALESCE(wel.workout_exercise_supersets, '[]')
                AS workout_exercise_supersets,

            COALESCE(wel.workout_exercise_types, '[]')
                AS workout_exercise_types

        FROM selected_workouts AS sw

        LEFT JOIN workout_stats AS ws
            ON ws.workout_id = sw.id

        LEFT JOIN muscle_distribution AS md
            ON md.workout_id = sw.id

        LEFT JOIN workout_exercise_lists AS wel
            ON wel.workout_id = sw.id

        ORDER BY
            sw.start_time DESC,
            sw.id DESC;
    `;

    try {
        const res: {
            id: number;
            title: string;
            start_time: string;
            end_time: string;
            description: string;
            training_time_seconds: number;
            volume_load: number;
            total_sets: number;
            muscle_distribution: string;
            workout_exercise_ids: string;
            workout_exercise_names: string;
            workout_exercise_supersets: string;
            workout_exercise_types: string;
        }[] = await db.select(query, [rows, first]);

        return res.map(row => ({
            id: row.id,
            title: row.title,
            startTime: row.start_time,
            endTime: row.end_time,
            description: row.description,

            trainingTimeSeconds: row.training_time_seconds,
            volumeLoad: row.volume_load,
            totalSets: row.total_sets,

            muscleDistribution: JSON.parse(
                row.muscle_distribution || '{}'
            ) as Record<string, number>,

            workoutExercisesIds: JSON.parse(
                row.workout_exercise_ids || '[]'
            ) as number[],

            workoutExercisesNames: JSON.parse(
                row.workout_exercise_names || '[]'
            ) as string[],

            workoutExercisesSupersetIds: JSON.parse(
                row.workout_exercise_supersets || '[]'
            ) as (number | null)[],

            workoutExercisesTypes: JSON.parse(
                row.workout_exercise_types || '[]'
            ) as ExerciseType[],

            prNumber: 0,
        }));
    } catch (error) {
        throw new Error(
            'Error while retrieving enriched workouts: ' + error
        );
    }
}

export async function retrieveSets(workoutExerciseId: number): Promise<Set[]> {
    const db = await getDb();

    const query = `
        SELECT *
        FROM sets
        WHERE workout_exercise_id = ?
        ORDER BY set_index ASC
    `;

    try {
        const res = await db.select<{
            id: number;
            workout_exercise_id: number;
            set_index: number;
            set_type: SetType;
            weight_kg: number | null;
            reps: number | null;
            distance_km: number | null;
            duration_seconds: number | null;
            rpe: number | null;
        }[]>(query, [workoutExerciseId]);

        return res.map(row => ({
            id: row.id,
            workoutExerciseId: row.workout_exercise_id,
            setIndex: row.set_index,
            setType: row.set_type,
            weightKg: row.weight_kg ?? undefined,
            reps: row.reps ?? undefined,
            distanceKm: row.distance_km ?? undefined,
            durationSeconds: row.duration_seconds ?? undefined,
            rpe: row.rpe ?? undefined,
        }));
    } catch (error) {
        console.error("Failed to retrieve sets:" + error);
        throw error;
    }
} // needs JSDOC

/**
 * Returns the distinct workout titles that can be analysed as routines.
 *
 * Titles are ordered by their most recent workout first, so the routine the
 * user is currently following naturally appears at the top of the selector.
 * Alphabetical ordering is used as a stable fallback when two routines share
 * the same latest workout timestamp.
 *
 * @returns An array of distinct routine titles.
 * @throws {Error} If the database query fails.
 */
export async function retrieveRoutineTitles(): Promise<string[]> {
    const db = await getDb();

    const query = `
        SELECT
            title,
            MAX(start_time) AS last_performed
        FROM workouts
        GROUP BY title
        ORDER BY
            last_performed DESC,
            title COLLATE NOCASE ASC;
    `;

    try {
        const res: { title: string; last_performed: string }[] = await db.select(query);
        return res.map(row => row.title);
    } catch (error) {
        throw new Error('Error in retrieveRoutineTitles function' + error);
    }
}

/**
 * Retrieves all unique calendar months that contain at least one recorded workout session.
 *
 * Each month is formatted as a sortable `YYYY-MM` string (for example, `"2026-11"`).
 * The query orders records in descending chronological order (`ORDER BY year_month DESC`)
 * so that the latest recorded workout month appears first in the returned array, allowing
 * consumers such as dashboards or analytics filters to display and default to the most recent month.
 *
 * Workouts with missing (`NULL`) start times are safely excluded from the aggregation.
 *
 * @returns A promise that resolves to an array of unique year-month strings (`YYYY-MM`)
 * in descending chronological order. Returns an empty array if no workouts exist in the database.
 * @throws {Error} If the database query execution fails.
 */
export async function retrieveWorkoutMonths(): Promise<string[]> {
    const db = await getDb();

    const query = `
        SELECT DISTINCT strftime('%Y-%m', start_time) AS year_month
        FROM workouts
        WHERE start_time IS NOT NULL
        ORDER BY year_month DESC;
    `;

    try {
        const res: { year_month: string }[] = await db.select(query);
        return res.map(row => row.year_month);
    } catch (error) {
        throw new Error('Error in retrieveWorkoutMonths function: ' + error);
    }
}


