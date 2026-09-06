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

Still to implement:

Therefore, a solution could be: we compute volume as normal if we have (weight, reps). If the exercise has bodyweight equipment, then reps \* bodyweight at time. Other kinds dont count towards volume computation. // IMPLEMENTED

In the case of prs, it gets a bit more complicated: we count volume and weight prs for (weight, reps) combos. we count reps prs for bodyweight (dont matter if if you gain or lose weight) and general work that dont have weight or is in bodyweight exercise type (equipment = bodyweight). Currently, no options for duration or distance prs.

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
