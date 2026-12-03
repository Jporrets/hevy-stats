// This file is responsible for format functions.
import { EquipmentType, ExerciseType } from "../types/dbTypes";

export function formatKg(value: number | null | undefined) {
    if (value == null) return '—';

    return `${new Intl.NumberFormat('it-IT', {
        maximumFractionDigits: 1,
    }).format(value)} kg`;
}

export function formatReps(value: number | null | undefined, maximumFractionDigits = 1) {
    if (value == null || !Number.isFinite(value)) return '—';
    return `${formatNumber(value, maximumFractionDigits)} reps`;
}

export function formatNumber(value: number | null | undefined, maximumFractionDigits = 1): string {
    if (value == null || !Number.isFinite(value)) return '—';

    return new Intl.NumberFormat('it-IT', { maximumFractionDigits }).format(value);
}

export function formatVolume(value: number | null | undefined): string {
    if (value == null || !Number.isFinite(value)) return '—';
    return value >= 1000 ? `${formatNumber(value / 1000, 1)}k` : formatNumber(value, 0);
}

export function formatDurationSeconds(value: number | null | undefined): string {
    if (value == null || !Number.isFinite(value)) return '—';
    return formatNumber(Math.round(value / 60), 0);
}

export function formatDurationFromSeconds(value: number | null | undefined): string {
    if (value == null || !Number.isFinite(value)) return '—';
    const totalMinutes = Math.round(Math.max(0, value) / 60);
    const hours = Math.floor(totalMinutes / 60);
    const minutes = totalMinutes % 60;
    if (hours === 0) return `${minutes} min`;
    if (minutes === 0) return `${hours} h`;
    return `${hours} h ${minutes} min`;
}

export function formatDistance(distanceKm: number | null | undefined): string {
    if (distanceKm == null || !Number.isFinite(distanceKm)) return '—';
    if (distanceKm < 1) {
        return `${Math.round(distanceKm * 1000)} m`;
    }
    return `${new Intl.NumberFormat('it-IT', { maximumFractionDigits: 2 }).format(distanceKm)} km`;
}

export const ALL_EQUIPMENT_TYPES: EquipmentType[] = [
    'barbell', 'dumbbell', 'kettlebell', 'machine',
    'none', 'other', 'plate', 'resistance_band', 'suspension', 'cable',
];

export type EquipmentOption = { label: string; value: EquipmentType };

export const equipmentOptions: EquipmentOption[] = ALL_EQUIPMENT_TYPES.map((value) => ({
    label: formatEquipment(value),
    value,
}));

export function formatEquipment(equipment: EquipmentType | null | undefined): string {
    if (!equipment) return '—';
    switch (equipment) {
        case 'barbell':
            return 'Bilanciere';
        case 'none':
            return 'Nessuno';
        case 'cable':
            return 'Cavi';
        case 'dumbbell':
            return 'Manubri';
        case 'kettlebell':
            return 'Kettlebell';
        case 'machine':
            return 'Macchina';
        case 'other':
            return 'Altro';
        case 'plate':
            return 'Disco';
        case 'resistance_band':
            return 'Elastico';
        case 'suspension':
            return 'Sospensione';
        default:
            return equipment;
    }
}

export const ALL_EXERCISE_TYPES: ExerciseType[] = [
    'weight_reps', 'bodyweight_reps', 'bodyweight_assisted_reps',
    'distance_duration', 'duration', 'reps_only',
    'short_distance_weight', 'steps_duration', 'floors_duration',
];

export type ExerciseTypeOption = { label: string; value: ExerciseType };

export const exerciseTypeOptions: ExerciseTypeOption[] = ALL_EXERCISE_TYPES.map((value) => ({
    label: formatExerciseType(value),
    value,
}));

export function formatExerciseType(exerciseType: ExerciseType | null | undefined): string {
    if (!exerciseType) return '—';
    switch (exerciseType) {
        case 'weight_reps':
            return 'Peso e Ripetizioni';
        case 'bodyweight_reps':
            return 'Corpo libero e Ripetizioni';
        case 'bodyweight_assisted_reps':
            return 'Corpo libero assistito';
        case 'distance_duration':
            return 'Distanza e Durata';
        case 'duration':
            return 'Durata';
        case 'reps_only':
            return 'Solo Ripetizioni';
        case 'short_distance_weight':
            return 'Distanza breve e Peso';
        case 'steps_duration':
            return 'Passi e Durata';
        case 'floors_duration':
            return 'Piani e Durata';
        default:
            return exerciseType;
    }
}

export function formatItalianDateShort(dateString: string): string {
    const [date] = dateString.split(" ");
    const [year, month, day] = date.split("-").map(Number);

    return new Intl.DateTimeFormat("it-IT", {
        day: "numeric",
        month: "short",
        year: "2-digit",
    }).format(new Date(year, month - 1, day));
}

export function formatItalianDateLong(dateString: string): string {
    const [date] = dateString.split(" ");
    const [year, month, day] = date.split("-").map(Number);

    return new Intl.DateTimeFormat("it-IT", {
        day: "numeric",
        month: "long",
        year: "numeric",
    }).format(new Date(year, month - 1, day));
}

export function formatItalianTimeRange(start: string, end: string): string {
    const formatTime = (dateTime: string) => dateTime.slice(11, 16);

    return `${formatTime(start)}–${formatTime(end)}`;
} // 11.30-12.40

export function formatDuration(start: string, end: string): string {
    const parse = (value: string) => {
        const [date, time] = value.split(" ");
        const [y, m, d] = date.split("-").map(Number);
        const [h, min, s] = time.split(":").map(Number);
        return new Date(y, m - 1, d, h, min, s);
    };

    const diffMs = parse(end).getTime() - parse(start).getTime();
    const totalMinutes = Math.round(diffMs / 60000);

    const hours = Math.floor(totalMinutes / 60);
    const minutes = totalMinutes % 60;

    if (hours === 0) return `${minutes} min`;
    if (minutes === 0) return `${hours} h`;

    return `${hours} h ${minutes} min`;
} // 2 h 30 m

export function toSqlDateTime(date: Date): string {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
}

export function toIsoDate(date: Date): string {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}`;
}

export function formatItalianDateRange(start: Date, end: Date): string {
    return `${start.toLocaleDateString('it-IT')} – ${end.toLocaleDateString('it-IT')}`;
}

export type DeltaType = 'up' | 'down' | 'same' | 'new';

export function formatPercentageDelta(
    current: number,
    previous: number | null,
    options: { withArrow?: boolean; zeroLabel?: string } = {},
): { type: DeltaType; label: string } {
    const { withArrow = false, zeroLabel = '—' } = options;

    if (previous === null) {
        return { type: 'same', label: zeroLabel };
    }
    if (previous === 0 && current > 0) {
        return { type: 'new', label: 'Nuovo' };
    }
    if (previous === 0) {
        return { type: 'same', label: zeroLabel };
    }

    const pct = ((current - previous) / previous) * 100;
    const rounded = Number(pct.toFixed(1));

    if (rounded > 0) {
        const prefix = withArrow ? '↑ +' : '+';
        return { type: 'up', label: `${prefix}${formatNumber(rounded, 1)}%` };
    }
    if (rounded < 0) {
        const prefix = withArrow ? '↓ ' : '';
        return { type: 'down', label: `${prefix}${formatNumber(rounded, 1)}%` };
    }

    return { type: 'same', label: zeroLabel };
}
