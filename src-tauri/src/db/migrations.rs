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
    ]
}
