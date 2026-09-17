npm run tauri dev
npm run tauri android dev

Uses prime Vue for components

## NEW TODO

- [ ] Properly update dB based on extracted schema. ~/Projects/temp/hackedExercises.csv is the reference working file. At the end, it should be checked: usure wether it was parsed correctly from ~/Projects/temp/temp/output.js and it this output.js contains every instance of exercise and if it's correct. Original source file is ~/Projects/temp/temp/decompiled.js

- [x] Body measurements input.

- [x] dB README

- [x] Handling of bodyweight exercises.

- [x] Better sql indexing based off of funcs

- [x] PRsystem needs a function to calc prs, e1rm are not the same.

- [x] stats on equipment type

- [ ] Handle chart resolution

- [ ] Estrai dalle view cose che dovrebbero essere components per renderle più modificabili: e.x. Nel Drawer di History.vue, la sezione con i set di un esercizio dovrebbe essere un component

- [ ] Implementa bene nelle view i PR, se una serie è un pr, workout devono far vedere i pr ecc

- [ ] Avvisa utnte che il csv di esporto deve essere in italiano.

- [ ] Should clear vars after csv insertion to keep light.

- [x] Allign weektime charts in routine and dahsboad to converge to dashboard.

- [ ] Should allign every view to primevue components, like Home.vue and such. many are not using it.

- [ ] Should fix AI slop in some views, for ex Routines.vue's script.

- [ ] The missing data inside Exercises.vue's drawer's progression stage e1rm (eg Panca piana 1yr) is because e1rm filters out warmup sets, is this intended?

- [ ] Exercises.vue's drawer's progression breaks for non weight exercises.

- [x] Volume charts should converge in Home.vue, Routines.vue

- [ ] Should check that volume chart is Routines.vue is rendering correct data.

- [ ] correctly handle the display of supersets and that in the UI.

- [ ] What muscles am I training the most? Chart showing muscles trained most in dashboard.

- [ ] dB 004_def_exer should be alphabetically ordered

- [ ] handle cases where fields of somethings are not present: eg no thumbnail for exercise

- [ ] Check equipment field in exercises. What is equipment_category? Do we use Cables?

- [x] To fix translation continuity issues with the csv import pipeline, the dB should be updated to allow the user to input their alias which could be different from the decompiled sourced one. Meaning that one exercise may have more than one alias: one should be the priority, others used only for linking purposes. Fuzzy search would only work as a suggestion tool.

- [x] audit indexes after dB updates.

- [ ] The user may create an exercise and input the mistaken exercise_type field. This will work. It will only break during actual stats and generic queries where the expectation of an exercise_type is not met. There is no dB TRIGGER to prevent this. Suggested workflow: query the dB for an exercise per type and then get the expected export csv type and enforce it. -- Note: the current dev_workouts.csv suggests that bodyweights_reps exercises that have weights attached should count towards volume calculations as weight \* reps, as if the bodyweight was not a factor, thus overriding the bodyweight_reps field. This needs further inspections, such as searching thru the big export csv for bodyweight_reps exercises and inspecting the volume calculation.

temp:
+--------------------------+------------------------------------------+
| exercise_type | name |
+--------------------------+------------------------------------------+
| bodyweight_assisted_reps | Chest Dip (Assisted) |
| bodyweight_reps | Back Extension (Weighted Hyperextension) |
| distance_duration | Cycling |
| duration | Aerobics |
| floors_duration | Stair Machine (Floors) |
| reps_only | Ab Scissors |
| short_distance_weight | Farmers Walk |
| steps_duration | Stair Machine (Steps) |
| weight_reps | 21s Bicep Curl |
+--------------------------+------------------------------------------+

NOTES to include in commit: sets dB CHECKS have been audited to allow new set types to fit in.

TODO: update dB readme. The new allowed types need to be handled by the rest of the application. handle case of bodyweight exercises that have hundred% = 0. but have weight so volume counts.
The data reveals (after further inspection) new rules for volume regarding "bodyweight_reps":

- If exercise type is "bodyweight_reps" and "hundred_percent_bodyweight_exercise" = 1; total weight is (bodyweight + weight).
- If exercise type is "bodyweight_reps" and "hundred_percent_bodyweight_exercise" = 0; total weight is only weight.

The data reveals the rule for exercise type = "bodyweight_assisted_reps":

- The total weight is (bodyweight - weight (found in the csv as positive)); can't be less than 0. That total weight is used for volume calculation.

The data reveals the rule for exercise_type = "short_distance_weight":

- The volume equals weight*kg * distance*km but converted to meters. So eg 10kg * 25m. This renders volume. Therefore, distance_km has to be converted.
  Note that there is a rounding error in the import csv: the number exported is rounded up to the second decimal value, no more. So 25meters in the app becomes 0.3 in the export csv. There is no way to know.

******\******* UPDATE UI SHOWING SERIE NEW TYPES

---

- [ ] Inspect volume_doubling_supported field in the dB. Possibility: the field is a legacy field for dumbbell exercises exercises. Now the app simply suggests user to input double the weight.

- [ ] Properly handle fields volume_doubling_supported and hundred_percent_bodyweight_exercise during custom insertion of an exercise. The value is, as of now, suspected to be not inferable: we will have to ask the user to input the value. Currently those values are defaulted to 0, which will lead to unintended behaviour. --After audit, update migrations readme

- [ ] make use of rust side strsim.

- [ ] does the assisted bodyweight volume maths work? Is the export csv weight field positive or negative in this case?

- [ ] resolve strenghtAnalysisRepository comments.

- [ ] Remove moronic error handling in History.vue, where the error is not console logged but shown to the user as is.

- [ ] Should warn the user that "short_distance_weight" is not handled correctly by the export csv: there is a rounding error in the import csv: the number exported is rounded up to the second decimal value, no more. So 25meters in the app becomes 0.3 in the export csv. There is no way to know.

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
