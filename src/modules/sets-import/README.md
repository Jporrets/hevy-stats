# CSV sets-import pipeline

This folder imports a Hevy workout CSV into the local SQLite database. The implementation deliberately has two phases:

1. **Preparation:** read the file once, parse it, trim it, validate and convert every row, then resolve each CSV exercise title to an `exercises.id`.
2. **Commit:** normalize the flat rows into the database hierarchy, then replace all workout data in one transaction.

The UI entry point is `ImportSets.vue`. Its flow is `getCsvRawData()` -> `mapCsvExercises()` -> user review/mapping -> `importCsv()`.

```mermaid
flowchart LR
    A[CSV file path] --> B[getCsvRawData]
    B --> C[readTextFile plus stat]
    C --> D[Papa.parse]
    D --> E[validateRow per row]
    E --> F[ParsedCsvSet array held by UI]
    F --> G[mapCsvExercises]
    G --> H{Every title resolved?}
    H -- No --> I[User selects alias or creates exercise]
    I --> G
    H -- Yes --> J[importCsv]
    J --> K[normalizeCsvData]
    K --> L[insertCsvData transaction]
    L --> M[SQLite]
```

## Source responsibilities

| File                                | Public functions                                | Responsibility                                                                                                         |
| ----------------------------------- | ----------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `csvImportService.ts`               | `getCsvRawData`, `mapCsvExercises`, `importCsv` | Orchestrates file reading, parsing, title resolution, normalization, and insertion. `parseCsv` is private.             |
| `csvValidationService.ts`           | `validateRow`, `parseItalianDateTime`           | Converts raw strings into application values and applies the Zod row contract.                                         |
| `csvNormalizationService.ts`        | `normalizeCsvData`                              | Turns flat set rows into nested workouts, exercise occurrences, and sets.                                              |
| `csvInsertionRepository.ts`         | `insertCsvData`, `getExerciseId`, `addExerciseAlias`, `getExercisesWithoutAlias`, `insertCustomExercise` | Resolves titles against SQLite and persists normalized data. It also has alias/custom-exercise helpers used by the UI. |
| `csvRowSchema.ts`                   | `SetCsvRow`                                     | TypeScript shape expected from the raw CSV.                                                                            |

## CSV nature and parsing

The input is a **flat, header-based CSV**: each record is one set. Workout and exercise fields repeat on each set record. Expected headers are:

```text
title,start_time,end_time,exercise_title,set_index,set_type,
description,superset_id,exercise_notes,weight_kg,reps,distance_km,
duration_seconds,rpe
```

The first six fields are required; the rest are optional. `parseCsv()` uses Papa Parse with:

- `header: true`: the first row provides property names;
- `skipEmptyLines: true`: completely blank lines do not become sets;
- `transformHeader: header.trim()`: surrounding header whitespace is allowed;
- `transform: value.trim()`: every cell is trimmed before validation.

Parser syntax errors (such as malformed quoting) stop the import before validation. Parser errors are assembled with their reported row number. Each validation error is logged with the array position plus one and rethrown.

No delimiter, encoding, streaming mode, or dynamic typing is configured. Papa Parse therefore uses its defaults (normally comma delimiter), the whole text is loaded in memory, and values arrive at validation as strings. The UI filters the file picker to `.csv`, but actual compatibility comes from parsing and validation, not the extension.

## Parsed data structures and validation

`validateRow(row)` is the boundary between CSV strings and domain values. It transforms the raw `csvRow`, then calls `parsedCsvSchema.parse()` (Zod). The schema is the final runtime authority.

