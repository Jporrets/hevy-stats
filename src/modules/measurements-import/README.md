# Measurements CSV import

This module imports a Hevy body-measurements CSV into SQLite. It is deliberately separate from the sets importer: there is no exercise resolution or normalization phase because each CSV row maps directly to one `body_measurements` record.

## Pipeline

```text
CSV file path
  -> getMeasurementRawData()
  -> Papa Parse + per-row validation
  -> parsedCsvMeasurement[]
  -> importMeasurementsCsv()
  -> insertCsvMeasurementData()
  -> body_measurements
```

`getMeasurementRawData(path)` reads the file once and returns both the validated rows and Tauri file statistics. `importMeasurementsCsv(rows)` persists only already-validated rows.

## Supported CSV format

The parser trims headers and values. The `date` column is required; all measurement columns are optional. A blank physical row, a row with only a date, or duplicate normalized timestamps makes the entire file invalid.

```csv
date,weight_kg,fat_percent,neck_cm,shoulder_cm,chest_cm,left_bicep_cm,right_bicep_cm,left_forearm_cm,right_forearm_cm,abdomen_cm,waist_cm,hips_cm,left_thigh_cm,right_thigh_cm,left_calf_cm,right_calf_cm
"29 mag 2026, 17:46",72.4,15.8,,,,,,,,,,,,,,
```

The date must use the Italian Hevy-style format `D mon YYYY, HH:mm`, for example `29 mag 2026, 17:46`. Supported month abbreviations are `gen`, `feb`, `mar`, `apr`, `mag`, `giu`, `lug`, `ago`, `set`, `ott`, `nov`, and `dic`. The importer stores it as `YYYY-MM-DD HH:mm:00`.

| CSV column | Database column |
| --- | --- |
| `date` | `date` |
| `weight_kg` | `weight_kg` |
| `fat_percent` | `fat_percent` |
| `*_cm` | matching snake-case `*_cm` column |

The `body_measurements.date` column is unique. Empty cells are represented as SQL `NULL`. The database additionally requires non-negative measurements and limits `fat_percent` to 0–100.

## Write semantics

Each measurement has a source: `manual` or `import`. The importer runs one transaction that deletes only records with `source = 'import'`, then imports the CSV as `source = 'import'`. It never modifies workout, exercise, set, or manual measurement data.

If an imported timestamp conflicts with a manual measurement, `ON CONFLICT(date) DO NOTHING` preserves the manual value and skips that CSV record. The returned `MeasurementImportResult` reports the number of records removed, inserted, and preserved so a future UI can explain this outcome.

### Date identity

The unique identity is the full normalized timestamp (`YYYY-MM-DD HH:mm:00`), not a calendar day. A manual value therefore wins only when it has the exact same timestamp. If the product later needs one measurement per day, the schema and normalization policy must be changed together.

## Current integration and maintenance notes

- The caller should show a source-aware re-import warning and only call `importMeasurementsCsv()` after `getMeasurementRawData()` has completed successfully.
- Validate required headers, invalid numeric text, and calendar-valid dates before any database write.
- Use a new numbered SQL migration whenever changing `body_measurements`; changing an already-applied migration does not update existing user databases.
- Keep `csvRowSchema.ts`, `csvValidationService.ts`, the database type, SQL migration, repository SQL, UI, and tests in sync when adding a field.
- The module has no UI integration or automated tests yet. Add success, rollback, duplicate-date, malformed-header, invalid-number, invalid-date, and empty-row coverage before exposing the import action.
