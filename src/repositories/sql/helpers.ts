// Helper functions and utilities for SQL query building and domain calculations.

/**
 * Generates comma-separated SQL positional parameter placeholders.
 *
 * @param count - Number of placeholders to generate.
 * @param startAt - 1-based index of the first placeholder. Default `1`.
 * @returns Formatted placeholders string (e.g. `"$1, $2, $3"`). Returns empty string if count <= 0.
 *
 * @example
 * placeholders(3, 1) // "$1, $2, $3"
 * placeholders(2, 4) // "$4, $5"
 */
export function placeholders(count: number, startAt: number = 1): string {
    if (count <= 0) return '';
    return Array.from({ length: count }, (_, i) => `$${startAt + i}`).join(', ');
}

/**
 * Returns an SQL filter clause to exclude warm-up sets when `countWarmups` is false.
 *
 * @param countWarmups - Whether warm-up sets should be included in analysis.
 * @param tableAlias - Alias for the `sets` table. Default `'s'`.
 * @returns Filter clause (e.g. `"AND s.set_type != 'warmup'"`) or empty string.
 */
export function warmupFilter(countWarmups: boolean = true, tableAlias: string = 's'): string {
    if (countWarmups) return '';
    const prefix = tableAlias ? `${tableAlias}.` : '';
    return `AND ${prefix}set_type != 'warmup'`;
}

/**
 * Calculates the next day's date string in `YYYY-MM-DD` format given an ISO date string.
 * Used for inclusive-start / exclusive-end daily date filtering.
 *
 * @param dateStr - Base date string.
 * @returns Next calendar day formatted as `YYYY-MM-DD`.
 */
export function calculateNextDate(dateStr: string): string {
    return new Date(new Date(dateStr).getTime() + 24 * 60 * 60 * 1000)
        .toISOString()
        .split('T')[0];
}

// ─────────────────────────────────────────────────────────────────────
// Estimated 1-Rep Max (e1RM) Calculations
// Refer to pr-rules.md for the mathematical specifications
// ─────────────────────────────────────────────────────────────────────

/**
 * Computes estimated 1RM using the Epley formula:
 * `weight × (1 + reps / 30)`
 */
export function e1rmEpley(weightKg: number, reps: number): number {
    return weightKg * (1 + reps / 30);
}

/**
 * Computes estimated 1RM using the Brzycki formula:
 * `weight × 36 / (37 - reps)`
 */
export function e1rmBrzycki(weightKg: number, reps: number): number {
    return (weightKg * 36) / (37 - reps);
}

/**
 * Computes estimated 1RM using the Lombardi formula:
 * `weight × reps^0.1`
 */
export function e1rmLombardi(weightKg: number, reps: number): number {
    return weightKg * Math.pow(reps, 0.1);
}

/**
 * Computes estimated 1RM adjusted for RPE:
 * `RIR = 10 - RPE`
 * `e1RM = weight × (1 + (reps + RIR) / 30)`
 */
export function e1rmRpe(weightKg: number, reps: number, rpe: number): number {
    const rir = 10 - rpe;
    return weightKg * (1 + (reps + rir) / 30);
}