| CSV field                                      | Converted value       | Rule / meaning                                                             |
| ---------------------------------------------- | --------------------- | -------------------------------------------------------------------------- |
| `title`                                        | `string`              | Required, non-empty.                                                       |
| `start_time`, `end_time`                       | `YYYY-MM-DD HH:mm:00` | Required Italian abbreviated-month datetime, via `parseItalianDateTime()`. |
| `exercise_title`                               | `string`              | Required, non-empty; later the exercise-map key.                           |
| `set_index`                                    | `number`              | Required finite number, then integer `>= 0`.                               |
| `set_type`                                     | string union          | Exactly `normal`, `warmup`, `dropset`, `failure`, or `other`.              |
| `description`, `superset_id`, `exercise_notes` | `string \| undefined` | Empty/whitespace-only cells become `undefined`.                            |
| `weight_kg`                                    | `number \| undefined` | Empty becomes `undefined`; finite non-negative number (`>= 0`).            |
| `distance_km`, `rpe`                           | `number \| undefined` | Empty becomes `undefined`; finite numbers are retained.                    |
| `reps`, `duration_seconds`                     | `number \| undefined` | Same conversion, then Zod requires integers.                               |

`optionalNumber()` currently turns a non-empty, non-numeric optional cell into `undefined`, rather than reporting an error. Thus malformed optional measurements can become database `NULL`. `requiredNumber()` does throw for invalid `set_index`.

`parseItalianDateTime()` accepts values such as `29 mag 2026, 17:46`, recognizes `gen` through `dic`, and returns SQLite-sortable text. It does not validate a timezone or calendar reality; SQLite later checks only that `end_time >= start_time`.

After validation, each row is a `ParsedCsvSet`:

```ts
{
  title: string;
  startTime: string; endTime: string;
  exerciseTitle: string; setIndex: number;
  setType: 'normal' | 'warmup' | 'dropset' | 'failure' | 'other';
  description?: string; supersetId?: string; exerciseNotes?: string;
  weightKg?: number; reps?: number; distanceKm?: number;
  durationSeconds?: number; rpe?: number;
}
```

## Exercise resolution and user review

`mapCsvExercises(csvData)` deduplicates `exerciseTitle`, then calls `getExerciseId(title)` for each title. The lookup searches `exercise_aliases.alias` first (Italian) and `exercises.name` second (English), returning:

```ts
{
  resolvedMap: Record<string, number>; // CSV title -> exercises.id
  unmappedTitles: string[];
}
```

The UI requires every unmapped title to be resolved before import. It can attach a title as an alias to an existing exercise (only if the exercise does not already have a preferred `is_current = 1` alias) or create a custom exercise. An English name and an Italian alias may validly resolve to the same ID. Duplicate IDs are blocked only among manual mappings, because the automatic English/alias case is legitimate.

## Normalization: flat rows to relational hierarchy

`normalizeCsvData(csvData, exerciseIdMap)` builds `NormalizedImport`, a database-shaped intermediate value without the generated foreign keys:

```mermaid
flowchart TD
  R[ParsedCsvSet: one CSV row or set] --> W[NormalizedWorkout]
  W --> X[NormalizedWorkoutExercise: one exercise occurrence]
  X --> S[NormalizedSet]
  W -. inserted ID .-> DBW[(workouts.id)]
  X -. inserted IDs .-> DBX[(workout_exercises.id)]
  S -. receives workoutExerciseId .-> DBS[(sets)]
```

```ts
interface NormalizedImport {
  workouts: NormalizedWorkout[];
}
// NormalizedWorkout = NewWorkout + { exercises: NormalizedWorkoutExercise[] }
// NormalizedWorkoutExercise = NewWorkoutExercise without workoutId + { sets: NormalizedSet[] }
// NormalizedSet = NewSet without workoutExerciseId
```

A workout identity is the exact tuple `[title, startTime, endTime]`, serialized with `JSON.stringify`. Its description comes from the first encountered row. Within a workout, an exercise occurrence continues only when the next row has the same `exerciseTitle` **and** `setIndex === previousSetIndex + 1`. Otherwise a new `workout_exercises` object is made—even for the same title later in the same workout. `positionWithinWorkout` starts at zero. `supersetId` is converted to a number here; a non-numeric non-empty value throws.

The result reverses the workout array because the code assumes the last CSV workout should be inserted first. This is a convention, not sorting: unordered input remains unordered aside from that reversal.

