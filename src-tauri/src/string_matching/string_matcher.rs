use serde::{Deserialize, Serialize};
use strsim::generic_jaro_winkler;
use strsim::sorensen_dice;

#[derive(Deserialize, Clone)]
pub struct ExerciseCandidate {
    pub id: String,
    pub text: String,
}

#[derive(Serialize)]
pub struct ExerciseMatch {
    pub id: String,
    pub unmapped_title: String,
    pub score: f64,
}

#[tauri::command]
pub async fn exercise_matcher(
    exercise_titles: Vec<String>,
    available_exercises: Vec<ExerciseCandidate>,
) -> Vec<Option<ExerciseMatch>> {
    const THRESHOLD: f64 = 0.85;

    exercise_titles
        .into_iter()
        .map(|exercise_title| {
            let exercise_title_vector: Vec<char> = exercise_title.chars().collect();

            let mut best_score = f64::NEG_INFINITY;
            let mut current_match: Option<String> = None;

            for available_exercise in &available_exercises {
                let available_exercise_vector: Vec<char> =
                    available_exercise.text.chars().collect();

                // generic jaro winkler
                let score_jaro_winkler: f64 =
                    generic_jaro_winkler(&exercise_title_vector, &available_exercise_vector);

                if score_jaro_winkler > best_score {
                    best_score = score_jaro_winkler;
                    current_match = Some(available_exercise.id.clone());
                }

                // generic damerau levenshtein
                let score_sorensen_dice: f64 =
                    sorensen_dice(&exercise_title, &available_exercise.text);

                if score_sorensen_dice > best_score {
                    best_score = score_sorensen_dice;
                    current_match = Some(available_exercise.id.clone());
                }
            }

            if best_score > THRESHOLD {
                current_match.map(|id| ExerciseMatch {
                    id,
                    unmapped_title: exercise_title,
                    score: best_score,
                })
            } else {
                None
            }
        })
        .collect()
}
