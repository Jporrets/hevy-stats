// This repository is responsible for retrieving generic data from the dB
// Generic data includes: ...
import getDb from "../database/db"

export async function retrieveSummaryData(startDateTime: string, endDateTime: string) {
    const db = await getDb();

    // const workoutCountAndSetsQuery = `
    //     WITH workouts AS (
    //         SELECT
    //             title,
    //             date(start_time) AS workout_date
    //         FROM sets
    //         WHERE date(start_time) BETWEEN $1 AND $2
    //         GROUP BY title, date(start_time)
    //     )
    //     SELECT
    //         (SELECT COUNT(*) FROM workouts) AS workout_count,
    //         (SELECT COUNT(*) FROM sets WHERE date(start_time) BETWEEN $1 AND $2) AS total_sets;
    // `;

    // const trainingDurationQuery = `
    //     SELECT
    //         AVG(workout_duration) AS avg_duration_seconds,
    //         SUM(workout_duration) AS total_duration_seconds
    //     FROM (
    //         SELECT
    //             MAX(strftime('%s', end_time))
    //             - MIN(strftime('%s', start_time)) AS workout_duration
    //         FROM sets
    //         WHERE date(start_time) BETWEEN $1 AND $2
    //         GROUP BY title, date(start_time)
    //     ) AS workouts;
    // `;

    // const trainingVolumeQuery = `
    // SELECT
    //         AVG(workout_volume) AS avg_workout_volume,
    //         SUM(workout_volume) AS total_workout_volume
    //     FROM (
    //         SELECT
    //             SUM(COALESCE(weight_kg, 0) * COALESCE(reps, 0)) AS workout_volume
    //         FROM sets
    //         WHERE date(start_time) BETWEEN $1 AND $2
    //         GROUP BY title, date(start_time)
    //     ) AS workouts;
    // `;

    // const workoutCountAndSets: { workout_count: number, total_sets: number }[] = await db.select(workoutCountAndSetsQuery, [startDateTime, endDateTime]);
    // const trainingDuration: { avg_duration_seconds: number, total_duration_seconds: number }[] = await db.select(trainingDurationQuery, [startDateTime, endDateTime]);
    // const trainingVolume: { avg_workout_volume: number, total_workout_volume: number }[] = await db.select(trainingVolumeQuery, [startDateTime, endDateTime]);


    // if (workoutCountAndSets.length > 0) {
    //     return {
    //         workoutCount: workoutCountAndSets[0].workout_count,
    //         setCount: workoutCountAndSets[0].total_sets,
    //         averageTrainingDuration: trainingDuration[0]?.avg_duration_seconds ?? 0,
    //         totalTrainingDuration: trainingDuration[0]?.total_duration_seconds ?? 0,
    //         averageTrainingVolume: trainingVolume[0]?.avg_workout_volume ?? 0,
    //         totalTrainingVolume: trainingVolume[0]?.total_workout_volume ?? 0
    //     };

    // } else {
    //     return null
    // }
} // Func is outdated. does not work with current dB implementation.
