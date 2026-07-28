// This file defines the TypeScript interface for a row in a CSV file representing workout data.
// Each property corresponds to a column in the CSV, with some properties being optional to accommodate varying data entries.

export default interface BodyMeasurementRow {
    date: string;

    weight_kg?: string;
    fat_percent?: string;

    neck_cm?: string;
    shoulder_cm?: string;
    chest_cm?: string;

    left_bicep_cm?: string;
    right_bicep_cm?: string;

    left_forearm_cm?: string;
    right_forearm_cm?: string;

    abdomen_cm?: string;
    waist_cm?: string;
    hips_cm?: string;

    left_thigh_cm?: string;
    right_thigh_cm?: string;

    left_calf_cm?: string;
    right_calf_cm?: string;
}
