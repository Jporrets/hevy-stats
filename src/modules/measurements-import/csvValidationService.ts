//
import { z } from "zod";
import BodyMeasurementRow from "./csvRowSchema";

const parsedCsvMeasurement = z.object({
    date: z.string().min(1),

    weightKg: z.number().optional(),
    fatPercent: z.number().optional(),

    neckCm: z.number().optional(),
    shoulderCm: z.number().optional(),
    chestCm: z.number().optional(),

    leftBicepCm: z.number().optional(),
    rightBicepCm: z.number().optional(),

    leftForearmCm: z.number().optional(),
    rightForearmCm: z.number().optional(),

    abdomenCm: z.number().optional(),
    waistCm: z.number().optional(),
    hipsCm: z.number().optional(),

    leftThighCm: z.number().optional(),
    rightThighCm: z.number().optional(),

    leftCalfCm: z.number().optional(),
    rightCalfCm: z.number().optional(),
}).refine(
    (row) =>
        row.weightKg !== undefined ||
        row.fatPercent !== undefined ||
        row.neckCm !== undefined ||
        row.shoulderCm !== undefined ||
        row.chestCm !== undefined ||
        row.leftBicepCm !== undefined ||
        row.rightBicepCm !== undefined ||
        row.leftForearmCm !== undefined ||
        row.rightForearmCm !== undefined ||
        row.abdomenCm !== undefined ||
        row.waistCm !== undefined ||
        row.hipsCm !== undefined ||
        row.leftThighCm !== undefined ||
        row.rightThighCm !== undefined ||
        row.leftCalfCm !== undefined ||
        row.rightCalfCm !== undefined,
    { message: "At least one body measurement is required." },
)

export type parsedCsvMeasurement = z.infer<typeof parsedCsvMeasurement>; // We infer a typescript type based on that schema

export default function validateRow(row: BodyMeasurementRow): parsedCsvMeasurement {
    const transformed = {
        date: parseItalianDateTime(row.date),

        weightKg: optionalNumber(row.weight_kg),
        fatPercent: optionalNumber(row.fat_percent),

        neckCm: optionalNumber(row.neck_cm),
        shoulderCm: optionalNumber(row.shoulder_cm),
        chestCm: optionalNumber(row.chest_cm),

        leftBicepCm: optionalNumber(row.left_bicep_cm),
        rightBicepCm: optionalNumber(row.right_bicep_cm),

        leftForearmCm: optionalNumber(row.left_forearm_cm),
        rightForearmCm: optionalNumber(row.right_forearm_cm),

        abdomenCm: optionalNumber(row.abdomen_cm),
        waistCm: optionalNumber(row.waist_cm),
        hipsCm: optionalNumber(row.hips_cm),

        leftThighCm: optionalNumber(row.left_thigh_cm),
        rightThighCm: optionalNumber(row.right_thigh_cm),

        leftCalfCm: optionalNumber(row.left_calf_cm),
        rightCalfCm: optionalNumber(row.right_calf_cm),
    };

    return parsedCsvMeasurement.parse(transformed);
}

function optionalNumber(value?: string): number | undefined {
    if (value == null || value.trim() === '') {
        return undefined;
    }

    const num = Number(value);

    return Number.isFinite(num) ? num : undefined;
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
