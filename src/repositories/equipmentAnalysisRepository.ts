import getDb from '../database/db';
import { EquipmentType, ExerciseType } from '../types/dbTypes';

export interface EquipmentTrainingStat {
    equipment: EquipmentType;
    total_sets: number;
    exercise_count: number;
    volume_load: number;
}

export interface EquipmentExerciseStat {
    exercise_id: number;
    exercise_name: string;
    exercise_type: ExerciseType;
    total_sets: number;
    workout_count: number;
    volume_load: number;
}

/**
 * Groups performed sets by the equipment used for each exercise within a
 * workout period.
 *
 * Equipment is deliberately returned as a string because the database may
 * contain equipment categories introduced after the current client was built.
 *
 * For each equipment category, the returned statistics include:
 * - the total number of performed sets;
 * - the number of distinct exercises performed; and
 * - the total volume load using the shared volume rules.
 *
 * Results are ordered by total sets in descending order, followed by
 * equipment name alphabetically using case-insensitive collation.
 * 
 * NOTE:
 * - UI/UX should use sets to display a breakdown of distribution as volume
 * cannot be available for every equipment type.
 * - Refer to types/dbTypes for EquipmentType definition.
 *
 * @param startDate - Inclusive start of the workout period. Workouts starting
 *   at or after this value are included.
 * @param endDate - Exclusive end of the workout period. Workouts starting
 *   at or after this value are excluded.
 * @param routine_title - Optional workout title. When provided, only sessions
 *   belonging to that routine are included.
 * @param muscleId - Optional muscle identifier. When provided, only sets for
 *   exercises associated with that muscle are included, regardless of whether
 *   the muscle is a primary or secondary target.
 * @returns A promise resolving to equipment-level training statistics for the
 *   specified workout period.
 */
export async function equipmentTrainingStats(
    startDate: string,
    endDate: string,
    routine_title?: string,
    muscleId?: number,
): Promise<EquipmentTrainingStat[]> {
    // validation
    if (routine_title && muscleId) {
        throw new Error('Filtering by routine title and muscle id is not currently supported');
    }

    const db = await getDb();
    const params: (string | number)[] = [startDate, endDate];
    const filters: string[] = [];

    if (routine_title) {
        params.push(routine_title);
        filters.push(`AND w.title = $${params.length}`);
    }

    if (muscleId != null) {
        params.push(muscleId);
        filters.push(`AND EXISTS (
            SELECT 1
            FROM exercise_muscles AS em
            WHERE em.exercise_id = e.id
              AND em.muscle_id = $${params.length}
        )`);
    }

    const query = `
        SELECT
            e.equipment AS equipment,
            COUNT(s.id) AS total_sets,
            COUNT(DISTINCT e.id) AS exercise_count,
            ROUND(COALESCE(SUM(
                CASE
                    WHEN e.exercise_type = 'weight_reps' AND s.weight_kg IS NOT NULL THEN s.weight_kg * s.reps
                    
                    -- Short distance weight volume
                    WHEN e.exercise_type = 'short_distance_weight' AND s.weight_kg IS NOT NULL AND s.distance_km IS NOT NULL THEN s.weight_kg * (s.distance_km * 1000)
                    
                    -- Bodyweight reps volume
                    WHEN e.exercise_type = 'bodyweight_reps'
                        AND s.reps IS NOT NULL THEN
                        MAX(
                            CASE
                                WHEN e.hundred_percent_bodyweight_exercise = 1 THEN
                                    COALESCE((
                                        SELECT bm.weight_kg
                                        FROM body_measurements AS bm
                                        WHERE bm.weight_kg IS NOT NULL
                                          AND bm.date <= w.start_time
                                        ORDER BY bm.date DESC
                                        LIMIT 1
                                    ), 0) + COALESCE(s.weight_kg, 0)
                                ELSE
                                    COALESCE(s.weight_kg, 0)
                            END,
                            0
                        ) * s.reps
                    
                    -- Reps only volume
                    WHEN e.exercise_type = 'reps_only'
                        AND e.hundred_percent_bodyweight_exercise = 1
                        AND s.reps IS NOT NULL THEN
                        COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) * s.reps
                    
                    -- Assisted-bodyweight volume
                    WHEN e.exercise_type = 'bodyweight_assisted_reps'
                        AND s.reps IS NOT NULL THEN
                        MAX(COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) - COALESCE(s.weight_kg, 0), 0) * s.reps
                    ELSE 0
                END
            ), 0), 2) AS volume_load
        FROM workouts AS w
        JOIN workout_exercises AS we ON we.workout_id = w.id
        JOIN exercises AS e ON e.id = we.exercise_id
        JOIN sets AS s ON s.workout_exercise_id = we.id
        WHERE w.start_time >= $1
          AND w.start_time < $2
          ${filters.join('\n          ')}
        GROUP BY e.equipment
        ORDER BY total_sets DESC, e.equipment COLLATE NOCASE ASC;
    `;

    return db.select<EquipmentTrainingStat[]>(query, params);
}

