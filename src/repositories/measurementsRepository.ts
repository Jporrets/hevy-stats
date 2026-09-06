import getDb from "../database/db";
import { BodyMeasurement } from "../types/dbTypes";

/**
 * Retrieves all body measurements from the database, ordered by date descending.
 * 
 * @returns A promise resolving to an array of body measurements.
 */
export async function retrieveAllMeasurements(): Promise<BodyMeasurement[]> {
    const db = await getDb();
    
    const query = `
        SELECT 
            id, source, date, weight_kg, fat_percent, 
            neck_cm, shoulder_cm, chest_cm, left_bicep_cm, right_bicep_cm, 
            left_forearm_cm, right_forearm_cm, abdomen_cm, waist_cm, hips_cm, 
            left_thigh_cm, right_thigh_cm, left_calf_cm, right_calf_cm
        FROM body_measurements
        ORDER BY date DESC
    `;

    try {
        const res = await db.select<any[]>(query);
        
        return res.map(row => ({
            id: row.id,
            source: row.source,
            date: row.date,
            weightKg: row.weight_kg ?? undefined,
            fatPercent: row.fat_percent ?? undefined,
            neckCm: row.neck_cm ?? undefined,
            shoulderCm: row.shoulder_cm ?? undefined,
            chestCm: row.chest_cm ?? undefined,
            leftBicepCm: row.left_bicep_cm ?? undefined,
            rightBicepCm: row.right_bicep_cm ?? undefined,
            leftForearmCm: row.left_forearm_cm ?? undefined,
            rightForearmCm: row.right_forearm_cm ?? undefined,
            abdomenCm: row.abdomen_cm ?? undefined,
            waistCm: row.waist_cm ?? undefined,
            hipsCm: row.hips_cm ?? undefined,
            leftThighCm: row.left_thigh_cm ?? undefined,
            rightThighCm: row.right_thigh_cm ?? undefined,
            leftCalfCm: row.left_calf_cm ?? undefined,
            rightCalfCm: row.right_calf_cm ?? undefined,
        }));
    } catch (error) {
        throw new Error('Error while retrieving body measurements: ' + error);
    }
}
