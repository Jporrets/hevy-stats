# PR System Rules

The PR system assigns different personal-record metrics depending on `exercise_type`.

## PR types

| Exercise type     | PRs                |
| ----------------- | ------------------ |
| `weight_reps`     | `weight`, `volume` |
| `bodyweight_reps` | `reps`             |
| `reps_only`       | `reps`             |
| Other types       | none currently     |

PR eligibility is determined by the exercise catalogue, not by which set fields happen to be populated.

## Weight PR

For `weight_reps` exercises:

```text
weight PR = highest weight_kg
```

Only sets with:

```text
weight_kg > 0
reps > 0
```

are considered.

## Volume PR

For `weight_reps` exercises:

```text
volume PR = weight_kg × reps
```

Bodyweight exercises may contribute to aggregate volume calculations, but they do not currently receive volume PRs.

## Repetition PR

For:

```text
bodyweight_reps
reps_only
```

the PR is:

```text
reps PR = highest reps
```

## Tie-breaking

If two PR candidates have the same value, the earliest achievement wins.

Current ordering is:

```text
1. highest PR value
2. earliest workout start time
3. lowest workout id
4. lowest exercise position within workout
5. lowest set id
```

This preserves the first time the PR was achieved.

## Date filtering

PR queries may use an exclusive upper bound:

```text
workout.start_time < upperBoundDate
```

Passing no upper bound considers the entire history.

## Estimated 1RM

Estimated 1RM applies only to `weight_reps` exercises.

Eligible sets must have:

```text
weight_kg > 0
reps between 1 and 9
set_type IN ('normal', 'failure')
```

The supported estimates are:

```text
Epley    = weight × (1 + reps / 30)
Brzycki  = weight × 36 / (37 - reps)
Lombardi = weight × reps^0.1
```

When RPE is present:

```text
RIR = 10 - RPE

RPE-adjusted e1RM
    = weight × (1 + (reps + RIR) / 30)
```

For each repetition count, the heaviest eligible set is used. If weights tie, the most recent set wins.

## Best set by repetitions

For `weight_reps`, the system can also return the heaviest recorded set for each repetition count.

Tie-breaking is:

```text
1. highest weight
2. most recent workout
```

## Current limitations

The PR system does not currently define PRs for:

```text
bodyweight_assisted_reps
distance_duration
duration
floors_duration
short_distance_weight
steps_duration
```

These exercise types require separate metric-specific PR rules before they should be included.
