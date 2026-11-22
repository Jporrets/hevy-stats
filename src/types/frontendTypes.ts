// This file holds common types in fronted components.
// It differs from dbTypes.ts as it holds possibly enriched versions of those types.

//
import { EquipmentType, Exercise, ExerciseType } from "./dbTypes"

export type ExerciseWithCurrentAlias = Exercise & {
    currentAlias?: string
}

export interface EnrichedExercises {
    id: number,
    name: string,
    currentAlias?: string,
    exerciseType: ExerciseType,
    equipment?: EquipmentType,
    hundredPercentBodyweightExercise?: number,
    video?: string,
    thumbnail?: string,

    primaryMuscle: string,
    secondaryMuscles: string[]
}

export interface EnrichedWorkouts {
    id: number;
    title: string;
    startTime: string;
    endTime: string;
    description?: string;

    trainingTimeSeconds: number;
    volumeLoad: number;
    totalSets: number;
    muscleDistribution: Record<string, number>;

    workoutExercisesIds: number[];
    workoutExercisesNames: string[];
    workoutExercisesSupersetIds: (number | null)[];
    workoutExercisesTypes: ExerciseType[];
    prNumber?: number;
}

export type PrType = 'weight' | 'volume' | 'reps';
