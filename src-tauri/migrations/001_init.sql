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
    alias TEXT UNIQUE, -- ITALIAN TRANSLATION
    equipment TEXT NOT NULL,
    video TEXT,
    thumbnail TEXT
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
    CHECK (rpe IS NULL OR rpe BETWEEN 0 AND 10)

    -- Enforce valid set measurement combinations.
    --
    -- Allowed measurement profiles:
    --   • Weight + Reps      (e.g. Bench Press)
    --   • Reps only          (e.g. Pull Up, Crunch)
    --   • Duration only      (e.g. Plank)
    --   • Distance only      (e.g. Walk)
    --   • Distance + Duration (e.g. Running, Cycling)
    --
    -- The following invariants are enforced:
    --   • At least one measurement must be present.
    --   • Weight always requires reps.
    --   • Weight cannot be combined with distance or duration.
    --   • Reps cannot be combined with distance or duration.
    
    CHECK (
        (weight_kg IS NULL OR reps IS NOT NULL)
    ),

    CHECK (
        (weight_kg IS NULL OR (
            distance_km IS NULL
            AND duration_seconds IS NULL
        ))
    ),

    CHECK (
        NOT (
            reps IS NOT NULL
            AND (
                distance_km IS NOT NULL
                OR duration_seconds IS NOT NULL
            )
        )
    ),

    CHECK (
        NOT (
            distance_km IS NOT NULL
            AND (
                weight_kg IS NOT NULL
                OR reps IS NOT NULL
            )
        )
    )

    CHECK (
        weight_kg IS NOT NULL
        OR reps IS NOT NULL
        OR distance_km IS NOT NULL
        OR duration_seconds IS NOT NULL
    )
);
