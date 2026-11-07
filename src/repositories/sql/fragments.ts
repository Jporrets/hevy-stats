// Shared SQL fragments for the repository layer.
// Each fragment is a single source of truth for a reusable SQL pattern.
// See volume-rules.md and pr-rules.md for the rules they implement.

// ─────────────────────────────────────────────────────────────────────
// Volume Load
// ─────────────────────────────────────────────────────────────────────

/**
 * Returns the correlated subquery that resolves the most recent
 * bodyweight measurement recorded on or before a given workout time.
 *
 * @param workoutTimeRef - Full column reference to the workout's start
 *   time (e.g. `w.start_time`, `sw.start_time`).
 */
function bodyweightLookup(workoutTimeRef: string): string {
    return `COALESCE(
                            (
                                SELECT bm.weight_kg
                                FROM body_measurements bm
                                WHERE bm.weight_kg IS NOT NULL
                                  AND bm.date <= ${workoutTimeRef}
                                ORDER BY bm.date DESC
                                LIMIT 1
                            ),
                            0
                        )`;
}

/**
 * Returns the SQL `CASE` expression that computes the volume load for
 * a single set, implementing every branch defined in `volume-rules.md`.
 *
 * The expression evaluates to a numeric value — callers typically wrap
 * it in `SUM(...)` and/or `COALESCE(..., 0)` as needed.
 *
 * ### Required table aliases in scope
 *
 * | Default alias | Resolved table         | Override via      |
 * |---------------|------------------------|-------------------|
 * | `e`           | `exercises`            | `refs.exercise`   |
 * | `s`           | `sets`                 | `refs.set`        |
 * | `w.start_time`| `workouts.start_time`  | `refs.workoutTime`|
 *
 * Pass an **empty string** (`''`) for `exercise` / `set` when columns
 * are already in scope without a table prefix (e.g. from a flattened CTE).
 *
 * @param refs - Optional column-reference overrides.
 *
 * @example
 * // Default — most repositories
 * `SUM(${volumeLoadCase()}) AS total_volume`
 *
 * @example
 * // Enriched workouts query (different workout alias)
 * `SUM(${volumeLoadCase({ workoutTime: 'sw.start_time' })})`
 *
 * @example
 * // Flattened CTE with no table prefixes
 * `SUM(${volumeLoadCase({ exercise: '', set: '', workoutTime: 'start_time' })})`
 */
export function volumeLoadCase(refs: {
    /** Table alias for the `exercises` table. Default `'e'`. Use `''` for no prefix. */
    exercise?: string;
    /** Table alias for the `sets` table. Default `'s'`. Use `''` for no prefix. */
    set?: string;
    /** Full column reference for the workout start time. Default `'w.start_time'`. */
    workoutTime?: string;
} = {}): string {
    const eAlias = refs.exercise !== undefined ? refs.exercise : 'e';
    const sAlias = refs.set !== undefined ? refs.set : 's';
    const ep = eAlias ? `${eAlias}.` : '';
    const sp = sAlias ? `${sAlias}.` : '';
    const wt = refs.workoutTime ?? 'w.start_time';

    const bw = bodyweightLookup(wt);

    return `CASE
                    -- Standard weighted volume
                    WHEN ${ep}exercise_type = 'weight_reps'
                        AND ${sp}weight_kg IS NOT NULL THEN
                        ${sp}weight_kg * ${sp}reps

                    -- Short distance weight volume
                    WHEN ${ep}exercise_type = 'short_distance_weight'
                        AND ${sp}weight_kg IS NOT NULL
                        AND ${sp}distance_km IS NOT NULL THEN
                        ${sp}weight_kg * (${sp}distance_km * 1000)

                    -- Bodyweight reps volume
                    WHEN ${ep}exercise_type = 'bodyweight_reps'
                        AND ${sp}reps IS NOT NULL THEN
                        MAX(
                            CASE
                                WHEN ${ep}hundred_percent_bodyweight_exercise = 1 THEN
                                    ${bw} + COALESCE(${sp}weight_kg, 0)
                                ELSE
                                    COALESCE(${sp}weight_kg, 0)
                            END,
                            0
                        ) * ${sp}reps

                    -- Reps only volume
                    WHEN ${ep}exercise_type = 'reps_only'
                        AND ${ep}hundred_percent_bodyweight_exercise = 1
                        AND ${sp}reps IS NOT NULL THEN
                        ${bw} * ${sp}reps

                    -- Assisted-bodyweight volume
                    WHEN ${ep}exercise_type = 'bodyweight_assisted_reps'
                        AND ${sp}reps IS NOT NULL THEN
                        MAX(
                            ${bw} - COALESCE(${sp}weight_kg, 0),
                            0
                        ) * ${sp}reps

                    ELSE
                        0
                END`;
}

// ─────────────────────────────────────────────────────────────────────
// Resolved Aliases & Display Names
// ─────────────────────────────────────────────────────────────────────

/**
 * CTE that resolves the current display alias for every exercise.
 *
 * The CTE selects the alias marked `is_current = 1`; when no current
 * alias exists it falls back to the earliest inserted row.
 *
 * **Usage** — include as a CTE (with or without other CTEs):
 *
 * ```sql
 * WITH ${RESOLVED_ALIASES_CTE}
 * SELECT ... FROM exercises e LEFT JOIN resolved_aliases ra ON ra.exercise_id = e.id
 * ```
 *
 * Exposes columns: `exercise_id`, `alias`.
 */
