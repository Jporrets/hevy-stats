import getDb from '../../database/db';
import { NormalizedImport } from '../../modules/import/csvNormalizationService';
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


        // 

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
 * - Set the `alias` column to `newAlias` for the row where `id` matches.
 * - Only perform the update if `alias` is currently `NULL`.
 *
 * @param id - The id of the exercise to update.
 * @param newAlias - The new alias to assign to the exercise.
 * @throws Will throw an error if the database update fails (e.g., due to a UNIQUE constraint violation).
 */
export async function updateExerciseAlias(id: number, newAlias: string) {
    const db = await getDb();
    const query = "UPDATE exercises SET alias = $1 WHERE id = $2 AND alias IS NULL"
    await db.execute(query, [newAlias, id])
    // FUNC NEEDS TESTING AND CONFIRMATION
}

/**
 * Retrieves all exercises from the database where the 'alias' field is null.
 * * @returns {Promise<{ exercise: Exercise }[] | null>} An array of exercise objects, or null if no records are found.
 * @throws {Error} If the database query fails.
 */
export async function getExercisesWithoutAlias() {
    const db = await getDb();

    try {
        const query = `
            SELECT
                m.id AS muscle_id,
                m.name AS muscle_name,
                e.id AS exercise_id,
                e.name AS exercise_name
            FROM muscles m
            JOIN exercise_muscles em
                ON em.muscle_id = m.id
            JOIN exercises e
                ON e.id = em.exercise_id
            WHERE em.role = 'primary'
                AND e.alias IS NULL
            ORDER BY m.name, e.name;
        `;

        const rows = await db.select<{ muscle_id: number, muscle_name: string, exercise_id: number, exercise_name: string }[]>(query);

        return rows;
    } catch (error) {
        throw new Error(
            `Error in getExercisesWithoutAlias, csvInsertionRepository: ${error}`
        );
    }
}

/**
 * Inserts a new custom exercise into the database and links it to worked muscles.
 * This function will:
 * - Check that alias is not null: they may be the same, but we enforce this at the current level.
 *
 * @param customExercise - Exercise data to insert.
 * @param primaryMuscleId - ID of the primary worked muscle.
 * @param secondaryMuscleIds - IDs of the secondary worked muscles.
 * @returns The inserted exercise ID.
 */
export async function insertCustomExercise(
    customExercise: NewExercise,
    primaryMuscleId: number,
    secondaryMuscleIds: number[] = []
) {
    // Validation: checks that alias is not null
    if (!customExercise.alias?.trim()) {
        throw new Error("Exercise alias is required.");
    }

    // Validation: check that muscle is not duplicated.
    if (secondaryMuscleIds.includes(primaryMuscleId)) {
        throw new Error("Primary muscle cannot be included in secondary muscles.")
    }

    const db = await getDb();

    const exerciseQuery = `
        INSERT INTO exercises 
            (name, alias, equipment, video, thumbnail) 
        VALUES 
            ($1, $2, $3, $4, $5)
    `;

    const exerciseMuscleQuery = `
        INSERT INTO exercise_muscles 
            (exercise_id, muscle_id, role) 
        VALUES 
            ($1, $2, $3)
    `;

    await db.execute("BEGIN TRANSACTION");

    try {
        await db.execute(exerciseQuery, [
            customExercise.name,
            customExercise.alias ?? null,
            customExercise.equipment ?? null,
            customExercise.video ?? null,
            customExercise.thumbnail ?? null
        ]);

        const exerciseRows = await db.select<{ id: number }[]>(
            `SELECT last_insert_rowid() AS id`
        );

        const exerciseId = exerciseRows[0]?.id;

        if (exerciseId == null) {
            throw new Error("Failed to retrieve inserted exercise id.");
        }

        await db.execute(exerciseMuscleQuery, [
            exerciseId,
            primaryMuscleId,
            "primary"
        ]);

        const uniqueSecondaryMuscleIds = [...new Set(secondaryMuscleIds)]
            .filter((muscleId) => muscleId !== primaryMuscleId);

        for (const secondaryMuscleId of uniqueSecondaryMuscleIds) {
            await db.execute(exerciseMuscleQuery, [
                exerciseId,
                secondaryMuscleId,
                "secondary"
            ]);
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
