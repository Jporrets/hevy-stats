# Training database

This folder defines the local SQLite database used to store imported workouts, the exercise catalogue, muscle relationships, body measurements, and the data required for training analysis.

The database is intentionally normalized around the hierarchy in which training is recorded:

```mermaid
flowchart LR
    W[workouts] --> WE[workout_exercises]
    E[exercises] --> WE
    WE --> S[sets]
    E --> EM[exercise_muscles]
    M[muscles] --> EM
    E --> EA[exercise_aliases]
    BM[body_measurements] -. bodyweight at workout time .-> S
```

A workout contains ordered **exercise occurrences**, and each occurrence contains ordered sets. An occurrence is separate from an exercise definition: the same exercise may appear in many workouts, or more than once in a single workout.

## Why the database is structured this way

The model separates reusable reference data from recorded history:

- `exercises` and `muscles` describe the exercise catalogue.
- `exercise_aliases` stores Italian translations and historical aliases for exercises, preserving multiple import titles while marking one preferred active translation per exercise.
- `exercise_muscles` describes which muscles an exercise targets and whether each target is primary or secondary.
- `workouts`, `workout_exercises`, and `sets` preserve what the user actually performed.
- `body_measurements` stores a dated physical-measurement history used independently and in bodyweight volume calculations.
- `settings` stores application configuration as key/value data without coupling it to the training model.

This separation avoids duplicating exercise metadata on every imported set, supports catalogue corrections without rewriting workout history, and makes aggregate analysis possible at workout, exercise, muscle, routine, and date-range levels.

## Schema overview

| Table               | Responsibility                                                                 | Important constraints                                                                               |
| ------------------- | ------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------- |
| `settings`          | Application key/value configuration.                                           | Unique `key`.                                                                                       |
| `muscles`           | Canonical muscle catalogue (Italian names).                                    | Unique `name`.                                                                                      |
| `exercises`         | Canonical exercise catalogue with equipment, type, media, and analytics flags. | Unique `name`; `exercise_type` and `equipment` constrained to enum lists.                           |
| `exercise_aliases`  | Canonical and historical Italian aliases/translations for exercises.           | Unique `alias`; foreign key to `exercises` with CASCADE; at most one `is_current = 1` per exercise. |
| `exercise_muscles`  | Many-to-many exercise-to-muscle mapping.                                       | One row per exercise/muscle pair; role is `primary` or `secondary`.                                 |
| `workouts`          | One completed training session.                                                | `end_time >= start_time`.                                                                           |
| `workout_exercises` | One ordered occurrence of an exercise inside a workout.                        | Unique position within each workout.                                                                |
| `sets`              | One performed set and its measurements.                                        | Unique set index within an exercise occurrence; valid measurement profile required.                 |
| `body_measurements` | Dated bodyweight, body-fat, and circumference history.                         | Unique date; source is `manual` or `import`; values cannot be negative.                             |

### Reference catalogue

`exercises.name` is the canonical English name. Italian translations and alternative titles sourced from the Hevy application are managed separately in `exercise_aliases`. Each alias is globally unique, and an exercise can have multiple aliases to support legacy CSV exports. The UI displays the `is_current = 1` alias when present; otherwise, it deterministically falls back to the earliest historical alias. `workout_exercises.source_title` preserves the title as it appeared in the source CSV, even after it has been resolved to a canonical `exercise_id`.

An exercise can target multiple muscles through `exercise_muscles`. The role is deliberately limited to:

- `primary`: full contribution in muscle-exposure analysis;
- `secondary`: half contribution in the current analysis model.

The role is analytical metadata, not a physiological claim about an exact percentage of work performed.

### The `exercises` table in detail

The exercises table was substantially extended following inspection of a decompiled Hevy APK. The new fields cover analytics semantics, source-application identifiers, and media assets (exercise aliases have been decoupled into the `exercise_aliases` table). The full column list is:

| Column                                | Type    | Description                                                                                                                           |
| ------------------------------------- | ------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `id`                                  | INTEGER | Auto-incremented primary key.                                                                                                         |
| `name`                                | TEXT    | Canonical English exercise name. Unique.                                                                                              |
| `exercise_type`                       | TEXT    | Measurement semantics of the exercise (see below). Not null; constrained to an enum.                                                  |
| `equipment`                           | TEXT    | Equipment category as a lowercase string (see below). Not null; constrained to an enum.                                               |
| `volume_doubling_supported`           | INTEGER | Boolean (0/1). When 1, bilateral exercises performed unilaterally may have their volume counted per side. Defaults to 0.              |
| `hundred_percent_bodyweight_exercise` | INTEGER | Boolean (0/1). Flags exercises where the entire body is lifted (e.g. pull-ups, dips). Governs bodyweight volume logic. Defaults to 0. |
| `comparable_exercise`                 | INTEGER | Boolean (0/1). Flags exercises where cross-workout comparison of best performance is meaningful. Defaults to 0.                       |
| `hevy_id`                             | TEXT    | Opaque identifier from the source Hevy application. Nullable. Useful for cross-referencing source data.                               |
| `category`                            | TEXT    | Rough movement category sourced from Hevy (e.g. `compound`, `isolation`). Nullable; no analytical use currently enforced.             |
| `video`                               | TEXT    | URL to a demonstration video asset hosted on the Hevy CDN. Nullable.                                                                  |
| `thumbnail`                           | TEXT    | Relative path to a local thumbnail image asset. Nullable.                                                                             |

#### `exercise_type` enum

`exercise_type` captures the measurement semantics of an exercise as defined by the Hevy application. It drives PR classification, volume calculation eligibility, and UI display logic. The allowed values are:

| Value                      | Measurement profile used     | Example exercises                       |
| -------------------------- | ---------------------------- | --------------------------------------- |
| `weight_reps`              | Weight + reps                | Bench Press, Squat, Deadlift            |
| `bodyweight_reps`          | Reps only (bodyweight load)  | Pull-up, Dip, Push-up                   |
| `bodyweight_assisted_reps` | Reps only (assisted machine) | Assisted Pull-up Machine                |
| `reps_only`                | Reps only (non-bodyweight)   | Crunch, Ab Scissors                     |
| `duration`                 | Duration only                | Plank, Wall Sit                         |
| `distance_duration`        | Distance + duration          | Running, Cycling                        |
| `floors_duration`          | Floors + duration            | Stair climbing machines                 |
| `steps_duration`           | Steps + duration             | Step-counting cardio                    |
| `short_distance_weight`    | Weight + short distance      | Sled pulls                              |
| `exercise_type`            | Reserved / unknown type      | Internal sentinel from Hevy source code |

> **Note**: `exercise_type` as a _value_ of the `exercise_type` _column_ is a sentinel carried over directly from the Hevy source code. It is not a meaningful exercise classification and should not be assigned to real exercises.

#### `equipment` enum

Equipment values are stored as **lowercase strings**, matching the Hevy source data after decompilation. Note that this differs from earlier schema iterations where title-case strings such as `Barbell` or `Dumbbell` were used. The allowed values are:

| Value             | Meaning                                            |
| ----------------- | -------------------------------------------------- |
| `barbell`         | Standard barbell                                   |
| `dumbbell`        | Dumbbell(s)                                        |
| `kettlebell`      | Kettlebell(s)                                      |
| `machine`         | Fixed-path or selectorized machine                 |
| `plate`           | Weight plate used directly                         |
| `resistance_band` | Resistance band                                    |
| `suspension`      | Suspension trainer (e.g. TRX)                      |
| `none`            | No equipment / pure bodyweight with no apparatus   |
| `other`           | Equipment that does not fit another category       |
| `cable`           | Cable machine (custom addition not in Hevy source) |

> **Important**: Equipment values are lowercase. Any code that compares or queries this column must use lowercase literals.

#### Analytics flags in detail

**`hundred_percent_bodyweight_exercise`** is the most analytically significant boolean flag. It distinguishes exercises where the full body mass is the external load (e.g. pull-ups, dips) from exercises where only a limb or partial body segment is involved (e.g. crunches, leg raises). For `bodyweight_reps` and `reps_only`, it is the authoritative gate for bodyweight volume. See the Volume load section below.

**`volume_doubling_supported`** The functionality of this field is unknown. It is possibly legacy hevy code, for dumbbell exercises that need their volume doubled; this was probably resolved by telling user to double the load.

**`comparable_exercise`** Might point to the functionality of the hevy app of comparing the strength of two different persons in an exercise. Not every exercise is fit for this comparison.

### The `exercise_aliases` table in detail

Italian translations and historical naming variants are decoupled into `exercise_aliases`. This design accommodates Hevy's translation changes across app versions and prevents CSV import failures when historical workout files use legacy exercise titles.

The full column list is:

| Column        | Type    | Description                                                                                                    |
| ------------- | ------- | -------------------------------------------------------------------------------------------------------------- |
| `id`          | INTEGER | Auto-incremented primary key.                                                                                  |
| `exercise_id` | INTEGER | Foreign key referencing `exercises(id)`. Cascades on exercise deletion (`ON DELETE CASCADE`).                  |
| `alias`       | TEXT    | Italian translation or historical title used during CSV import matching. Unique across all exercises.          |
| `is_current`  | INTEGER | Boolean flag (0 or 1). When 1, designates the active preferred translation displayed in the UI. Defaults to 0. |

