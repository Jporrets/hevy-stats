import Database from "@tauri-apps/plugin-sql";

const db = await Database.load("sqlite:hevy-stats.db");

export default async function getDb() {
    return db;
}
