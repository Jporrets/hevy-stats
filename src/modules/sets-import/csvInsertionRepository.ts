import getDb from '../../database/db';
import { NormalizedImport } from '../../modules/sets-import/csvNormalizationService';
import { NewExercise, NewSet } from '../../types/dbTypes';

/**
 * Inserts workout set data from parsed and normalized CSV data into the SQLite database in batched form.
 *
 * This function performs a full replacement of the `workouts`, `workout_exercises`, and `sets` table:
 * - Begins a transaction to ensure atomicity.
 * - Inserts new set rows in batches for performance reasons.
 *
 * @param normalizedData - NormalizedImport object that contains workouts sets and workout_exercises that are normalized from CSV input
 * @throws Throws an error if any insert fails; triggers rollback of the transaction
 */
export async function insertCsvData(normalizedData: NormalizedImport) {
    const db = await getDb();

    // Begin transaction to ensure atomicity
    await db.execute('BEGIN TRANSACTION');
    // Insert new data from CSV in batches
    try {
        // Attempt to clear existing data
        await db.execute('DELETE FROM workouts'); // This will delete cascade workout_exercises and sets

        const pendingSets: NewSet[] = [];

        for (const workout of normalizedData.workouts) {

            const result = await db.execute(
                `
                    INSERT INTO workouts (
                        title,
                        start_time,
                        end_time,
                        description
                    )
                    VALUES ($1, $2, $3, $4)
                `,
                [
                    workout.title,
                    workout.startTime,
                    workout.endTime,
                    workout.description ?? null,
                ],
            );
            const workoutId = result.lastInsertId
            if (!workoutId) throw new Error('Error fetching workoutId in insertCsvData');

            for (const exercise of workout.exercises) {
                const res = await db.execute(
                    `
                        INSERT INTO workout_exercises (
                            workout_id,
                            exercise_id,
                            position_within_workout,
                            source_title,
                            exercise_notes,
                            superset_id
                        )
                        VALUES ($1, $2, $3, $4, $5, $6)
                    `,
                    [
                        workoutId,
                        exercise.exerciseId,
                        exercise.positionWithinWorkout,
                        exercise.sourceTitle,
                        exercise.exerciseNotes ?? null,
                        exercise.supersetId ?? null,
                    ],
                );

                const exerciseWorkoutId = res.lastInsertId
                if (!exerciseWorkoutId) throw new Error('Error fetching exerciseWorkoutId in insertCsvData');

                // Pending sets: this is used to perform batch insertion. It will speed up writing process.
                for (const set of exercise.sets) {
                    pendingSets.push({
                        workoutExerciseId: exerciseWorkoutId,
                        ...set
                    });
                }

            }

        }

        // Execute batch insertion for all collected sets
        // SQLite has a maximum parameter limit per query (often 999).
        // Since we have 8 columns, a chunk size of 100 gives 800 parameters, which safely avoids the limit.
        const CHUNK_SIZE = 100;

        for (let i = 0; i < pendingSets.length; i += CHUNK_SIZE) {
            const chunk = pendingSets.slice(i, i + CHUNK_SIZE);

            // Build the multi-row value placeholders dynamically: e.g., ($1, $2, ... $8), ($9, $10, ... $16)
            const placeholders = chunk.map((_, index) => {
                const offset = index * 8;
                return `($${offset + 1}, $${offset + 2}, $${offset + 3}, $${offset + 4}, $${offset + 5}, $${offset + 6}, $${offset + 7}, $${offset + 8})`;
            }).join(', ');

            // Map object properties explicitly into a flat positional array for the query execution
            const flatParams: any[] = [];
            for (const item of chunk) {
                flatParams.push(
                    item.workoutExerciseId,
                    item.setIndex,
                    item.setType,
                    item.weightKg ?? null,
                    item.reps ?? null,
                    item.distanceKm ?? null,
                    item.durationSeconds ?? null,
                    item.rpe ?? null
                );
            }

            await db.execute(
                `
                    INSERT INTO sets (
                        workout_exercise_id,
                        set_index,
                        set_type,
                        weight_kg,
                        reps,
                        distance_km,
                        duration_seconds,
                        rpe
                    )
                    VALUES ${placeholders}
                `,
                flatParams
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
 * Returns the canonical `exercises.id` for a given exercise title.
 *
 * Resolution order:
 *   1. Italian alias — looks up `exercise_aliases.alias` (any `is_current` value).
 *   2. English canonical name — looks up `exercises.name`.
 *
 * @param exerciseTitle - The title as it appears in the CSV (Italian alias or English name).
 * @returns The exercise `id`, or `null` when no match is found.
 */
export async function getExerciseId(exerciseTitle: string): Promise<number | null> {
    const db = await getDb();
    console.log('debug', exerciseTitle)

    // 1. Try Italian alias first (any alias, not just is_current ones)
    try {
        const res: { id: number }[] = await db.select(
            `SELECT e.id
             FROM exercises e
             JOIN exercise_aliases ea ON ea.exercise_id = e.id
             WHERE ea.alias = $1
            `,
            [exerciseTitle]
        );

        // Result validation
        if (res.length > 1) {
            throw new Error('Error in getExerciseId func: more than one id has been found linking the given exercise. This is not supposed to happen')
        }

        if (res.length == 1) {
            return res[0].id;
        }

    } catch (error) {
        throw new Error("Error in getExerciseId (alias lookup), csvInsertionRepository: " + error);
    }

    // 2. Fall back to English canonical name
    try {
        const res: { id: number }[] = await db.select(
            `SELECT id FROM exercises WHERE name = $1`,
            [exerciseTitle]
        );
        if (res.length == 1) {
            return res[0].id;
        }
    } catch (error) {
        throw new Error("Error in getExerciseId (name lookup), csvInsertionRepository: " + error);
    }

    return null;
}

/**
 * Adds a historical alias for an exercise in `exercise_aliases` with `is_current = 0`.
 *
 * This is called when the user manually maps an unmapped CSV title to an existing exercise.
 * The alias is recorded as a non-current historical alias so that future imports can
 * resolve the title automatically without prompting the user again.
 *
 * `is_current` is intentionally set to 0 — the user should not interfere with which
 * alias is considered the preferred Italian translation; that is managed by the seed data.
 *
 * The insert is skipped silently when the alias already exists (UNIQUE constraint on
 * `exercise_aliases.alias`), which prevents duplicate entries on repeated imports.
 *
 * @param exerciseId - The id of the exercise to link the alias to.
 * @param alias - The CSV title to record as a historical alias.
 */
export async function addExerciseAlias(exerciseId: number, alias: string): Promise<void> {
    const db = await getDb();
    await db.execute(
        `INSERT OR IGNORE INTO exercise_aliases (exercise_id, alias, is_current)
         VALUES ($1, $2, 0)`,
        [exerciseId, alias]
    );
}

/**
 * Retrieves all exercises grouped by their primary muscle, preferring the
 * active Italian alias (`is_current = 1`) and falling back to the earliest
 * historical alias for display.
 *
 * Used to populate the TreeSelect in the mapping UI, so the user can map any
 * unknown CSV title to any existing exercise.
 *
 * @returns An array of rows containing muscle and exercise identifiers and names.
 * @throws {Error} If the database query fails.
 */
export async function getAllExercisesForMapping(): Promise<{ muscle_id: number, muscle_name: string, exercise_id: number, exercise_name: string }[]> {
    const db = await getDb();

    try {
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
                m.id   AS muscle_id,
                m.name AS muscle_name,
                e.id   AS exercise_id,
                COALESCE(ra.alias, e.name) AS exercise_name
            FROM muscles m
            JOIN exercise_muscles em
                ON em.muscle_id = m.id
            JOIN exercises e
                ON e.id = em.exercise_id
            LEFT JOIN resolved_aliases ra
                ON ra.exercise_id = e.id
            WHERE em.role = 'primary'
            ORDER BY m.name, COALESCE(ra.alias, e.name) COLLATE NOCASE ASC;
        `;

        const rows = await db.select<{ muscle_id: number, muscle_name: string, exercise_id: number, exercise_name: string }[]>(query);
        return rows;
    } catch (error) {
        throw new Error(
            `Error in getAllExercisesForMapping, csvInsertionRepository: ${error}`
        );
    }
}

/**
 * Fetches all exercise titles (both canonical names and aliases) for string matching purposes.
 * @returns An array of objects containing exercise IDs and their corresponding titles.
 * @throws {Error} If the database query fails.
 */
export async function getTitlesForStringMatching(): Promise<{ id: string, text: string }[]> {
    const db = await getDb();

    try {
        const query = `
            SELECT
                CAST(id AS TEXT) AS id,
                name AS text
            FROM exercises
            WHERE name IS NOT NULL

            UNION ALL

            SELECT
                CAST(exercise_id AS TEXT) AS id,
                alias AS text
            FROM exercise_aliases
            WHERE alias IS NOT NULL;
        `;

        const res = await db.select<{ id: string, text: string }[]>(query);
        return res
    } catch (error) {
        throw new Error('Error in getTitlesForStringMatching, csvInsertionRepository: ' + error);
    }
}

/**
 * Inserts a new custom exercise into the database and links it to worked muscles,
 * then records the user-supplied Italian alias in `exercise_aliases` as the
 * active preferred alias (`is_current = 1`).
 *
 * Constraints enforced at this layer:
 * - `alias` must be a non-empty string.
 * - `primaryMuscleId` must not appear in `secondaryMuscleIds`.
 *
 * @param customExercise - Exercise data to insert (must include `name`, `exercise_type`, `equipment`).
 * @param alias - Italian alias to record as the current preferred alias for this exercise.
 * @param primaryMuscleId - ID of the primary worked muscle.
 * @param secondaryMuscleIds - IDs of the secondary worked muscles.
 * @returns The inserted exercise ID.
 */
export async function insertCustomExercise(
    customExercise: NewExercise,
    alias: string,
    primaryMuscleId: number,
    secondaryMuscleIds: number[] = []
): Promise<number> {
    if (!alias.trim()) {
        throw new Error("Exercise alias is required.");
    }

    if (secondaryMuscleIds.includes(primaryMuscleId)) {
        throw new Error("Primary muscle cannot be included in secondary muscles.");
    }

    const db = await getDb();

    await db.execute("BEGIN TRANSACTION");

    try {
        // Insert the canonical exercise row (no alias column here)
        await db.execute(
            `INSERT INTO exercises
                (name, exercise_type, equipment, hundred_percent_bodyweight_exercise, video, thumbnail)
             VALUES
                ($1, $2, $3, $4, $5, $6)`,
            [
                customExercise.name,
                customExercise.exerciseType,
                customExercise.equipment,
                customExercise.hundredPercentBodyweightExercise,
                customExercise.video ?? null,
                customExercise.thumbnail ?? null,
            ]
        );

        const exerciseRows = await db.select<{ id: number }[]>(
            `SELECT last_insert_rowid() AS id`
        );

        const exerciseId = exerciseRows[0]?.id;
        if (exerciseId == null) {
            throw new Error("Failed to retrieve inserted exercise id.");
        }

        // Insert the Italian alias as the current preferred alias
        await db.execute(
            `INSERT INTO exercise_aliases (exercise_id, alias, is_current)
             VALUES ($1, $2, 1)`,
            [exerciseId, alias.trim()]
        );

        // Link primary muscle
        await db.execute(
            `INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ($1, $2, $3)`,
            [exerciseId, primaryMuscleId, "primary"]
        );

        // Link secondary muscles (deduplicated, excluding primary)
        const uniqueSecondaryMuscleIds = [...new Set(secondaryMuscleIds)]
            .filter((muscleId) => muscleId !== primaryMuscleId);

        for (const secondaryMuscleId of uniqueSecondaryMuscleIds) {
            await db.execute(
                `INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ($1, $2, $3)`,
                [exerciseId, secondaryMuscleId, "secondary"]
            );
        }

        await db.execute("COMMIT");

        return exerciseId;
    } catch (e) {
        console.error("ORIGINAL ERROR:", e);
        try {
            await db.execute("ROLLBACK");
        } catch (rollbackError) {
            console.error("ROLLBACK ERROR:", rollbackError);
        }
        throw e;
    }
}