/**
 * Returns the per-exercise breakdown for a single equipment category within a
 * workout period.
 *
 * The result is grouped by exercise and includes:
 * - the exercise identifier;
 * - the display name, preferring the current alias over the canonical name;
 * - the total number of performed sets;
 * - the number of distinct workouts containing the exercise; and
 * - the total volume load using the shared volume rules.
 *
 * Results are ordered by total sets in descending order, then by exercise name
 * alphabetically using case-insensitive collation.
 *
 * @param startDate - Inclusive start of the workout period.
 * @param endDate - Exclusive end of the workout period.
 * @param equipment - Equipment category used to filter the exercises.
 * @param routine_title - Optional workout title. When provided, only sessions
 *   belonging to that routine are included.
 * @param muscleId - Optional muscle identifier. When provided, only exercises
 *   associated with that muscle are included.
 * @returns A promise resolving to exercise-level statistics for the selected
 *   equipment category and workout period.
 */
export async function equipmentExerciseStats(
    startDate: string,
    endDate: string,
    equipment: EquipmentType,
    routine_title?: string,
    muscleId?: number,
): Promise<EquipmentExerciseStat[]> {
    // validation
    if (routine_title && muscleId) {
        throw new Error('Filtering by routine title and muscle id is not currently supported');
    }

    const db = await getDb();
    const params: (string | number)[] = [startDate, endDate, equipment];
    const filters: string[] = [];

    if (routine_title) {
        params.push(routine_title);
        filters.push(`AND w.title = $${params.length}`);
    }

    if (muscleId != null) {
        params.push(muscleId);
        filters.push(`AND EXISTS (
            SELECT 1
            FROM exercise_muscles AS em
            WHERE em.exercise_id = e.id
              AND em.muscle_id = $${params.length}
        )`);
    }

    const query = `
        WITH resolved_aliases AS (
            SELECT exercise_id, alias
            FROM (
                SELECT
                    exercise_id,
                    alias,
                    ROW_NUMBER() OVER (
                        PARTITION BY exercise_id
                        ORDER BY is_current DESC, id ASC
                    ) AS alias_rank
                FROM exercise_aliases
            )
            WHERE alias_rank = 1
        )
        SELECT
            e.id AS exercise_id,
            COALESCE(NULLIF(TRIM(ra.alias), ''), e.name) AS exercise_name,
            e.exercise_type AS exercise_type,
            COUNT(s.id) AS total_sets,
            COUNT(DISTINCT w.id) AS workout_count,
            ROUND(COALESCE(SUM(
                CASE
                    -- Standard weighted volume
                    WHEN e.exercise_type = 'weight_reps' AND s.weight_kg IS NOT NULL THEN s.weight_kg * s.reps
                    
                    -- Short distance weight volume
                    WHEN e.exercise_type = 'short_distance_weight' AND s.weight_kg IS NOT NULL AND s.distance_km IS NOT NULL THEN s.weight_kg * (s.distance_km * 1000)
                    
                    -- Bodyweight_reps volume
                    WHEN e.exercise_type = 'bodyweight_reps'
                        AND s.reps IS NOT NULL THEN
                        MAX(
                            CASE
                                WHEN e.hundred_percent_bodyweight_exercise = 1 THEN
                                    COALESCE((
                                        SELECT bm.weight_kg
                                        FROM body_measurements AS bm
                                        WHERE bm.weight_kg IS NOT NULL
                                          AND bm.date <= w.start_time
                                        ORDER BY bm.date DESC
                                        LIMIT 1
                                    ), 0) + COALESCE(s.weight_kg, 0)
                                ELSE
                                    COALESCE(s.weight_kg, 0)
                            END,
                            0
                        ) * s.reps
                    
                    -- Reps only volume
                    WHEN e.exercise_type = 'reps_only'
                        AND e.hundred_percent_bodyweight_exercise = 1
                        AND s.reps IS NOT NULL THEN
                        COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) * s.reps
                    
                    -- Assisted-bodyweight volume
                    WHEN e.exercise_type = 'bodyweight_assisted_reps'
                        AND s.reps IS NOT NULL THEN
                        MAX(COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) - COALESCE(s.weight_kg, 0), 0) * s.reps
                    ELSE 0
                END
            ), 0), 2) AS volume_load
        FROM workouts AS w
        JOIN workout_exercises AS we ON we.workout_id = w.id
        JOIN exercises AS e ON e.id = we.exercise_id
        LEFT JOIN resolved_aliases AS ra
          ON ra.exercise_id = e.id
        JOIN sets AS s ON s.workout_exercise_id = we.id
        WHERE w.start_time >= $1
          AND w.start_time < $2
          AND e.equipment = $3
          ${filters.join('\n          ')}
        GROUP BY e.id, e.name, e.exercise_type, ra.alias
        ORDER BY total_sets DESC, exercise_name COLLATE NOCASE ASC;
    `;

    return db.select<EquipmentExerciseStat[]>(query, params);
}
