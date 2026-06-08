-- Fast filtering by exercise and time
CREATE INDEX IF NOT EXISTS idx_sets_exercise_time
ON sets(exercise_title, start_time);

-- Fast filtering by workout name
CREATE INDEX IF NOT EXISTS idx_sets_title
ON sets(title);

-- Fast time range queries
CREATE INDEX IF NOT EXISTS idx_sets_start_time
ON sets(start_time);

-- Fast filtering by exercise and time (also covers standalone exercise filtering)
CREATE INDEX IF NOT EXISTS idx_sets_exercise_id_time
ON sets(reference_exercise_id, start_time);