export const RESOLVED_ALIASES_CTE = `resolved_aliases AS (
        SELECT exercise_id, alias
        FROM (
            SELECT
                exercise_id,
                alias,
                ROW_NUMBER() OVER (
                    PARTITION BY exercise_id
                    ORDER BY is_current DESC, id ASC
                ) AS alias_rank
            FROM exercise_aliases
        )
        WHERE alias_rank = 1
    )`;

/**
 * Returns the SQL expression to display an exercise's name, preferring
 * its non-empty alias and falling back to its canonical name.
 *
 * @param aliasTable - Table alias for `resolved_aliases` CTE. Default `'ra'`.
 * @param exerciseTable - Table alias for `exercises` table. Default `'e'`.
 */
export function exerciseDisplayName(aliasTable: string = 'ra', exerciseTable: string = 'e'): string {
    return `COALESCE(NULLIF(TRIM(${aliasTable}.alias), ''), ${exerciseTable}.name)`;
}

// ─────────────────────────────────────────────────────────────────────
// Personal Records
// ─────────────────────────────────────────────────────────────────────

/**
 * CTE that categorises every row of `eligible_sets` into its PR type,
 * implementing the rules in `pr-rules.md`.
 *
 * **Prerequisite** — the query must define an `eligible_sets` CTE
 * exposing at least:
 * `exercise_id`, `exercise_type`, `weight_kg`, `reps`, `volume`,
 * `achieved_at`, `workout_id`, `position_within_workout`,
 * `internal_set_id`.
 *
 * **Produces columns**: `exercise_id`, `pr_type`, `pr_value`,
 * `achieved_at`, `workout_id`, `position_within_workout`,
 * `internal_set_id`.
 *
 * PR types by exercise catalogue:
 * - `weight_reps`  → `weight` (max weight_kg) and `volume` (weight × reps).
 * - `bodyweight_reps` / `reps_only` → `reps` (max reps).
 */
export const PR_CANDIDATES_CTE = `pr_candidates AS (
            -- Weight PRs
            SELECT
                exercise_id,
                'weight' AS pr_type,
                weight_kg AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Volume PRs
            SELECT
                exercise_id,
                'volume' AS pr_type,
                volume AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type = 'weight_reps'
                AND weight_kg IS NOT NULL
                AND weight_kg > 0

            UNION ALL

            -- Repetition PRs
            SELECT
                exercise_id,
                'reps' AS pr_type,
                reps AS pr_value,
                achieved_at,
                workout_id,
                position_within_workout,
                internal_set_id
            FROM eligible_sets
            WHERE
                exercise_type IN ('bodyweight_reps', 'reps_only')
        )`;

/**
 * Deterministic PR type order expression for `ORDER BY` clauses:
 * 1. weight
 * 2. volume
 * 3. reps
 *
 * @param prTypeCol - Column name or reference for `pr_type`. Default `'pr_type'`.
 */
export function prTypeOrderCase(prTypeCol: string = 'pr_type'): string {
    return `CASE ${prTypeCol}
                WHEN 'weight' THEN 1
                WHEN 'volume' THEN 2
                WHEN 'reps' THEN 3
            END`;
}

// ─────────────────────────────────────────────────────────────────────
// Muscle Role Weighting
// ─────────────────────────────────────────────────────────────────────

/**
 * SQL expression that maps a muscle's role to its contribution weight.
 *
 * Primary muscles receive `1.0`, secondary muscles receive `0.5`.
 *
 * Requires table alias `em` (or overridden via `alias`) pointing at
 * `exercise_muscles`.
 *
 * @param alias - Table alias for `exercise_muscles`. Default `'em'`.
 */
export function muscleRoleWeight(alias: string = 'em'): string {
    return `CASE ${alias}.role
                        WHEN 'primary' THEN 1.0
                        WHEN 'secondary' THEN 0.5
                    END`;
}

// ─────────────────────────────────────────────────────────────────────
// Interval Statistics
// ─────────────────────────────────────────────────────────────────────

/**
 * Returns a complete SQL query that computes the **average** and
 * **median** number of days between consecutive workouts matching the
 * supplied filter.
 *
 * The caller is responsible for passing matching bind-parameters.
 *
 * @param filteredWorkoutsWhere - A SQL `WHERE` clause body applied to
 *   the `workouts` table (without the `WHERE` keyword).
 *
 * @example
 * // All workouts in a date range
 * intervalStatsQuery('start_time >= $1 AND start_time < $2')
 *
 * @example
 * // Filtered by routine title + date range
 * intervalStatsQuery('title = $1 AND start_time >= $2 AND start_time < $3')
 */
export function intervalStatsQuery(filteredWorkoutsWhere: string): string {
    return `
        WITH filtered_workouts AS (
            SELECT start_time
            FROM workouts
            WHERE ${filteredWorkoutsWhere}
        ),
        gaps AS (
            SELECT
                (
                    CAST(strftime('%s', start_time) AS INTEGER) -
                    CAST(strftime('%s', LAG(start_time) OVER (ORDER BY start_time)) AS INTEGER)
                ) / 86400.0 AS days_between
            FROM filtered_workouts
        ),
        ordered AS (
            SELECT
                days_between,
                ROW_NUMBER() OVER (ORDER BY days_between) AS rn,
                COUNT(*) OVER () AS cnt
            FROM gaps
            WHERE days_between IS NOT NULL
        )
        SELECT
            (SELECT AVG(days_between) FROM ordered) AS average_days_between_workouts,
            (
                SELECT AVG(days_between)
                FROM ordered
                WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2)
            ) AS median_days_between_workouts;
    `;
}
