-- SQLite indexes for workout and training analytics.
--
-- Design goals
-- ------------
-- 1. Support the filters, joins, and ordering used by the current repositories.
-- 2. Keep the write cost reasonable, especially on `sets`, the table expected
--    to contain the most rows.
-- 3. Avoid indexes already created implicitly by PRIMARY KEY and UNIQUE
--    constraints.
--
-- Timestamp assumption
-- --------------------
-- `workouts.start_time`, `workouts.end_time`, and `body_measurements.date` are
-- stored as consistently formatted, lexicographically sortable timestamps
-- (for example: `YYYY-MM-DD HH:mm:ss`). The chronological indexes below rely
-- on that invariant. Do not mix timestamp formats or timezone encodings.
--
-- Indexes SQLite already creates for this schema
-- ------------------------------------------------
-- Do NOT recreate these with shorter standalone indexes:
--
-- * exercise_muscles(exercise_id, muscle_id)
--     Created by PRIMARY KEY (exercise_id, muscle_id).
-- * workout_exercises(workout_id, position_within_workout)
--     Created by UNIQUE (workout_id, position_within_workout).
-- * sets(workout_exercise_id, set_index)
--     Created by UNIQUE (workout_exercise_id, set_index).
-- * body_measurements(date)
--     Created by UNIQUE (date).
--
-- Because SQLite can use the leftmost prefix of a composite index, the
-- automatic indexes above already support:
--
-- * all exercise occurrences belonging to a workout;
-- * all sets belonging to one workout exercise, in set order;
-- * exercise-to-muscle lookup by exercise_id;
-- * ordinary lookup of a body measurement by date.

-- Remove indexes from the earlier migration that are either redundant or are
-- superseded by the more useful composite indexes below. These statements are
-- harmless on a fresh database because of IF EXISTS.
DROP INDEX IF EXISTS idx_exercise_muscles_muscle_id;
DROP INDEX IF EXISTS idx_workout_exercises_exercise_id;
DROP INDEX IF EXISTS idx_sets_workout_exercise_id;

-- ---------------------------------------------------------------------------
-- 1. Global chronological workout access
-- ---------------------------------------------------------------------------
-- Supports date-range analytics and chronological scans such as:
--
--   WHERE start_time >= ? AND start_time < ?
--   ORDER BY start_time
--
-- Used by generic period statistics, volume analysis, muscle exposure,
-- workout interval statistics, and PR cutoff queries.
CREATE INDEX IF NOT EXISTS idx_workouts_start_time
ON workouts(start_time);

-- ---------------------------------------------------------------------------
-- 2. Routine history ordered or filtered by workout start time
-- ---------------------------------------------------------------------------
-- Supports routine queries whose first condition is title equality and which
-- then filter, aggregate, or order by start_time:
--
--   WHERE title = ?
--   WHERE title = ? AND start_time >= ? AND start_time < ?
--   ORDER BY start_time
--   MAX(start_time)
--
-- This is intentionally separate from idx_workouts_start_time. An index whose
-- first column is `title` cannot efficiently serve a start_time-only range,
-- and the start_time-only index cannot efficiently isolate one title.
CREATE INDEX IF NOT EXISTS idx_workouts_title_start_time
ON workouts(title, start_time);

-- ---------------------------------------------------------------------------
-- 3. Most recent completed occurrence of a routine
-- ---------------------------------------------------------------------------
-- Supports the existing query:
--
--   WHERE title = ?
--   ORDER BY end_time DESC
--   LIMIT 1
--
-- Keep this index only while routineLastTrained orders by end_time. If that
-- query is changed to define "latest" by start_time, this index can be removed
-- and idx_workouts_title_start_time will be sufficient.
CREATE INDEX IF NOT EXISTS idx_workouts_title_end_time
ON workouts(title, end_time DESC);

