-- Speeds up queries that find all exercises associated with a specific muscle.
-- The composite primary key already indexes exercise_id first, but not muscle_id.
CREATE INDEX IF NOT EXISTS idx_exercise_muscles_muscle_id
ON exercise_muscles(muscle_id);

-- Speeds up exercise history and progression queries, such as finding every
-- workout in which a specific exercise was performed.
CREATE INDEX IF NOT EXISTS idx_workout_exercises_exercise_id
ON workout_exercises(exercise_id);

-- Speeds up joins and lookups that retrieve all sets belonging to a specific
-- exercise occurrence within a workout.
CREATE INDEX IF NOT EXISTS idx_sets_workout_exercise_id
ON sets(workout_exercise_id);

-- Speeds up chronological workout queries, date-range filtering, and sorting
-- workouts by their start time.
CREATE INDEX IF NOT EXISTS idx_workouts_start_time
ON workouts(start_time);
