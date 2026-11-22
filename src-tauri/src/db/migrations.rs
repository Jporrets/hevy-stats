use tauri_plugin_sql::{Migration, MigrationKind};

pub fn run_migrations() -> Vec<Migration> {
    vec![
        Migration {
            version: 1,
            description: "Initial schema",
            sql: include_str!("../../migrations/001_init.sql"),
            kind: MigrationKind::Up,
        },
        Migration {
            version: 2,
            description: "Add init indexes",
            sql: include_str!("../../migrations/002_indexes.sql"),
            kind: MigrationKind::Up,
        },
        Migration {
            version: 3,
            description: "Add default muscle groups ITALIAN",
            sql: include_str!("../../migrations/003_default_muscles_inserts.sql"),
            kind: MigrationKind::Up,
        },
        Migration {
            version: 4,
            description: "Add default exercises and populate related exercise_muscle table",
            sql: include_str!("../../migrations/004_default_exercises_inserts.sql"),
            kind: MigrationKind::Up,
        },
        Migration {
            version: 5,
            description: "Add default exercise aliases from decompiled apk. Contains current and historical ones.",
            sql: include_str!("../../migrations/005_default_aliases.sql"),
            kind: MigrationKind::Up,
        }
    ]
}
