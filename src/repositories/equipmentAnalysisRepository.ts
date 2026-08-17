import getDb from '../database/db';
import { EquipmentType } from '../types/dbTypes';

export interface EquipmentTrainingStat {
    equipment: EquipmentType;
    total_sets: number;
    exercise_count: number;
    volume_load: number;
}

export interface EquipmentExerciseStat {
    exercise_id: number;
    exercise_name: string;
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
 * - the total volume load, calculated as weight (kg) × repetitions.
 *
 * For weighted sets, the set's recorded weight is used. For bodyweight sets
 * without a recorded weight, the most recent body measurement available at or
 * before the workout start time is used as the bodyweight. Sets for which
 * neither a usable weight nor repetitions are available contribute zero to
 * the volume load.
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
 * @returns A promise resolving to equipment-level training statistics for the
 *   specified workout period.
 */
export async function equipmentTrainingStats(
    startDate: string,
    endDate: string,
    routine_title?: string,
): Promise<EquipmentTrainingStat[]> {
    const db = await getDb();
    const routineFilter = routine_title ? 'AND w.title = $3' : '';
    const params = routine_title ? [startDate, endDate, routine_title] : [startDate, endDate];

    const query = `
        SELECT
            e.equipment AS equipment,
            COUNT(s.id) AS total_sets,
            COUNT(DISTINCT e.id) AS exercise_count,
            ROUND(COALESCE(SUM(
                CASE
                    WHEN s.weight_kg IS NOT NULL THEN s.weight_kg * s.reps
                    WHEN e.equipment = 'Bodyweight' AND s.reps IS NOT NULL THEN
                        COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) * s.reps
                    ELSE 0
                END
            ), 0), 2) AS volume_load
        FROM workouts AS w
        JOIN workout_exercises AS we ON we.workout_id = w.id
        JOIN exercises AS e ON e.id = we.exercise_id
        JOIN sets AS s ON s.workout_exercise_id = we.id
        WHERE w.start_time >= $1
          AND w.start_time < $2
          ${routineFilter}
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
 * - the display name, preferring a non-empty user alias over the canonical name;
 * - the total number of performed sets;
 * - the number of distinct workouts containing the exercise; and
 * - the total volume load, calculated as weight (kg) × repetitions.
 *
 * For weighted sets, the recorded weight is used. For bodyweight sets without
 * a recorded weight, the most recent body measurement available at or before
 * the workout start time is used as the bodyweight. Sets without usable weight
 * or repetitions contribute zero to the volume load.
 *
 * Results are ordered by total sets in descending order, then by exercise name
 * alphabetically using case-insensitive collation.
 *
 * @param startDate - Inclusive start of the workout period.
 * @param endDate - Exclusive end of the workout period.
 * @param equipment - Equipment category used to filter the exercises.
 * @param routine_title - Optional workout title. When provided, only sessions
 *   belonging to that routine are included.
 * @returns A promise resolving to exercise-level statistics for the selected
 *   equipment category and workout period.
 */
export async function equipmentExerciseStats(
    startDate: string,
    endDate: string,
    equipment: EquipmentType,
    routine_title?: string,
): Promise<EquipmentExerciseStat[]> {
    const db = await getDb();
    const routineFilter = routine_title ? 'AND w.title = $4' : '';
    const params = routine_title
        ? [startDate, endDate, equipment, routine_title]
        : [startDate, endDate, equipment];

    const query = `
        SELECT
            e.id AS exercise_id,
            COALESCE(NULLIF(TRIM(e.alias), ''), e.name) AS exercise_name,
            COUNT(s.id) AS total_sets,
            COUNT(DISTINCT w.id) AS workout_count,
            ROUND(COALESCE(SUM(
                CASE
                    WHEN s.weight_kg IS NOT NULL THEN s.weight_kg * s.reps
                    WHEN e.equipment = 'Bodyweight' AND s.reps IS NOT NULL THEN
                        COALESCE((
                            SELECT bm.weight_kg
                            FROM body_measurements AS bm
                            WHERE bm.weight_kg IS NOT NULL
                              AND bm.date <= w.start_time
                            ORDER BY bm.date DESC
                            LIMIT 1
                        ), 0) * s.reps
                    ELSE 0
                END
            ), 0), 2) AS volume_load
        FROM workouts AS w
        JOIN workout_exercises AS we ON we.workout_id = w.id
        JOIN exercises AS e ON e.id = we.exercise_id
        JOIN sets AS s ON s.workout_exercise_id = we.id
        WHERE w.start_time >= $1
          AND w.start_time < $2
          AND e.equipment = $3
          ${routineFilter}
        GROUP BY e.id, e.name, e.alias
        ORDER BY total_sets DESC, exercise_name COLLATE NOCASE ASC;
    `;

    return db.select<EquipmentExerciseStat[]>(query, params);
}
