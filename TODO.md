npm run tauri dev
npm run tauri android dev

Uses prime Vue for components

# Before build

- [ ] We handle more than one alias per exercise, which means we can support legacy translations or legacy names for a given exercise. This is useful because the hevy team may at any time decide to change the exercise name or translation. It adds a layer of difficulty for the user who is using custom exercises: he may not realise that he is linking it to a hevy exercise and not creating a custom one. There is no way of knowing beforehand that an exercise is actually meant to be custom. The button for a custom exercise is quite hidden actually, which reduces user chance of getting it right.

- [ ] Centralize date manipulation scripts, a change in one could result in another page not working. e.g: If ever changing trendData label in Home.vue, it would break the TrendLineChart.vue chart. -- Moreover, of high importance, we should not handle the fact that data might not be syncronized at all. Therefore the app should not treat today as the last day of comparison for things. It should use lastdayofinsertions (or smth similar) instead. This is relevand for example in charts. They count today as the last day, for example when showing the {in corso} step: today sohuld not make this timeperiod the {in-corso} one but the last day of sync. A warning should appear in the homepage or somewhere. -- Moreover, the dashboard.vue file displays data for the current month as though it is finished. It should show somehow that data is partial since the month is not over yet.

- [x] Should properly audit the functionality of the exercises.vue view in regard to the datatable, does it show every type of record? Is it allowing for the new types of exercise_types volume and prs. at any rate, a general audit is needed.

- [ ] Centralize countwarmups -- done, now there should be a setting to count it or not and we should save this setting somewhere.

- [ ] dashboardService has sql, move -- possible not the only service

- [ ] Should check that volume chart is Routines.vue is rendering correct data.

- [ ] What muscles am I training the most? Chart showing muscles trained most in dashboard.

- [ ] Centralize KPI types and check if any logic can be centralized.

- [ ] Whenever we have date selection stuff, we should have marked days that have workouts on them

- [ ] The user may create an exercise and input the mistaken exercise_type field. This will work. It will only break during actual stats and generic queries where the expectation of an exercise_type is not met. There is no dB TRIGGER to prevent this.s

- [ ] While importing data, if if fails it will show a toast saying "Your data has not been touched." This is not correct and data may be removed. What is happening? Is a transaction happening correctly?

## NEW TODO

- [ ] Load the dB with more fields for better app maintanability. EG hasVolume...

- [x] warn user that measurements have to be kg, cms, and km.

- [ ] Improve viz of data other than weight and bodyfat in Measurements.vue

- [x] update agents.md

- [ ] Generally, audit charts

- [ ] Handle chart resolution

- [x] Estrai dalle view cose che dovrebbero essere components per renderle più modificabili: e.x. Nel Drawer di History.vue, la sezione con i set di un esercizio dovrebbe essere un component

- [x] Implementa bene nelle view i PR, se una serie è un pr, workout devono far vedere i pr ecc

- [ ] Should clear vars after csv insertion to keep light.

- [ ] Should allign every view to primevue components, like Home.vue and such. many are not using it.

- [ ] Should fix AI slop in some views, for ex Routines.vue's script.

- [ ] The missing data inside Exercises.vue's drawer's progression stage e1rm (eg Panca piana 1yr) is because e1rm filters out warmup sets, is this intended?

- [ ] Exercises.vue's drawer's progression breaks for non weight exercises.

- [ ] handle cases where fields of somethings are not present: eg no thumbnail for exercise

- [x] UPDATE UI SHOWING "SERIE" NEW TYPES

- [ ] resolve strenghtAnalysisRepository comments.

- [x] Should warn the user that "short_distance_weight" is not handled correctly by the export csv: there is a rounding error in the import csv: the number exported is rounded up to the second decimal value, no more. So 25meters in the app becomes 0.3 in the export csv. There is no way to know.

## Known import issues:

