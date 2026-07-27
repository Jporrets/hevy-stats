// This section defines the "Normalized" types. They represent the structure of the data after processing. They are the result of the splitting and grouping
// of the flat CSV data into a nested structure that reflects the relationships between workouts, exercises, and sets.

// We infer middleground types from NewSet, NewWorkout, and NewWorkoutExercise. This is because workoutId and workoutExerciseId are not present in the CSV.
// We will add them later during the insertion process. These types therefore represent a temporary state of the data before it is fully enriched with database IDs.

// If you were to add more fields to the CSV, you would need to update this type, the csvRow interface, and the validation logic in csvValidationService.ts accordingly.
// And most importantly, zod's workoutSetSchema to ensure the new fields are properly validated.

import type { ParsedCsvSet } from "./csvValidationService";
import type {
  NewSet,
  NewWorkout,
  NewWorkoutExercise,
} from "../../types/dbTypes";

export type NormalizedSet = Omit<NewSet, "workoutExerciseId">;

export type NormalizedWorkoutExercise = Omit<
  NewWorkoutExercise,
  "workoutId"
> & {
  sets: NormalizedSet[];
};

export type NormalizedWorkout = NewWorkout & {
  exercises: NormalizedWorkoutExercise[];
};

export interface NormalizedImport {
  workouts: NormalizedWorkout[];
}

//

/**
 * This function normalizes the parsed CSV data into a nested structure representing workouts, exercises, and sets. This nested structure is
 * representative of dB schema. THIS DATA IS NOT YET READY FOR INSERTION.
 * 
 * Process is as follows:
 * - Group workouts: it groups CSV rows by workout title, start time, and end time. This is how we identify unique workouts.
 * - Group exercises: within each workout, it groups rows by exercise title and contiguous set index. Specifically, it ensures that sets with the same exercise title
 * and contiguous set indices are grouped together as a single exercise. This is relevant when the user has the same exercise more than one time in the same workout.
 * - Group sets: within each exercise, it collects all the sets (rows) associated with that exercise.
 * 
 * Notes:
 * - This function is not responsible for any kind of validation or parsing. It assumes that it receives already validated and parsed CSV data.
 * - It returns workouts in reverse order to maintain chronological order when inserting into the database, as the last workout in the CSV should be the first inserted.
 * @param csvData
 * @param exerciseIdMap 
 * @returns A NormalizedImport object containing the structured workouts, exercises, and sets.
 */
export default function normalizeCsvData(csvData: ParsedCsvSet[], exerciseIdMap: Record<string, number>): NormalizedImport {
  // Group workouts
  const workoutMap: Record<string, NormalizedWorkout> = {};

  for (const row of csvData) {

    const workoutKey = JSON.stringify([
      row.title,
      row.startTime,
      row.endTime,
    ]);

    if (!workoutMap[workoutKey]) {
      workoutMap[workoutKey] = {
        title: row.title,
        startTime: row.startTime,
        endTime: row.endTime,
        description: row.description,
        exercises: [],
      };
    }
  }

  // Group exercises and sets within each workout
  for (const workout of Object.values(workoutMap)) {

    const workoutRows = csvData.filter((row) => // THIS FILTER IS SOOO COMPUTATIONALLY EXPENSIVE. //FIX
      row.title === workout.title &&
      row.startTime === workout.startTime &&
      row.endTime === workout.endTime
    );

    let currentExercise: NormalizedWorkoutExercise | undefined;
    let previousExerciseTitle: string | undefined;
    let previousSetIndex: number | undefined;

    let position = 0;

    for (const set of workoutRows) {

      // This var determines whether the current row is a continuation of the previous exercise or a new one.
      const isSameExercise =
        currentExercise !== undefined &&
        set.exerciseTitle === previousExerciseTitle &&
        previousSetIndex !== undefined &&
        set.setIndex === previousSetIndex + 1;

      // If the current row is not a continuation of the previous exercise, we create a new exercise entry.
      if (!isSameExercise) {

        if (!exerciseIdMap[set.exerciseTitle]) {
          throw new Error(`Unexpected error: exercise title "${set.exerciseTitle}" not found in exerciseIdMap. Please ensure that all exercise titles in the CSV are mapped to valid exercise IDs.`);
        }

        // Cast supersetId to number. Catch the eventual error. Does not convert null types.
        const supersetId =
          set.supersetId != null
            ? (() => {
              const n = Number(set.supersetId);
              if (Number.isNaN(n)) throw new Error("Invalid supersetId");
              return n;
            })()
            : undefined;

        currentExercise = {
          exerciseId: exerciseIdMap[set.exerciseTitle],
          positionWithinWorkout: position,
          sourceTitle: set.exerciseTitle,
          exerciseNotes: set.exerciseNotes,
          supersetId: supersetId,
          sets: [],
        };

        // Increment position for the next exercise. so that we can keep 0 indexing
        position++;

        workout.exercises.push(currentExercise);
      }

      // Add the current set . We do it for every set, as it has to be represented, regardless of whether it is a continuation of the previous exercise or not.
      if (!currentExercise) {
        throw new Error(`Unexpected error: currentExercise is undefined while processing set with exerciseTitle: ${set.exerciseTitle} and setIndex: ${set.setIndex}`);
      }

      currentExercise.sets.push({
        setIndex: set.setIndex,
        setType: set.setType,
        weightKg: set.weightKg,
        reps: set.reps,
        distanceKm: set.distanceKm,
        durationSeconds: set.durationSeconds,
        rpe: set.rpe,
      });


      // Store set information for next iteration.
      previousExerciseTitle = set.exerciseTitle;
      previousSetIndex = set.setIndex;
    }
  }

  // 
  return {
    workouts: Object.values(workoutMap).reverse(), // Reverse to keep the chronological order of workouts. last is first and therefore first inserted in dB.
  };
}
