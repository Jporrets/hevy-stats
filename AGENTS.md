# Agent Development Guide for Hevy Stats

Welcome! This document helps AI agents and developers understand the architecture, database schema, design rules, and development guidelines for the **Hevy Stats** application.

---

## 1. Project Overview & Tech Stack

Hevy Stats is a desktop and mobile dashboard application for analyzing fitness data imported from the Hevy app.

- **Frontend**: Vue 3 (Composition API, `<script setup>`), TypeScript, Vite
- **Shell / Native wrapper**: Tauri 2.0 (Rust)
- **Database**: SQLite (managed via the `@tauri-apps/plugin-sql` plugin)
- **Styling**: Tailwind CSS v4 + PrimeVue v4 (using a custom theme preset, dark mode forced by default)
- **Visualizations**: ECharts (via `vue-echarts`) and Chart.js
- **Routing**: Vue Router (Hash History)

---

## 2. Directory Structure

```text
hevy-stats/
├── README.md                  # Main project notes, checklists, and invariants
├── AGENTS.md                  # This guide
├── package.json               # Node.js dependencies & scripts
├── src/                       # Frontend application code
│   ├── main.ts                # App entry point, initializes PrimeVue & ECharts
│   ├── App.vue                # Root view container
│   ├── components/            # Reusable UI & visualization components
│   ├── database/              # DB connection initialization (db.ts)
│   ├── modules/               # Domain modules (e.g. CSV importing & validation)
│   │   ├── measurements-import/
│   │   └── sets-import/
│   ├── repositories/          # SQLite query logic, SQL helpers, & analysis repositories
│   ├── router/                # Router configurations (index.ts)
│   ├── services/              # Application services (dashboardService.ts, toastService.ts)
│   ├── styles/                # CSS configuration, variables & Tailwind CSS
│   ├── theme/                 # PrimeVue custom styling presets
│   ├── types/                 # TypeScript type declarations matching the DB (dbTypes.ts)
│   ├── utils/                 # Shared utilities (formatters.ts)
│   └── views/                 # Top-level page views (Home, History, Exercises, Routines, Measurements, MuscleAnalysis, ImportSets, ImportMeasurements, Settings)
└── src-tauri/                 # Tauri Rust configuration & SQLite migrations
    ├── migrations/            # SQL migration files executed sequentially on startup
    │   └── README.md          # Technical DB structure & queries explanation
    ├── tauri.conf.json        # Tauri configuration file
    └── Cargo.toml             # Rust configuration file
```

---

## 3. Database Architecture & Migrations

The SQLite database resides locally. The schema is normalized around training hierarchy and is initialized/updated via migrations in `src-tauri/migrations/`.

### Table Schema Summary

| Table               | Purpose                                                   | Keys & Constraints                                   |
| :------------------ | :-------------------------------------------------------- | :--------------------------------------------------- |
| `settings`          | Key/value configuration storage.                          | Unique `key`                                         |
| `muscles`           | Canonical muscle definitions.                             | Unique `name`                                        |
| `exercises`         | Canonical exercises, equipment type, and Italian aliases. | Unique `name` & `alias`                              |
| `exercise_muscles`  | Join table mapping exercises to targeted muscles.         | Role is `primary` or `secondary`                     |
| `workouts`          | Single completed workout session.                         | `end_time >= start_time`                             |
| `workout_exercises` | Ordered occurrence of an exercise in a workout.           | Position index is unique per workout                 |
| `sets`              | Individual performance sets.                              | Multi-profile fields, unique index within occurrence |
| `body_measurements` | Dated bodyweight/circumferences history.                  | Unique `date`, `source` is `manual` or `import`      |

### Important Rules for Database Invariants

- **Equipment**: Equipment is stored as a lowercase string constrained by SQLite `CHECK (equipment IN (...))` and `EquipmentType` in TypeScript:
  - Allowed values: `'barbell'`, `'dumbbell'`, `'kettlebell'`, `'machine'`, `'none'`, `'other'`, `'plate'`, `'resistance_band'`, `'suspension'`, `'cable'`.
  - **Note**: The category is `'cable'` (singular, custom addition), not `'cables'`. Pure bodyweight exercises use `'none'`.
