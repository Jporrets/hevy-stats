// This file defines the TypeScript interface for a row in a CSV file representing workout data.
// Each property corresponds to a column in the CSV, with some properties being optional to accommodate varying data entries.

export default interface SetCsvRow {
  title: string;
  start_time: string;
  end_time: string;
  exercise_title: string;
  set_index: string;
  set_type: string;

  description?: string;
  superset_id?: string;
  exercise_notes?: string;

  weight_kg?: string;
  reps?: string;
  distance_km?: string;
  duration_seconds?: string;
  rpe?: string;
}
