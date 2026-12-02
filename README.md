# Hevy Stats

A local-first desktop and mobile analytics dashboard for exploring workout history, personal records, muscle balance, and body measurements exported from the [Hevy](https://www.hevyapp.com/) fitness app.

Built with **Vue 3**, **TypeScript**, **Tauri 2.0**, and **SQLite**, Hevy Stats runs completely offline on your own machine or Android device without sending your training data to external servers.

---

## Features

- **Home Dashboard (`Home`)**: Overview of training activity, recent workouts, and key performance metrics.
- **Workout History (`History`)**: Browse completed workout sessions, exercises, sets, and session details.
- **Exercise Analytics (`Exercises`)**: Inspect per-exercise progression, volume, and personal records (PRs), including support for canonical exercise names and Italian aliases.
- **Routine Analysis (`Routines`)**: Track and compare recurring workout routines over time.
- **Muscle & Equipment Analysis (`MuscleAnalysis`)**: Breakdown of training volume and distribution across primary/secondary muscles and equipment types.
- **Body Measurements (`Measurements`)**: Track bodyweight and body circumference history from manual entries or CSV imports.
- **CSV Import Pipelines (`ImportSets`, `ImportMeasurements`)**:
  - Import Hevy workout/set exports and body measurement CSVs using `papaparse`.
  - Row-level validation with **Zod** schemas before committing data inside a single SQLite transaction.
  - Preserves custom exercise aliases and muscle mappings across full workout re-imports.
- **Dark-Mode Italian UI**: Built with **PrimeVue v4** and **Tailwind CSS v4** with dark mode enabled by default and an Italian-language interface.

---

## Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | Vue 3 (`<script setup>`), TypeScript, Vue Router (Hash History), Vite |
| **Native Shell** | Tauri 2.0 (Rust) |
| **Database** | SQLite via `@tauri-apps/plugin-sql` (with sequential SQL migrations) |
| **UI & Styling** | PrimeVue v4 (`@primeuix/themes`), PrimeIcons, Tailwind CSS v4 |
| **Charts** | ECharts (`vue-echarts`), Chart.js |
| **CSV & Validation** | PapaParse, Zod |

---

## Getting Started

### Prerequisites

- **Node.js**: v22 (see [`.nvmrc`](.nvmrc))
- **Rust & Tauri prerequisites**: Follow the [Tauri v2 prerequisites guide](https://v2.tauri.app/start/prerequisites/) for your OS (and Android SDK/NDK if targeting Android).

### Installation

```bash
npm install
```

### Development

Run the desktop app in development mode:

```bash
npm run tauri dev
```

Run on an Android emulator or connected device:

```bash
npm run tauri android dev
```

Run only the Vite frontend dev server (without Tauri):

```bash
npm run dev
```

### Production Build

Type-check and build the frontend assets:

```bash
npm run build
```

Bundle the Tauri application for distribution:

```bash
npm run tauri build
```

---

## Project Structure

```text
hevy-stats/
├── AGENTS.md                        # Architecture, DB invariants, and coding guidelines
├── primevue.md                      # PrimeVue component and styling reference
├── package.json                     # Dependencies and npm scripts
├── src/
│   ├── main.ts                      # App entry point (PrimeVue, ECharts, Router)
│   ├── App.vue                      # Root component
│   ├── components/                  # Reusable UI and chart components
│   ├── database/                    # SQLite connection setup
│   ├── modules/
│   │   ├── sets-import/             # Workout/sets CSV parsing, validation & import
│   │   └── measurements-import/     # Body measurements CSV parsing, validation & import
│   ├── repositories/                # Parameterized SQLite queries & analytics logic
│   ├── router/                      # Vue Router configuration
│   ├── services/                    # Application services (dashboard, toast)
│   ├── styles/                      # Tailwind CSS & global styles
│   ├── theme/                       # PrimeVue custom theme preset
│   ├── types/                       # TypeScript types matching the SQLite schema
│   ├── utils/                       # Shared formatting utilities
│   └── views/                       # Page views (Home, History, Exercises, Routines, etc.)
└── src-tauri/
    ├── Cargo.toml                   # Rust dependencies
    ├── tauri.conf.json              # Tauri app configuration
    ├── migrations/                  # Sequential SQLite schema & seed migrations
    └── src/                         # Tauri Rust backend
```

---

## Documentation

For deeper technical details on the database schema, domain calculations, and import pipelines, see:

- [AGENTS.md](AGENTS.md) — Development rules, architecture overview, and database invariants
- [src-tauri/migrations/README.md](src-tauri/migrations/README.md) — SQLite schema, migrations, and query structure
- [src/repositories/pr-rules.md](src/repositories/pr-rules.md) — Personal record (PR) calculation rules
- [src/repositories/volume-rules.md](src/repositories/volume-rules.md) — Training volume calculation rules
- [src/modules/sets-import/README.md](src/modules/sets-import/README.md) — Workout/sets CSV import pipeline
- [src/modules/measurements-import/README.md](src/modules/measurements-import/README.md) — Body measurements CSV import pipeline
