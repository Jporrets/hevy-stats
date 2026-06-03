create table if not exists "settings" (
  id integer primary key autoincrement,
  key text not null unique,
  value text,
  metadata text
);

create table if not exists "sets" (
    id integer primary key autoincrement,
    
    title TEXT,
    start_time TEXT,
    end_time TEXT,
    description TEXT,

    exercise_title TEXT,
    superset_id INTEGER,  -- 0 indexed, so first superset is 0, second is 1, etc. NULL if not part of a superset
    exercise_notes TEXT,

    set_index INTEGER,
    set_type TEXT, -- should be one of: "normal", "warmup", "dropset", "failure"

    weight_kg REAL,
    reps INTEGER,
    distance_km TEXT,
    duration_seconds INTEGER,

    rpe REAL
);

create table if not exists "migrations" (
    version integer primary key,
    applied_at datetime default current_timestamp,
    metadata text
);