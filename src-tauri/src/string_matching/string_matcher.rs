use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use strsim::sorensen_dice;

#[derive(Serialize)]
pub struct ExerciseMatch {
    pub id: String,
    pub matched_title: String,
    pub matched_lang: String,
    pub score: f64,
    pub margin: f64,
}

#[derive(Deserialize, Serialize, Clone)]
pub struct TitleEntry {
    pub lang: String,
    pub title: String,
}

#[derive(Deserialize, Clone)]
pub struct ExerciseCandidate {
    pub id: String,
    pub titles: Vec<TitleEntry>,
}

// All keys are non-English equipment terms; canonicalized to English.
// Keep this one-directional to avoid silent lookup misses.
fn equipment_normalizer() -> HashMap<&'static str, &'static str> {
    [
        ("bilanciere", "barbell"),
        ("manubrio", "dumbbell"),
        ("manubri", "dumbbells"),
        ("cavo", "cable"),
        ("macchina", "machine"),
        ("kettlebell", "kettlebell"),
        ("sospensione", "suspension"),
        ("assistito", "assisted"),
        ("con peso aggiunto", "weighted"),
        ("banda", "band"),
        ("multipower", "smith machine"),
        ("macchina a dischi", "machine plates"),
    ]
    .into_iter()
    .collect()
}

fn split_name_and_equipment(title: &str) -> (String, Option<String>) {
    let t = title.trim();
    if let Some(start) = t.rfind('(') {
        if t.ends_with(')') {
            let name = t[..start].trim().to_lowercase();
            let equip = t[start + 1..t.len() - 1].trim().to_lowercase();
            return (name, Some(equip));
        }
    }
    (t.to_lowercase(), None)
}

fn normalize_equipment(equip: &str, table: &HashMap<&'static str, &'static str>) -> String {
    table
        .get(equip)
        .map(|s| s.to_string())
        .unwrap_or_else(|| equip.to_string())
}

fn score_candidate(
    query_name: &str,
    query_equip: &Option<String>,
    cand_title: &str,
    table: &HashMap<&'static str, &'static str>,
) -> f64 {
    let (cand_name, cand_equip) = split_name_and_equipment(cand_title);
    let name_score = sorensen_dice(query_name, &cand_name);

    let equip_adjust = match (query_equip, &cand_equip) {
        (Some(q), Some(c)) => {
            if normalize_equipment(q, table) == normalize_equipment(c, table) {
                0.05
            } else {
                -0.05 // mismatched equipment on an otherwise-similar name is a red flag
            }
        }
        _ => 0.0,
    };

    (name_score + equip_adjust).clamp(0.0, 1.0)
}

#[tauri::command]
pub async fn exercise_matcher(
    exercise_title: String,
    available_exercises: Vec<ExerciseCandidate>,
) -> Option<ExerciseMatch> {
    tauri::async_runtime::spawn_blocking(move || {
        const THRESHOLD: f64 = 0.75; // TESTING VALUE DO NOT KEEP
        const MIN_MARGIN: f64 = 0.08;

        let table = equipment_normalizer();
        let (query_name, query_equip) = split_name_and_equipment(&exercise_title);

        let query_name_ref: &str = &query_name;
        let query_equip_ref: &Option<String> = &query_equip;
        let table_ref = &table;

        let mut scored: Vec<(String, String, String, f64)> = available_exercises
            .into_iter()
            .flat_map(move |c| {
                let id = c.id.clone();
                c.titles.into_iter().map(move |entry| {
                    let score =
                        score_candidate(query_name_ref, query_equip_ref, &entry.title, table_ref);
                    (id.clone(), entry.lang, entry.title, score)
                })
            })
            .collect();

        scored.sort_by(|a, b| b.3.partial_cmp(&a.3).unwrap());

        let best = scored.first()?.clone();
        if best.3 < THRESHOLD {
            return None;
        }

        // margin vs. the best score belonging to a *different* exercise id
        // (other language titles of the same correct exercise shouldn't count as competition)
        let margin = scored
            .iter()
            .find(|s| s.0 != best.0)
            .map(|s| best.3 - s.3)
            .unwrap_or(1.0);

        if margin < MIN_MARGIN {
            return None; // ambiguous — don't auto-suggest, flag for manual review instead
        }

        Some(ExerciseMatch {
            id: best.0,
            matched_title: best.2,
            matched_lang: best.1,
            score: best.3,
            margin,
        })
    })
    .await
    .ok()
    .flatten()
}
