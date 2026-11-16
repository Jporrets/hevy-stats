//
import { z } from "zod";
import SetCsvRow from "./csvRowSchema";

const setTypeSchema = z.enum([
  'normal',
  'warmup',
  'dropset',
  'failure',
  'other',
]);

// This schema reflects what is expected to find inside csv file exactly
const parsedCsvSchema = z.object({
  title: z.string().min(1),

  startTime: z.string().min(1),
  endTime: z.string().min(1),

  exerciseTitle: z.string().min(1),

  setIndex: z.number().int().nonnegative(),

  setType: setTypeSchema,

  description: z.string().optional(),
  supersetId: z.string().optional(),
  exerciseNotes: z.string().optional(),

  weightKg: z.number().nonnegative().optional(),
  reps: z.number().int().optional(),
  distanceKm: z.number().optional(),
  durationSeconds: z.number().int().optional(),
  rpe: z.number().optional(),
});
export type ParsedCsvSet = z.infer<typeof parsedCsvSchema>; // We infer a typescript type based on that schema

export default function validateRow(row: SetCsvRow): ParsedCsvSet {
  const transformed = {
    title: row.title,

    startTime: parseItalianDateTime(row.start_time),
    endTime: parseItalianDateTime(row.end_time),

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

  return parsedCsvSchema.parse(transformed);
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

export function parseItalianDateTime(value: string): string {
  // Example input: // "29 mag 2026, 17:46"
  // Example output: "2026-05-29 17:46:00"
  const IT_MONTHS: Record<string, string> = {
    gen: "01",
    feb: "02",
    mar: "03",
    apr: "04",
    mag: "05",
    giu: "06",
    lug: "07",
    ago: "08",
    set: "09",
    ott: "10",
    nov: "11",
    dic: "12",
  };
  const match = value.trim().match(
    /(\d{1,2})\s+([a-zà]+)\s+(\d{4}),\s+(\d{2}):(\d{2})/i
  );

  if (!match) throw new Error(`Invalid dateTime: ${value}`);

  const [, day, monthRaw, year, hour, minute] = match;

  const month = IT_MONTHS[monthRaw.toLowerCase().slice(0, 3)];
  if (!month) throw new Error(`Invalid dateTime: ${value}`);

  return `${year}-${month}-${day.padStart(2, "0")} ${hour}:${minute}:00`;
}
