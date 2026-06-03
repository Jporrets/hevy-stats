import Database from "@tauri-apps/plugin-sql";

const db = await Database.load("sqlite:hevy-stats.db");

export async function getDb() {
    return db;
}