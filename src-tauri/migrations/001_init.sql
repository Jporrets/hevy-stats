-- Whenever changing this file or running migrations, remember to update the relevant types in frontend.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS "settings" (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key text not null unique,
  value text,
  metadata text
);

CREATE TABLE IF NOT EXISTS "muscles" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS "exercises" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    name TEXT NOT NULL UNIQUE,
    exercise_type TEXT NOT NULL,
    equipment TEXT NOT NULL, -- Does not accept none, that is a possible field instead
    volume_doubling_supported INTEGER DEFAULT 0, --BOOLEAN 0 = FALSE, 1 = TRUE
    hundred_percent_bodyweight_exercise INTEGER DEFAULT 0, --BOOLEAN 0 = FALSE, 1 = TRUE
    comparable_exercise INTEGER DEFAULT 0, --BOOLEAN 0 = FALSE, 1 = TRUE

    hevy_id TEXT, -- decompiled filteredCSV ID field
    category TEXT, -- This would be smth like: compound, assistance-compound, isolation. Awaits proper implementation, current values are imported from hevy source code
    video TEXT,
    thumbnail TEXT,

    CHECK ( 
        exercise_type IN (
        'bodyweight_assisted_reps',
        'bodyweight_reps',
        'distance_duration',
        'duration',
        'floors_duration',
        'reps_only',
        'short_distance_weight',
        'steps_duration',
        'weight_reps'
        )
    ),

    CHECK (
        equipment IN (
            'barbell',
            'dumbbell',
            'kettlebell',
            'machine',
            'none',
            'other',
            'plate',
            'resistance_band',
            'suspension',
            'cable' --CUSTOM
        )
    )
);

CREATE TABLE IF NOT EXISTS "exercise_aliases" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    exercise_id INTEGER NOT NULL,
    alias TEXT NOT NULL UNIQUE,

    is_current INTEGER NOT NULL DEFAULT 0       -- 0 FALSE ; 1 TRUE
        CHECK (is_current IN (0, 1)),

    FOREIGN KEY (exercise_id)
        REFERENCES exercises(id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "exercise_muscles" (
    exercise_id INTEGER NOT NULL,
    muscle_id INTEGER NOT NULL,
    role TEXT NOT NULL CHECK(role IN ('primary', 'secondary')), -- Restricts to these two types

    PRIMARY KEY (exercise_id, muscle_id),
    FOREIGN KEY (exercise_id) REFERENCES exercises (id) ON DELETE CASCADE,
    FOREIGN KEY (muscle_id) REFERENCES muscles (id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "workouts" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    
    title TEXT NOT NULL,
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,

    description TEXT, -- csv description field references the workout. look for exercise_notes for exercise-specific notes

    CHECK (end_time >= start_time)
);

CREATE TABLE IF NOT EXISTS "workout_exercises" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    workout_id INTEGER NOT NULL,
    exercise_id INTEGER NOT NULL,

    position_within_workout INTEGER NOT NULL, -- 0 indexed, so first exercise is 0 and so forth.
    source_title TEXT NOT NULL,
    exercise_notes TEXT,

    superset_id INTEGER, -- 0 indexed, so first superset is 0, second is 1, etc. NULL if not part of a superset

    FOREIGN KEY (workout_id) REFERENCES workouts(id) ON DELETE CASCADE, -- insertCsvData func relies on DELETE CASCADE
    FOREIGN KEY (exercise_id) REFERENCES exercises(id) ON DELETE RESTRICT,

    UNIQUE (workout_id, position_within_workout)
);

CREATE TABLE IF NOT EXISTS "sets" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    workout_exercise_id INTEGER NOT NULL,
    set_index INTEGER NOT NULL,

    set_type TEXT NOT NULL DEFAULT 'normal'
        CHECK (
            set_type IN (
                'normal',
                'warmup',
                'dropset',
                'failure',
                'other'
            )
        ),

    weight_kg REAL,
    reps INTEGER,
    distance_km REAL,
    duration_seconds INTEGER,
    rpe REAL,

    FOREIGN KEY (workout_exercise_id) REFERENCES workout_exercises(id) ON DELETE CASCADE, -- insertCsvData func relies on DELETE CASCADE

    UNIQUE (workout_exercise_id, set_index), -- This ensures that only the same exercise occurrence cannot have two sets with the same index. (#, @) are treaded as a pair.

    CHECK (reps IS NULL OR reps >= 0),
    CHECK (distance_km IS NULL OR distance_km >= 0),
    CHECK (duration_seconds IS NULL OR duration_seconds >= 0),
    CHECK (rpe IS NULL OR rpe BETWEEN 0 AND 10),
    CHECK (weight_kg IS NULL OR weight_kg >= 0),

    -- Enforce valid set measurement combinations.
    --
    -- Allowed measurement profiles:
    --   • Weight + Reps      (e.g. Bench Press)
    --   • Reps only          (e.g. Pull Up, Crunch)
    --   • Duration only      (e.g. Plank)
    --   • Weight + distance  (e.g. Farmers Walk)
    --   • Distance + Duration (e.g. Running, Cycling)
    --
    -- The following invariants are enforced:
    --   • At least one measurement must be present.
    --   • Weight always requires reps.
    --   • Weight cannot be combined with distance or duration.
    --   • Reps cannot be combined with distance or duration.
    

    CHECK (
        -- reps
        (reps IS NOT NULL
            AND weight_kg IS NULL
            AND distance_km IS NULL
            AND duration_seconds IS NULL)

        OR

        -- weight + reps
        (weight_kg IS NOT NULL
            AND reps IS NOT NULL
            AND distance_km IS NULL
            AND duration_seconds IS NULL)

        OR

        -- distance + duration
        (distance_km IS NOT NULL
            AND duration_seconds IS NOT NULL
            AND weight_kg IS NULL
            AND reps IS NULL)

        OR

        -- duration
        (duration_seconds IS NOT NULL
            AND weight_kg IS NULL
            AND reps IS NULL
            AND distance_km IS NULL)

        OR

        -- weight + distance
        (weight_kg IS NOT NULL
            AND distance_km IS NOT NULL
            AND reps IS NULL
            AND duration_seconds IS NULL)
    )
);

CREATE TABLE IF NOT EXISTS "body_measurements" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    source TEXT NOT NULL,

    date TEXT NOT NULL UNIQUE,

    weight_kg REAL,
    fat_percent REAL,

    neck_cm REAL,
    shoulder_cm REAL,
    chest_cm REAL,

    left_bicep_cm REAL,
    right_bicep_cm REAL,

    left_forearm_cm REAL,
    right_forearm_cm REAL,

    abdomen_cm REAL,
    waist_cm REAL,
    hips_cm REAL,

    left_thigh_cm REAL,
    right_thigh_cm REAL,

    left_calf_cm REAL,
    right_calf_cm REAL,

    -- Checks that source is either manual or imported
    CHECK(source IN ('manual', 'import')),

    -- Checks that values are null, or that they are within proper ranges
    CHECK (weight_kg IS NULL OR weight_kg >= 0),
    CHECK (fat_percent IS NULL OR (fat_percent >= 0 AND fat_percent <= 100)),

    CHECK (neck_cm IS NULL OR neck_cm >= 0),
    CHECK (shoulder_cm IS NULL OR shoulder_cm >= 0),
    CHECK (chest_cm IS NULL OR chest_cm >= 0),

    CHECK (left_bicep_cm IS NULL OR left_bicep_cm >= 0),
    CHECK (right_bicep_cm IS NULL OR right_bicep_cm >= 0),

    CHECK (left_forearm_cm IS NULL OR left_forearm_cm >= 0),
    CHECK (right_forearm_cm IS NULL OR right_forearm_cm >= 0),

    CHECK (abdomen_cm IS NULL OR abdomen_cm >= 0),
    CHECK (waist_cm IS NULL OR waist_cm >= 0),
    CHECK (hips_cm IS NULL OR hips_cm >= 0),

    CHECK (left_thigh_cm IS NULL OR left_thigh_cm >= 0),
    CHECK (right_thigh_cm IS NULL OR right_thigh_cm >= 0),

    CHECK (left_calf_cm IS NULL OR left_calf_cm >= 0),
    CHECK (right_calf_cm IS NULL OR right_calf_cm >= 0)
);