Constraints and indexing:

- `alias` is unique across the entire table, ensuring any imported title maps to at most one canonical exercise.
- A partial unique index (`idx_exercise_aliases_one_current` ON `exercise_aliases(exercise_id) WHERE is_current = 1`) ensures each exercise can have at most one preferred active translation, while multiple legacy/alternative aliases (`is_current = 0`) can coexist.

### Workout hierarchy and ordering

`workout_exercises` is not merely a join table. It represents a specific occurrence and stores:

- its zero-based position in the workout;
- source-specific notes;
- the original source title;
- an optional `superset_id` grouping occurrences within that workout.

`sets.set_index` is zero-based and unique only within its parent occurrence. Together, `position_within_workout` and `set_index` preserve the imported workout sequence without relying on generated row IDs.

Foreign-key actions match the ownership model:

- deleting a workout cascades to its exercise occurrences and sets;
- deleting an occurrence cascades to its sets;
- deleting an exercise is restricted while workout history references it;
- deleting catalogue muscle links cascades through `exercise_muscles`.

The full-import pipeline relies on the workout cascade: it can replace workout history inside one transaction while retaining the exercise and muscle catalogue.

## Set measurement model

A set is polymorphic: different activities require different measurements, but all are stored in one table so ordering, RPE, set type, imports, and workout ownership remain consistent.

The database allows these measurement profiles:

| Profile             | Example          |
| ------------------- | ---------------- |
| Weight + reps       | Bench press      |
| Reps only           | Pull-up, crunch  |
| Duration only       | Plank            |
| Distance only       | Walk             |
| Distance + duration | Running, cycling |

The schema enforces these invariants:

- At least one of weight, reps, distance, or duration must be present.
- Weight requires reps.
- Weight cannot be combined with distance or duration.
- Reps cannot be combined with distance or duration.
- Reps and duration are integral values.
- Measurements cannot be negative.
- RPE, when recorded, must be between 0 and 10.

`set_type` is restricted to `normal`, `warmup`, `dropset`, `failure`, or `other`. Analyses may include or exclude some types according to their purpose; for example, estimated one-repetition maximum analysis currently uses normal and failure sets only.

These checks protect the structural meaning of a set. They do not decide how every profile should be compared statistically; that remains an application concern.

## Time representation

Workout and measurement timestamps are stored as sortable SQLite text, currently in `YYYY-MM-DD HH:mm:ss` form. Consistent formatting is essential because date-range filters and indexes rely on lexicographic order matching chronological order.

Repository functions use start-inclusive, end-exclusive periods:

```text
start <= workout.start_time < end
```

This convention composes cleanly across adjacent days, weeks, and months without double-counting boundary workouts.

`body_measurements` is a dated time series. For bodyweight calculations, the application selects the latest non-null bodyweight whose date is at or before the workout start time. A future measurement must never be applied retroactively to an earlier workout.

## Supported analysis use cases

The current schema and repositories support the following categories.

### Generic period statistics

Date-range queries can calculate:

- total training time;
- performed set count;
- total volume load;
- average recorded RPE;
- exercise-occurrence count;
- average sets per occurrence;
- average and median gaps between workouts.

An exercise occurrence is counted each time it appears in a workout; it is not a count of distinct exercise definitions.

### Volume load

Volume is calculated only for sets where the load in kilogram-repetitions has an unambiguous meaning.

For a **weighted set** (`exercise_type = 'weight_reps'`, `weight_kg` present):

```text
volume = weight_kg × reps
```

For a **full-bodyweight set** (`exercise_type` is `bodyweight_reps` or `reps_only`, AND `hundred_percent_bodyweight_exercise = 1`):

```text
volume = bodyweight_at_workout_time × reps
```

The `hundred_percent_bodyweight_exercise` flag is the gate for bodyweight volume on `bodyweight_reps` and `reps_only` exercises. It ensures that only exercises where the whole body mass is the load (pull-ups, dips, etc.) contribute bodyweight volume. Exercises of either type with the flag set to `0` (e.g. crunches, leg raises) do **not** contribute because their effective load fraction is indeterminate.

For an **assisted bodyweight set** (`exercise_type = 'bodyweight_assisted_reps'`):

```text
effective_load = max(bodyweight_at_workout_time − assistance_kg, 0)
volume = effective_load × reps
```

`sets.weight_kg` is the machine assistance for this exercise type, not load added to the user. A missing assistance value is treated as zero. The effective load is clamped to zero so a malformed assistance value cannot produce negative volume.

