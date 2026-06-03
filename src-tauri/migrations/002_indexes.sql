-- Fast filtering by exercise and time
CREATE INDEX IF NOT EXISTS idx_sets_exercise_time
ON sets(exercise_title, start_time);

-- Fast filtering by workout name
CREATE INDEX IF NOT EXISTS idx_sets_title
ON sets(title);

-- Fast time range queries
CREATE INDEX IF NOT EXISTS idx_sets_start_time
ON sets(start_time);

-- Fast filtering by exercise
CREATE INDEX IF NOT EXISTS idx_sets_exercise
ON sets(exercise_title);