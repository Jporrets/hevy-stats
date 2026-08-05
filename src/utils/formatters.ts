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
