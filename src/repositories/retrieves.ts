// This repository is responsible for generic retrieves.
import getDb from "../database/db"
import { Muscle, Exercise } from "../types/dbTypes"

/**
 * This function retrieves all muscles from dB.
 * @returns an array of Muscle objects
 */
export async function retrieveMuscles() {
    const db = await getDb()

    const query = `SELECT * FROM muscles`
    const res: Muscle[] = await db.select(query)
    return res
}

/**
 * This function retrieves all exercises from dB.
 * @returns an array of Exercise objects
 */
export async function retrieveExercises() {
    const db = await getDb()

    const query = `SELECT * FROM exercises`
    const res: Exercise[] = await db.select(query)
    return res
}