-- ---------------------------------------------------------------------------
-- 4. Exercise-specific history and progression
-- ---------------------------------------------------------------------------
-- Supports finding all occurrences of one exercise and then joining them to
-- their workouts for e1RM, best-set, PR, and exercise-volume analysis:
--
--   WHERE workout_exercises.exercise_id = ?
--   JOIN workouts ON workouts.id = workout_exercises.workout_id
--
-- `workout_id` makes the index useful as a covering join path for the current
-- history queries. It also accelerates the child-row lookup SQLite performs
-- when an exercise is deleted or its id is updated under the foreign key.
CREATE INDEX IF NOT EXISTS idx_workout_exercises_exercise_workout
ON workout_exercises(exercise_id, workout_id);

-- ---------------------------------------------------------------------------
-- 5. Muscle-specific analysis and reverse foreign-key lookup
-- ---------------------------------------------------------------------------
-- The primary key begins with exercise_id, so it does not efficiently answer
-- "which exercises train this muscle?". This reverse index supports:
--
--   WHERE muscle_id = ?
--   WHERE muscle_id = ? AND role = 'primary'
--
-- Including role and exercise_id makes it covering for the current muscle
-- exposure/frequency joins and also accelerates ON DELETE CASCADE from muscles.
CREATE INDEX IF NOT EXISTS idx_exercise_muscles_muscle_role_exercise
ON exercise_muscles(muscle_id, role, exercise_id);

-- ---------------------------------------------------------------------------
-- 6. Bodyweight lookup as of a workout date
-- ---------------------------------------------------------------------------
-- Current volume queries repeatedly execute the equivalent of:
--
--   WHERE weight_kg IS NOT NULL AND date <= ?
--   ORDER BY date DESC
--   LIMIT 1
--
-- This partial covering index stores only rows that can satisfy the lookup and
-- includes weight_kg so SQLite can return the value directly from the index.
-- It complements, rather than replaces, the UNIQUE(date) index.
CREATE INDEX IF NOT EXISTS idx_body_measurements_weight_asof
ON body_measurements(date DESC, weight_kg)
WHERE weight_kg IS NOT NULL;

-- ---------------------------------------------------------------------------
-- Preferred alias uniqueness per exercise
-- ---------------------------------------------------------------------------
-- Each exercise may keep multiple historical aliases for import compatibility,
-- but only one alias should be considered the preferred translation shown in
-- the UI at any given time.
--
-- This partial unique index enforces that invariant without restricting the
-- number of non-preferred aliases associated with the same exercise.
--
-- In practice, rows with is_preferred = 0 may coexist freely, while attempting
-- to assign a second preferred alias to the same exercise will fail.
CREATE UNIQUE INDEX IF NOT EXISTS idx_exercise_aliases_one_current
ON exercise_aliases(exercise_id)
WHERE is_current = 1;

-- ---------------------------------------------------------------------------
-- Deliberately omitted indexes
-- ---------------------------------------------------------------------------
-- * sets(workout_exercise_id)
--     Redundant with UNIQUE (workout_exercise_id, set_index).
--
-- * standalone indexes on set_type, role, equipment, or rpe
--     These values have low cardinality and are not used alone to locate a
--     small subset of rows in the supplied queries.
--
-- * indexes on computed volume (weight_kg * reps)
--     The current PR queries rank values across exercise occurrences joined
--     through workout_exercises. A broad expression index on sets would add
--     substantial write/storage cost and would not remove all window-function
--     sorting. Add a targeted partial/expression index only after profiling a
--     populated production database with EXPLAIN QUERY PLAN.
--
-- * expression indexes for strftime(day/hour)
--     The routine heatmap first narrows rows by title. The title/start-time
--     index limits that scan, while an additional expression index would be
--     useful only if the exact same expressions became common filter/order
--     predicates across all workouts.

-- Refresh planner statistics when useful. On modern SQLite versions this is
-- inexpensive when no analysis is needed and is preferred over unconditional
-- full ANALYZE runs.
PRAGMA optimize;
