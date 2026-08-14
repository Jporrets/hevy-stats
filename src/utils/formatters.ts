// This file is responsible for format functions.
import { EquipmentType } from "../types/dbTypes";

export function formatKg(value: number | null | undefined) {
    if (value == null) return '—';

    return `${new Intl.NumberFormat('it-IT', {
        maximumFractionDigits: 1,
    }).format(value)} kg`;
}

export function formatReps(value: number | null | undefined) {
    if (value == null) return '—';
    return `${value} reps`;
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

export function formatEquipment(equipment: EquipmentType): string {
    switch (equipment) {
        case 'Barbell':
            return 'Bilanciere';
        case 'Bodyweight':
            return 'Corpo libero';
        case 'Cable':
            return 'Cavi';
        case 'Dumbbell':
            return 'Manubri';
        case 'Gymnastics':
            return 'Ginnastica';
        case 'Kettlebell':
            return 'Kettlebell';
        case 'Machine':
            return 'Macchina';
        case 'Other':
            return 'Altro';
        case 'Plate':
            return 'Disco';
        case 'Resistance Band':
            return 'Elastico';
        case 'Suspension':
            return 'Sospensione';
        default:
            return equipment;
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