- **Set Profiles**: Sets are polymorphic. The database schema enforces that:
  - Weight requires reps (cannot combine weight with distance/duration).
  - Reps cannot be combined with distance/duration.
  - Set measurements cannot be negative (`weight_kg`, `reps`, `distance_km`, `duration_seconds` $\ge$ 0).
  - Volume load is calculated as `weight_kg * reps` for weighted exercises (`weight_reps`), or `bodyweight * reps` for full-bodyweight exercises (`hundred_percent_bodyweight_exercise = 1` on `bodyweight_reps` / `reps_only`).
- **Time Representation**: All timestamps are sortable text strings (`YYYY-MM-DD HH:mm:ss`). Time-range queries must use start-inclusive and end-exclusive bounds:
  `startDate <= start_time < endDate`.
- **Cascades**: Deleting a workout cascades to its workout exercises and sets. Full CSV import deletes all workouts and rebuilds history, but preserves custom exercise aliases and muscles.
- **Migrations**: Do not modify existing migration files (`001_init.sql`, etc.) if they have already run. Add a new numbered migration file in `src-tauri/migrations/` to update the schema or indexes.

---

## 4. Coding & Architecture Guidelines

When editing or writing code, observe the following patterns:

### TypeScript & Database Types

- Core database entities and insertion types are defined in `src/types/dbTypes.ts` (e.g. `SetType`, `EquipmentType`, `Workout`, `Set`, `NewWorkout`). Keep these types synchronized with the database schema.

### Repositories (Data Access)

- Always write queries in the repositories directory (`src/repositories/`).
- Use parameterized queries (e.g., `$1`, `$2`) to prevent injection.
- Handle potential `null` results in analytical aggregation queries gracefully, particularly when filtering by date ranges.
- Do not ever use Promise.all when handling dB access as it leads to unintended behaviour.

### UI & Styling Guidelines

- **UI Language**: The application's user interface must be written in Italian.
- **UI Design System**: Rely on PrimeVue components for elements (cards, menus, dialogues).
- **Layout**: Use Tailwind CSS **only** for the layout, spacing, and structural positioning of components. The visual styling (colors, borders, fonts) is owned by PrimeVue.
- **Theme**: The application is configured to force **dark mode** (adds `.dark` class to `document.documentElement`).
- **Charts**: Use ECharts (`vue-echarts`) for custom complex statistics. Chart.js is also available but is on course to be deprecated.
- **Essential**: for guidance on prime vue components and docs, refer to `primevue.md`

### Imports & Validations

- CSV imports (workouts and body measurements) are processed inside the modular folders in `src/modules/`.
- Use Zod schemas (e.g. `csvRowSchema.ts`) to validate parsed CSV rows before transforming and inserting them into SQLite.
- Run database insertion steps within a single SQLite transaction to ensure integrity.

### Documentation & Reference Files

Refer to these `.md` files for detailed domain rules, schemas, and implementation insights:

- `README.md` — Main project notes, checklists, and invariants.
- `primevue.md` — PrimeVue component usage and styling guidance.
- `src-tauri/migrations/README.md` — Database schema, migrations, and query structure.
- `src-tauri/migrations/004_default_exercises_inserts.comments.md` — Notes on default exercise seed data.
- `src/repositories/pr-rules.md` — Personal record (PR) calculation rules.
- `src/repositories/volume-rules.md` — Training volume calculation rules.
- `src/modules/sets-import/README.md` — Workout/sets CSV import pipeline and validation.
- `src/modules/measurements-import/README.md` — Body measurements CSV import pipeline and validation.

---

## 5. Developer Workflow Commands

To run the application locally for development:

```bash
# Run in development mode (Desktop)
npm run tauri dev

# Run in development mode for Android emulator/device
npm run tauri android dev

# Build the production application
npm run build
```
