// This file holds common types in fronted components.
// It differs from dbTypes.ts as it holds possibly enriched versions of those types.

//
import { EquipmentType } from "./dbTypes"

export interface EnrichedExercises {
    id: number,
    name: string,
    alias?: string,
    equipment?: EquipmentType,
    video?: string,
    thumbnail?: string,

    primaryMuscle: string, // works as dB enforces muscle name to be unique.
    secondaryMuscles: string[]
}
