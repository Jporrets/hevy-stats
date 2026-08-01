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
    BM[body_measurements] -. bodyweight at workout time .-> S
```

A workout contains ordered **exercise occurrences**, and each occurrence contains ordered sets. An occurrence is separate from an exercise definition: the same exercise may appear in many workouts, or more than once in a single workout.

## Why the database is structured this way

The model separates reusable reference data from recorded history:

- `exercises` and `muscles` describe the exercise catalogue.
- `exercise_muscles` describes which muscles an exercise targets and whether each target is primary or secondary.
- `workouts`, `workout_exercises`, and `sets` preserve what the user actually performed.
- `body_measurements` stores a dated physical-measurement history used independently and in bodyweight volume calculations.
- `settings` stores application configuration as key/value data without coupling it to the training model.

This separation avoids duplicating exercise metadata on every imported set, supports catalogue corrections without rewriting workout history, and makes aggregate analysis possible at workout, exercise, muscle, routine, and date-range levels.

## Schema overview

| Table               | Responsibility                                                                        | Important constraints                                                               |
| ------------------- | ------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| `settings`          | Application key/value configuration.                                                  | Unique `key`.                                                                       |
| `muscles`           | Canonical muscle catalogue.                                                           | Unique `name`.                                                                      |
| `exercises`         | Canonical exercise catalogue, equipment, media, and optional imported-language alias. | Unique `name` and `alias`.                                                          |
| `exercise_muscles`  | Many-to-many exercise-to-muscle mapping.                                              | One row per exercise/muscle pair; role is `primary` or `secondary`.                 |
| `workouts`          | One completed training session.                                                       | `end_time >= start_time`.                                                           |
| `workout_exercises` | One ordered occurrence of an exercise inside a workout.                               | Unique position within each workout.                                                |
| `sets`              | One performed set and its measurements.                                               | Unique set index within an exercise occurrence; valid measurement profile required. |
| `body_measurements` | Dated bodyweight, body-fat, and circumference history.                                | Unique date; source is `manual` or `import`; values cannot be negative.             |

### Reference catalogue

`exercises.name` is the canonical name. `exercises.alias` currently supports an imported Italian title and is also used during CSV title resolution. `workout_exercises.source_title` preserves the title present in the source data, even after it has been mapped to a canonical `exercise_id`.

An exercise can target multiple muscles through `exercise_muscles`. The role is deliberately limited to:

- `primary`: full contribution in muscle-exposure analysis;
- `secondary`: half contribution in the current analysis model.

The role is analytical metadata, not a physiological claim about an exact percentage of work performed.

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

For a weighted set, volume is:

```text
weight_kg * reps
```

For a reps-only set whose exercise equipment is `Bodyweight`, volume is:

```text
bodyweight at workout time * reps
```

Duration-only, distance-only, and distance-plus-duration sets do not currently contribute to volume load. This is intentional: adding unrelated units to kilogram-repetitions would produce a number without a coherent interpretation.

Bodyweight volume is useful for workload summaries, but it does not necessarily define how bodyweight personal records should be ranked. A user's changing body mass should not automatically replace a better repetition performance.

### Strength and personal records

Weighted exercise history supports:

- best weight for each repetition count;
- estimated one-repetition maximum using Epley, Brzycki, Lombardi, and optional RPE-aware formulas;
- maximum single-set weight;
- maximum single-set volume.

The RPE-aware estimate is available only when RPE was recorded. Missing RPE is not fabricated; the non-RPE estimates remain available.

The intended PR interpretation is:

- weight and volume PRs for explicit weight-plus-reps performances;
- repetition PRs for bodyweight and other reps-only performances;
- no duration or distance PRs yet.

The current PR query classifies an exercise from its historical set data and does not yet implement every equipment-aware rule above. Duration, distance, pace, and combined endurance records remain planned work.

### Muscle exposure

Muscle analyses attribute each performed set through `exercise_muscles`:

```text
primary role   = 1.0 set or 1.0x volume
secondary role = 0.5 set or 0.5x volume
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

Title-based identity is convenient for imported data, but renaming or inconsistently spelling a title fragments its history. A dedicated routine entity may be appropriate if routines later need stable identity, versioning, or editable templates.

## Import and replacement semantics

The CSV pipeline validates and resolves all source rows before performing destructive writes. Flat set rows are normalized into workouts, exercise occurrences, and sets, then inserted inside one transaction.

A full import currently performs replacement rather than append or merge:

1. delete all rows from `workouts`;
2. rely on cascades to remove dependent occurrences and sets;
3. insert the complete normalized history;
4. commit only when every write succeeds.

Exercise aliases and custom exercise definitions are catalogue setup data and can persist independently of a failed workout import. The import pipeline, schema, and frontend types must be changed together whenever a stored field or constraint changes.

## Indexing strategy

Indexes are defined separately from the schema migration so their performance role is explicit. The current index set accelerates:

- global workout date ranges;
- routine history by title and time;
- latest routine completion;
- exercise-specific workout history;
- reverse lookup from muscle to exercises;
- bodyweight-as-of-date lookup.

SQLite already creates indexes for primary keys and unique constraints. In particular, the uniqueness of `(workout_exercise_id, set_index)` already supports retrieving all sets for one occurrence, so a second index on `sets(workout_exercise_id)` would be redundant.

Indexes improve reads by avoiding full scans and can satisfy ordering directly, but they do not make raw insertion faster. Every insert, update, and delete must also maintain each applicable index. This matters most for `sets`, which is expected to become the largest and most frequently written table. New indexes should therefore be justified with representative data and `EXPLAIN QUERY PLAN`, not added for every filterable column.

## Current challenges and design boundaries

### Measurement comparability

The common set table accepts strength, repetition, duration, and distance work, but those profiles do not share one universal workload or PR metric. Volume is deliberately limited to meaningful kilogram-repetition cases. Endurance analysis will require separate concepts such as duration, distance, pace, and possibly best effort over standardized distances or time windows.

### Bodyweight ambiguity

Bodyweight is contextual rather than stored on every set. Looking up the latest known measurement avoids duplication and supports historical estimates, but missing measurements produce incomplete volume. Bodyweight volume and bodyweight PR ranking also answer different questions and must remain separate.

### Historical exercise classification

A forgotten weight value can make a normally weighted set appear reps-only. Conversely, an exercise may legitimately transition between bodyweight and externally loaded forms. PR classification should eventually use exercise metadata and explicit performance profiles rather than infer everything from whether any historical set contains weight.

### Imported identity

CSV exercise titles must be resolved to canonical exercise IDs. Aliases make repeat imports deterministic, while `source_title` preserves provenance. Once a new source title is committed as a catalogue mapping, remapping it casually could reinterpret historical imports.

### Routine identity

Exact titles are a practical first identifier, not a permanent domain identity. A future routine table could separate a routine's stable identity from its displayed name and from individual workout executions.

### Analytical cost

PR and best-performance queries use window functions and may sort substantial histories. Indexes reduce the rows reached through joins and date filters, but cannot eliminate every ranking step. If histories become very large, materialized summaries or incremental PR tables may be more effective than continually adding broad indexes.