-- ---------------------------------------------------------------------------
-- Prevent aliases from matching canonical exercise names
-- ---------------------------------------------------------------------------
-- Exercise names and aliases share the same lookup namespace. An alias must
-- therefore not duplicate any canonical name, even when it belongs to that
-- same exercise.
CREATE TRIGGER IF NOT EXISTS prevent_alias_matching_exercise_name
BEFORE INSERT ON exercise_aliases
WHEN EXISTS (
    SELECT 1
    FROM exercises
    WHERE name = NEW.alias
)
BEGIN
    SELECT RAISE(ABORT, 'Alias cannot match an exercise name');
END;


-- ---------------------------------------------------------------------------
-- Prevent updated aliases from matching canonical exercise names
-- ---------------------------------------------------------------------------
-- Applies the same combined-namespace rule when an existing alias is renamed.
CREATE TRIGGER IF NOT EXISTS prevent_alias_update_matching_exercise_name
BEFORE UPDATE OF alias ON exercise_aliases
WHEN EXISTS (
    SELECT 1
    FROM exercises
    WHERE name = NEW.alias
)
BEGIN
    SELECT RAISE(ABORT, 'Alias cannot match an exercise name');
END;


-- ---------------------------------------------------------------------------
-- Prevent canonical exercise names from matching existing aliases
-- ---------------------------------------------------------------------------
-- The alias-side triggers alone are insertion-order dependent. This reverse
-- check prevents an exercise inserted later from adopting a name that is
-- already stored as either a current or historical alias.
CREATE TRIGGER IF NOT EXISTS prevent_exercise_name_matching_alias
BEFORE INSERT ON exercises
WHEN EXISTS (
    SELECT 1
    FROM exercise_aliases
    WHERE alias = NEW.name
)
BEGIN
    SELECT RAISE(ABORT, 'Exercise name cannot match an alias');
END;


-- ---------------------------------------------------------------------------
-- Prevent updated exercise names from matching existing aliases
-- ---------------------------------------------------------------------------
-- Applies the reverse combined-namespace rule when a canonical exercise name
-- is changed.
CREATE TRIGGER IF NOT EXISTS prevent_exercise_name_update_matching_alias
BEFORE UPDATE OF name ON exercises
WHEN EXISTS (
    SELECT 1
    FROM exercise_aliases
    WHERE alias = NEW.name
)
BEGIN
    SELECT RAISE(ABORT, 'Exercise name cannot match an alias');
END;
