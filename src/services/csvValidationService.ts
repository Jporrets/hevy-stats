//
import { z } from "zod";
import WorkoutSet from "../types/workoutSet";
import csvRow from "../types/csvRowSchema";

const setTypeSchema = z.enum([
  'normal',
  'warmup',
  'dropset',
  'failure',
  'other',
]);

const workoutSetSchema = z.object({
  title: z.string().min(1),

  startTime: z.string().min(1),
  endTime: z.string().min(1),

  exerciseTitle: z.string().min(1),

  setIndex: z.number().int().nonnegative(),

  setType: setTypeSchema,

  description: z.string().optional(),
  supersetId: z.string().optional(),
  exerciseNotes: z.string().optional(),

  weightKg: z.number().optional(),
  reps: z.number().int().optional(),
  distanceKm: z.number().optional(),
  durationSeconds: z.number().int().optional(),
  rpe: z.number().optional(),
});

export default function validateRow(row: csvRow): WorkoutSet {
  const transformed = {
    title: row.title,

    startTime: row.start_time,
    endTime: row.end_time,

    exerciseTitle: row.exercise_title,

    setIndex: requiredNumber(row.set_index),

    setType: row.set_type,

    description: optionalString(row.description),
    supersetId: optionalString(row.superset_id),
    exerciseNotes: optionalString(row.exercise_notes),

    weightKg: optionalNumber(row.weight_kg),
    reps: optionalNumber(row.reps),
    distanceKm: optionalNumber(row.distance_km),
    durationSeconds: optionalNumber(row.duration_seconds),
    rpe: optionalNumber(row.rpe),
  };

  return workoutSetSchema.parse(transformed);
}

function optionalString(value?: string): string | undefined {
  if (value == null || value.trim() === '') {
    return undefined;
  }

  return value.trim();
}

function optionalNumber(value?: string): number | undefined {
  if (value == null || value.trim() === '') {
    return undefined;
  }

  const num = Number(value);

  return Number.isFinite(num) ? num : undefined;
}

function requiredNumber(value: string): number {
  const num = Number(value);

  if (!Number.isFinite(num)) {
    throw new Error(`Invalid number: ${value}`);
  }

  return num;
}
