# Comments about 004_default_exercises_inserts

The exercises table has been updated following the inspection of a decompilation of a version of hevy apk. Several new exercises were added, alongside new fields for the actual table. This has made it very easy to link names to their italian translation and added fields that will help efforts to calculate stats more seamlessly with the hevy application.

Some exercises have been manually audited: here is a list of them, alongside the reasons for their removal from the default inserts.

## Reasons for the removal of exercises

- Bulgarian Split Squat: Does not exist in the application, barbell and dumbbell versions are supported instead.
- Cable Core Palloff Press: substituted with Cable Core Pallof Press (one f), else is same.
- Side Lying External Rotation: not present inside the application, found in the original online dB.
- Shoulder Press (Dumbbell): Its hevy-app alias is the same as 'Overhead Press (Dumbbell)' (both aliases are 'Lento in Avanti (Manubrio)' which conflict with the database setup where aliases should be unique), meaning that there is a conflict. It was decided to keep the former.
- Behind the Back Bicep Wrist Curl (Barbell): name is mistaken, replaced by 'Behind the Back Wrist Curl (Barbell)' (as of 9/11/26)

- Farmers Walk (Distance Duration): was found in decompiled.js ; reason: not found in dev phone app. Record is therefore not present.

## Record of removed exercises

- This exercise is a legacy exercise and needs removing/auditing
  INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bulgarian Split Squat', 'Affondo Bulgaro', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22901201-Dumbbell-Bulgarian-Split-Squat-(female)_Thighs.mp4', '/assets/thumbnails/Bulgarian Split Squat.jpg');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

- This exercise is a legacy exercise and needs removing/auditing
  INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Core Palloff Press', NULL, 'Cable', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12021201-Cable-horizontal-Pallof-Press_waist.mp4', '/assets/thumbnails/Cable Core Palloff Press.jpg');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

- This exercise is a legacy exercise and needs removing/auditing
  INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Side Lying External Rotation', NULL, 'Dumbbell', NULL, '/assets/thumbnails/Side Lying External Rotation.jpg');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Side Lying External Rotation'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

- This was commented out
  INSERT INTO exercises (name, alias, equipment, video, thumbnail, exercise_type, volume_doubling_supported, hundred_percent_bodyweight_exercise, comparable_exercise, hevy_id, category) VALUES ('Shoulder Press (Dumbbell)', 'Lento in Avanti (Manubrio)', 'dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04051201-Dumbbell-Seated-Shoulder-Press_Shoulders.mp4', '/assets/thumbnails/Shoulder Press (Dumbbell).jpg', 'weight_reps', 1, 0, 0, '878CD1D0', NULL);
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

- THIS EXERCISE IS A LEGACY EXERCISE AND NEEDS REMOVING/AUDITING
  INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Behind the Back Bicep Wrist Curl (Barbell)', 'Curl di Polsi Dietro la Schiena (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/63651201-EZ-Barbell-Standing-Back-Wrist-Curl_Forearms_.mp4', '/assets/thumbnails/Behind the Back Bicep Wrist Curl (Barbell).jpg');
  INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Behind the Back Bicep Wrist Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'primary');