Duration-only, distance-only, and distance-plus-duration sets do not currently contribute to volume load or have PR metrics. This is intentional: adding unrelated units to kilogram-repetitions would produce a number without a coherent interpretation.

Bodyweight volume is useful for workload summaries, but it does not necessarily define how bodyweight personal records should be ranked. A user's changing body mass should not automatically replace a better repetition performance.

### Strength and personal records

PR classification is driven by `exercise_type`, not inferred from the historical presence of `weight_kg` values. Relying on `exercise_type` is more reliable: a forgotten weight entry can make a normally weighted set look reps-only, which would silently misclassify the exercise under an inference-based approach.

| `exercise_type`            | PR metric                                                                                                                              |
| -------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| `weight_reps`              | Best weight per rep count; estimated 1RM (Epley, Brzycki, Lombardi, optional RPE-aware); max single-set weight; max single-set volume. |
| `bodyweight_reps`          | Best repetition count. Body mass is currently uninfluential.                                                                           |
| `bodyweight_assisted_reps` | Unknown functionality. Not yet implemented.                                                                                            |
| `reps_only`                | Best repetition count.                                                                                                                 |
| `duration`                 | Not yet implemented.                                                                                                                   |
| `distance_duration`        | Not yet implemented. Future concepts: pace, best effort over standardised distances.                                                   |
| Other types                | Not yet implemented.                                                                                                                   |

The RPE-aware 1RM estimate is available only when RPE was recorded. Missing RPE is not fabricated; the non-RPE estimates remain available in that case.

`comparable_exercise` is retained from the Hevy catalogue but is not yet used to include or exclude exercises from progression or PR queries.

### Muscle exposure

Muscle analyses attribute each performed set through `exercise_muscles`:

```text
primary role   = 1.0 set or 1.0× volume
secondary role = 0.5 set or 0.5× volume
```

This supports weighted set exposure, weighted volume exposure, and the number of workouts in which a muscle was directly trained. Workout muscle distribution uses weighted set counts rather than lifted kilograms because absolute loads are not comparable across different exercises and machines.

### Workout and routine analysis

A single workout can be summarized by duration, set count, volume, and muscle distribution.

Routines are currently identified by exact workout title rather than by a separate routine table. This supports:

- times performed and last performance;
- historical workout summaries;
- common exercises appearing in most occurrences;
- day-of-week and time-of-day density;
- average and median intervals between occurrences.

Title-based identity is convenient for imported data, but renaming or inconsistently spelling a title fragments its history.

## Import and replacement semantics

The CSV pipeline validates and resolves all source rows before performing destructive writes. Flat set rows are normalized into workouts, exercise occurrences, and sets, then inserted inside one transaction.

A full import currently performs replacement rather than append or merge:

1. delete all rows from `workouts`;
2. rely on cascades to remove dependent occurrences and sets;
3. insert the complete normalized history;
4. commit only when every write succeeds.

Exercise aliases and custom exercise definitions are catalogue setup data and persist independently of a workout import. The import pipeline, schema, and frontend types must be changed together whenever a stored field or constraint changes.

### CSV title resolution and aliases

The Italian CSV exported from Hevy uses Italian exercise names. During import, each source title is matched against `exercise_aliases.alias` (falling back to canonical English `exercises.name`). Because `exercise_aliases.alias` is unique across all exercises, each recognized Italian title resolves unambiguously to a single canonical exercise.

Decoupling aliases into `exercise_aliases` allows multiple alternative or historical names (for example, from earlier Hevy translations) to point to the same exercise without collision, while `is_current = 1` designates the single active name displayed in the UI. When Hevy historically assigned the same Italian translation to distinct exercises, conflicts were resolved during catalogue curation by merging or keeping the primary canonical exercise. See `004_default_exercises_inserts.comments.md` for the full list of audited exercises.

## Exercise catalogue seeding (migrations 003, 004, and 005)

Migration `003_default_muscles_inserts.sql` seeds the `muscles` table with the Italian muscle-group names used throughout the application:

```text
Abduttori, Addominali, Adduttori, Avambracci, Bicipiti, Cardio, Collo,
Corpo intero, Dorsali, Glutei, Parte bassa della schiena,
Parte superiore della schiena, Petto, Polpacci, Quadricipiti,
Spalle, Tendine del ginocchio, Trapezi, Tricipiti, Altro
```

Migration `004_default_exercises_inserts.sql` seeds the `exercises` and `exercise_muscles` tables. The exercise data was sourced and cross-referenced from a decompiled Hevy APK, which made it possible to populate `hevy_id`, `exercise_type`, and `equipment` with high accuracy. Each exercise INSERT specifies all columns:

```sql
INSERT INTO exercises (
    name, equipment, video, thumbnail,
    exercise_type, volume_doubling_supported,
    hundred_percent_bodyweight_exercise, comparable_exercise,
    hevy_id, category
) VALUES (...);
```

Some exercises required manual auditing; refer to `004_default_exercises_inserts.comments.md` for the full record of removals, merges, and corrections applied to the default dataset.

Migration `005_default_aliases.sql` seeds the `exercise_aliases` table. It populates Italian translations for canonical exercises, distinguishing between current preferred names (`is_current = 1`) and historical or alternative variations (`is_current = 0`) for backwards compatibility with older CSV exports:

```sql
-- Preferred current translation (used for UI display and matching)
INSERT INTO exercise_aliases (exercise_id, alias, is_current)
VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Barbell)'), 'Panca Piana (Bilanciere)', 1);

-- Historical / alternate alias (supports legacy CSV imports)
INSERT INTO exercise_aliases (exercise_id, alias, is_current)
VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Raise (Dumbbell)'), 'Aperture Laterali (Manubrio)', 0);
```

## Indexing strategy

Indexes are defined separately from the schema migration so their performance role is explicit. The current index set accelerates:

- global workout date ranges;
- routine history by title and time;
- latest routine completion;
- exercise-specific workout history;
- reverse lookup from muscle to exercises;
- bodyweight-as-of-date lookup;
- preferred alias uniqueness per exercise (`idx_exercise_aliases_one_current` on `exercise_aliases(exercise_id)` where `is_current = 1`).

SQLite already creates indexes for primary keys and unique constraints. In particular, the uniqueness of `(workout_exercise_id, set_index)` already supports retrieving all sets for one occurrence, so a second index on `sets(workout_exercise_id)` would be redundant.

Indexes improve reads by avoiding full scans and can satisfy ordering directly, but they do not make raw insertion faster. Every insert, update, and delete must also maintain each applicable index. This matters most for `sets`, which is expected to become the largest and most frequently written table. New indexes should therefore be justified with representative data and `EXPLAIN QUERY PLAN`, not added for every filterable column.

## Triggers

The database employs triggers to enforce cross-table naming invariants between `exercises` and `exercise_aliases` that cannot be modeled by simple unique constraints.

Specifically, triggers prevent an `alias` from ever exactly matching a canonical `exercises.name`, and vice versa, during both inserts and updates:

- `prevent_alias_matching_exercise_name` (On insert to `exercise_aliases`)
- `prevent_alias_update_matching_exercise_name` (On update to `exercise_aliases`)
- `prevent_exercise_name_matching_alias` (On insert to `exercises`)
- `prevent_exercise_name_update_matching_alias` (On update to `exercises`)

These ensure that the resolution of a CSV title to a canonical exercise is never ambiguous between an English base name and an Italian alias.

## Current challenges and design boundaries

### Measurement comparability

The common set table accepts strength, repetition, duration, and distance work, but those profiles do not share one universal workload or PR metric. Volume is deliberately limited to meaningful kilogram-repetition cases. Endurance analysis will require separate concepts such as duration, distance, pace, and possibly best effort over standardized distances or time windows.

### Bodyweight ambiguity

Some bodyweight exercises count towards volume calculations while others don't. This is the case of wether all of the bodyweight is actually lifted during the execution. This is captured by the `hundred_percent_bodyweight_exercise` field of the exercises table. This improves consistency with the hevy application as the field (for default inserts at least) is derived from the decompiled apk.

### Historical exercise classification

With `exercise_type` as the authoritative classification, PR and volume logic do not need to infer type from the presence or absence of `weight_kg` in historical sets. This prevents the ambiguity where a forgotten weight value would cause a weighted exercise to appear reps-only. The PR system may rely on the `exercise_type` for exercise PR type evaluation.

### Imported identity

CSV exercise titles must be resolved to canonical exercise IDs. Aliases in `exercise_aliases` make repeat imports deterministic across different Hevy versions and translations, while `source_title` preserves provenance. Once a new source title is committed as a catalogue mapping, remapping it casually could reinterpret historical imports.

### Routine identity

Exact titles are a practical first identifier, not a permanent domain identity. A future routine table could separate a routine's stable identity from its displayed name and from individual workout executions.

### Analytical cost

PR and best-performance queries use window functions and may sort substantial histories. Indexes reduce the rows reached through joins and date filters, but cannot eliminate every ranking step. If histories become very large, materialized summaries or incremental PR tables may be more effective than continually adding broad indexes.
