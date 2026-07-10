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
    equipment TEXT,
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

CREATE TABLE IF NOT EXISTS "sets" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    
    title TEXT NOT NULL,
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,

    exercise_title TEXT NOT NULL,
    reference_exercise_id INTEGER NOT NULL,
    set_index INTEGER NOT NULL,
    set_type TEXT NOT NULL, -- should be one of: "normal", "warmup", "dropset", "failure", possibly "other" check what UI and validationdoes anyways

    description TEXT,
    superset_id INTEGER,  -- 0 indexed, so first superset is 0, second is 1, etc. NULL if not part of a superset
    exercise_notes TEXT,


    weight_kg REAL,
    reps INTEGER,
    distance_km REAL,
    duration_seconds INTEGER,
    rpe REAL,
    FOREIGN KEY (reference_exercise_id) REFERENCES exercises (id) ON DELETE NO ACTION ON UPDATE CASCADE
);