## Database write and replacement semantics

`insertCsvData(normalizedData)` begins a SQLite transaction, executes `DELETE FROM workouts`, and writes the full replacement hierarchy. Foreign-key cascades delete old `workout_exercises` and `sets`; the `exercises` catalogue remains. Any failure rolls back this transaction and restores prior workout data.

```mermaid
erDiagram
  EXERCISES ||--o{ WORKOUT_EXERCISES : references
  WORKOUTS ||--o{ WORKOUT_EXERCISES : contains
  WORKOUT_EXERCISES ||--o{ SETS : contains
  WORKOUTS {
    integer id PK
    text title
    text start_time
    text end_time
  }
  WORKOUT_EXERCISES {
    integer id PK
    integer workout_id FK
    integer exercise_id FK
    integer position_within_workout
    integer superset_id
  }
  SETS {
    integer id PK
    integer workout_exercise_id FK
    integer set_index
    text set_type
  }
```

Workouts and exercise occurrences are inserted individually to obtain generated IDs. Sets are accumulated in `pendingSets` and written in chunks of 100. Every set has eight SQL parameters, so one chunk uses 800 parameters, below SQLite's common 999-parameter limit. Optional values are inserted as `NULL`.

## Known issues and slow paths

| Area                       | Current implementation                                                                             | Effect                                                                                                                       |
| -------------------------- | -------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| Normalization              | For every distinct workout, `csvData.filter(...)` scans the full input again.                      | The explicit hot path: with `N` rows and `W` workouts, it is roughly `O(N × W)` and allocates a temporary array per workout. |
| Exercise mapping           | `mapCsvExercises()` awaits each unique-title lookup serially; each may run alias and name queries. | Many unique titles cause many sequential SQLite round trips.                                                                 |
| Memory                     | File text, Papa Parse output, validated rows, normalized objects, and all pending sets coexist.    | High peak memory; no streaming.                                                                                              |
| Write pattern              | Only sets are batched; workouts and exercise occurrences are individual inserts.                   | Imports with many exercise occurrences can still be slow.                                                                    |
| Replacement scope          | Every import deletes all workout history before inserting.                                         | This is not append/merge behavior.                                                                                           |
| Alias transaction boundary | The UI updates aliases before calling `importCsv()`.                                               | Intentional: exercise mappings are setup data and persist even if the subsequent workout replacement fails.                 |
| Optional numerics          | Invalid optional numeric text becomes `undefined`/`NULL`.                                          | Data-quality problems may be silent.                                                                                         |
| Input ordering             | Grouping depends on contiguous rows; result is only reversed, not sorted.                          | Interleaved/reordered rows can create unexpected exercise occurrences or order.                                              |
| Header drift               | `csvRow` is compile-time only and Zod strips unknown keys.                                         | Missing headers fail indirectly; extra columns are ignored.                                                                  |
| Dates                      | Italian abbreviations only; no real calendar validation.                                           | Other formats fail and impossible dates are not explicitly rejected.                                                         |
| Map completeness           | `normalizeCsvData()` requires a truthy ID for every title.                                         | Calling `importCsv()` with an incomplete map throws before deletion.                                                         |

## Safe maintenance checklist

When adding a CSV field, update these together:

1. `SetCsvRow` in `csvRowSchema.ts`.
2. Transformation and Zod schema in `csvValidationService.ts`.
3. `ParsedCsvSet` consumers and the normalization output.
4. Relevant `NewWorkout`, `NewWorkoutExercise`, `NewSet`, or `NewExerciseAlias` types and SQLite schema/migration (`exercises`, `exercise_aliases`).
5. `insertCsvData()` columns, placeholders, parameter count, and batch size.
6. UI review behavior and tests. The project currently has no dedicated automated import tests.

Keep the stages separate: validate all file-derived data before `insertCsvData()`, require a complete title-to-ID map before normalization, and keep destructive workout writes inside a transaction.
