// This file defines the WorkoutSet type, which represents a single set of an exercise in a workout to insert in the dB from csv.
// In fact, it rapresents the middleground between csv and dB.
// Required fields include title, startTime, endTime, exerciseTitle, setIndex, setType and referenceExerciseId.

// If you were to add more fields to the CSV, you would need to update this type, the csvRow interface, and the validation logic in csvValidationService.ts accordingly.
// And most importantly, zod's workoutSetSchema to ensure the new fields are properly validated.

export type SetType = 'normal' | 'warmup' | 'dropset' | 'failure' | 'other';

export default interface WorkoutSet {
    title: string;
    startTime: string;
    endTime: string;

    exerciseTitle: string;
    referenceExerciseId: number;
    setIndex: number;
    setType: SetType;

    description?: string;
    supersetId?: string;
    exerciseNotes?: string;

    weightKg?: number;
    reps?: number;
    distanceKm?: number;
    durationSeconds?: number;
    rpe?: number;
}
