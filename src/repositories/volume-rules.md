# Volume Calculation Rules

Volume is calculated per set:

```text
volume = effective load × reps
```

The effective load depends on `exercise_type` and, where relevant, `hundred_percent_bodyweight_exercise`.

## Rules

| Exercise type              | Condition                                 | Volume                                   |
| -------------------------- | ----------------------------------------- | ---------------------------------------- |
| `weight_reps`              | `weight_kg` present                       | `weight_kg × reps`                       |
| `short_distance_weight`    | `weight_kg` and `distance_km` present     | `weight_kg × (distance_km × 1000)`       |
| `bodyweight_reps`          | `hundred_percent_bodyweight_exercise = 1` | `max(bodyweight + weight_kg, 0) × reps`  |
| `bodyweight_reps`          | `hundred_percent_bodyweight_exercise = 0` | `max(weight_kg, 0) × reps`               |
| `reps_only`                | `hundred_percent_bodyweight_exercise = 1` | `bodyweight × reps`                      |
| `bodyweight_assisted_reps` | —                                         | `max(bodyweight - assistance, 0) × reps` |
| Any other case             | —                                         | `0`                                      |

For `reps_only`, if `hundred_percent_bodyweight_exercise = 0`, volume is `0`.

For `bodyweight_assisted_reps`, `sets.weight_kg` represents assistance.

For `bodyweight_assisted_reps` and `bodyweight_reps`, the volume total can never be below zero.

## Bodyweight lookup

Use the latest non-null bodyweight recorded at or before the workout:

```sql
WHERE bm.weight_kg IS NOT NULL
  AND bm.date <= w.start_time
ORDER BY bm.date DESC
LIMIT 1
```

If no valid bodyweight exists, treat bodyweight as `0`.

## Missing values

- Missing `reps` → volume `0`.
- Missing `weight_kg` for `weight_reps` → volume `0`.
- Missing `weight_kg` or `distance_km` for `short_distance_weight` → volume `0`.
- Missing assistance for `bodyweight_assisted_reps` → assistance `0`.
- Assisted effective load is clamped to `0`.

## Warm-ups

Warm-up sets use the same rules and may optionally be excluded.

## Muscle volume

Muscle-specific volume applies:

```text
primary   = 1.0 × volume
secondary = 0.5 × volume
```