- When importing an italian csv the application itself translates two exercises that are different in english with the same italian translation. This practically obfuscates the exercise: there is no way of knowing beforehand if the exercise was one or the other, since the only field to validate that is the actual name, which the csv returns in italian. Possible solution: use an english csv import. Possible solution2: make the two exercises one effectively for the application, it would cause user distress only if he was performing those two exercises and cared about the separation of the two. Note: study wether the two solutions may coexist. ----- The current solution is: an exercise_aliases table that handles multiple possible aliases, while retaining alias uniqueness; current and historical aliases are stored for compatibility.

## NOTES

- We should use tailwind for the layout of components within the views. It will only be responsible for layout as the visual design is already owned by primevue.

- Note that when you insert a set with weight 0 hevy interprets it as null. BIG MISTAKE ON THEIR PART.

- csv fuckup: sets are ordered from newest to oldest (oldest last item). But within a workout,
  exercises and sets are ordered from oldest to newest (last executed set is last within a workout).

- SQL queries by date are inclusive at start and exclusive at the end of period.
- Many SQL queries may return null especially when we filter by start and end date. Add that to return types. (bit like workoutIntervalStats function)
- The current handling of measurements inserts and deletes means that only one measurement per day can be added. The UI must extensively adress this fact. It will have to warn the user that it can add only one a day. It should allow for different measures to count as edits. so on. If the user edits an import it should be set as manual

## Exercises: bodyweight and volume, prs and such.

Currently dB enforces these combinations:
Allowed measurement profiles:

- Weight + Reps (e.g. Bench Press)
- Reps only (e.g. Pull Up, Crunch)
- Duration only (e.g. Plank)
- Distance only (e.g. Walk)
- Distance + Duration (e.g. Running, Cycling)

Allowed equipment categories (lowercase strings in DB and frontend):

- `barbell`
- `dumbbell`
- `kettlebell`
- `machine`
- `none` (pure bodyweight / no apparatus)
- `other`
- `plate`
- `resistance_band`
- `suspension`
- `cable` (cable machines; custom addition, note singular form `cable` rather than `cables`)

The following invariants are enforced:

- At least one measurement must be present.
- Weight always requires reps.
- Weight cannot be combined with distance or duration.
- Reps cannot be combined with distance or duration.

Volume is computed only for meaningful kilogram-repetition profiles:

- `weight_reps`: `weight_kg × reps` when weight is recorded.
- Flagged `bodyweight_reps` and `reps_only`: bodyweight at the workout time × reps.
- `bodyweight_assisted_reps`: `(bodyweight at the workout time − assistance_kg) × reps`, never below zero.
- All other exercise types contribute zero to volume.

Personal records are driven by the catalogue `exercise_type`, not by whether a historical set happened to have a weight. `weight_reps` produces weight and single-set-volume PRs; `bodyweight_reps` and `reps_only` produce repetition PRs. Duration and distance exercise types do not have PR metrics.

## TODO OLD

are supersetIDs numbers or strings? zod can only validate numbers as of now

should keep track of number of imports (3 over time of app existance) and some metadata.

FILE STATS

HOW TO SHOW UI THAT EXERCISE IS ADDED WHILE STILL ALLOWING TO SELECT OTHERS

When inserting new custom ex: do not remove treenode stuff cuz its ui ux mistake; should fill it up temporarily. SOLUTION: Insert and DO NOT map again the csv; rather, insert custom exercise and programatically check insertion in treeSelect, as if you are adding a new alias?

When inserting new custom exercise, alias should be csv name and name user defined or vice versa (better).

FIX TOAST

// We currenlty do not enforce a "strong" check of equipment by constricting it to EquipmentType. in dbTypes.ts

NOT ALLOW USERS TO SELECT SAME EXERCISE IN VALIDATION

USE FORM IN TREE SELECT??

When user de selects from treeSelect it does not update completion status.

Checker for missing mappings, right now since "When user de selects from treeSelect it does not update completion status. " it wont always check (ui level)

duplicates exercise id checker

mapCsvExercises ISSUE: if two titles point to the same exercise (eng first then ita when translation is there) you get two ids that are the same

// For android, because of fs plugin, eventually add (and check cuz these permissions seem to be old)
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
In manifest.xml
//
