// This repository is responsible for generic retrieves.
import { resolveComponent } from "vue";
import getDb from "../database/db";
import { Muscle, Exercise } from "../types/dbTypes";
import { EnrichedExercises } from "../types/frontendTypes";
import { EquipmentType } from "../types/dbTypes";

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
export async function retrieveRawExercises() {
    const db = await getDb()

    const query = `SELECT * FROM exercises`;
    const res: Exercise[] = await db.select(query);
    return res;
} // this function will possibly be never used: it only returns raw exercises which need parsing. BETTER: retrieveEnrichedExercises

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
        )

        SELECT
            e.id,
            e.name,
            e.alias,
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

        LEFT JOIN muscles AS m
            ON m.id = em.muscle_id

        GROUP BY
            e.id,
            eu.set_count

        ORDER BY
            eu.set_count DESC,
            COALESCE(e.alias, e.name) COLLATE NOCASE ASC;
    `;

    const res: {
        id: number;
        name: string;
        alias?: string;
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
