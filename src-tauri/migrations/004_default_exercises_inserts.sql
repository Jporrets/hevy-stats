INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('21s Bicep Curl', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00311201-Barbell-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00311201-Barbell-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = '21s Bicep Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ab Scissors', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/62141201-Lying-Scissors-Cross-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/62141201-Lying-Scissors-Cross-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ab Scissors'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ab Wheel', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08571201-Wheel-Rollout_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08571201-Wheel-Rollout_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ab Wheel'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Aerobics', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Aerobics'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Air Bike', NULL, 'Machine', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38931101-Assault-Bike-Run_Cardio_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Air Bike'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Arnold Press (Dumbbell)', 'Arnold Press (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02871201-Dumbbell-Arnold-Press-II_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02871201-Dumbbell-Arnold-Press-II_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Arnold Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Arnold Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Around The World', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02881201-Dumbbell-Around-Pullover_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02881201-Dumbbell-Around-Pullover_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Around The World'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Around The World'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Around The World'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Around The World'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Assisted Pistol Squats', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23751201-Single-Leg-Squat-with-Support-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23751201-Single-Leg-Squat-with-Support-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Assisted Pistol Squats'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Assisted Pistol Squats'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Assisted Pistol Squats'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Back Extension (Hyperextension)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/18601201-Hyperextension-(VERSION-2)_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/18601201-Hyperextension-(VERSION-2)_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Back Extension (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05731201-Lever-Back-Extension_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05731201-Lever-Back-Extension_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Back Extension (Weighted Hyperextension)', 'Estensione Dorso (Ipertensione con Peso)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57821201-Weighted-Hyperextension-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57821201-Weighted-Hyperextension-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Weighted Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Weighted Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Back Extension (Weighted Hyperextension)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ball Slams', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/75351201-Medicine-Ball-Slam-(VERSION-2)-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/75351201-Medicine-Ball-Slam-(VERSION-2)-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ball Slams'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Band Pullaparts', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/45681201-Resistance-Band-Pull-Apart_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/45681201-Resistance-Band-Pull-Apart_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Band Pullaparts'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Band Pullaparts'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Battle Ropes', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01281201-Battling-Ropes.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01281201-Battling-Ropes_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Battle Ropes'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Behind the Back Bicep Wrist Curl (Barbell)', 'Curl di Polsi Dietro la Schiena (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/63651201-EZ-Barbell-Standing-Back-Wrist-Curl_Forearms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/63651201-EZ-Barbell-Standing-Back-Wrist-Curl_Forearms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Behind the Back Bicep Wrist Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Behind the Back Curl (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/48381201-Cable-Unilateral-Bicep-Curl_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/48381201-Cable-Unilateral-Bicep-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Behind the Back Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Belt Squat (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29501201-Lever-Belt-Squat_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29501201-Lever-Belt-Squat_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Belt Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Belt Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Belt Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Dip', 'Dip su Panca', 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/13991201-Bench-dip-on-floor_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/13991201-Bench-dip-on-floor_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Dip'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Dip'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Dip'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press (Barbell)', 'Panca Piana (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00251201-Barbell-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00251201-Barbell-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01511201-Cable-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01511201-Cable-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Cable)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02891201-Dumbbell-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02891201-Dumbbell-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press (Smith Machine)', 'Panca Piana (Multipower)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07481201-Smith-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07481201-Smith-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press - Close Grip (Barbell)', 'Panca Piana - Presa Stretta (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00301201-Barbell-Close-Grip-Bench-Press_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00301201-Barbell-Close-Grip-Bench-Press_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Close Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Close Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Close Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bench Press - Wide Grip (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01221201-Barbell-Wide-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01221201-Barbell-Wide-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Wide Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Wide Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bench Press - Wide Grip (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bent Over Row (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/38991201-Band-bent-over-row-(male)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38991201-Band-bent-over-row-(male)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Band)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Band)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Band)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Band)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bent Over Row (Barbell)', 'Rematore Inclinato (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00271201-Barbell-Bent-Over-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00271201-Barbell-Bent-Over-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bent Over Row (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02931201-Dumbbell-Bent-Over-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02931201-Dumbbell-Bent-Over-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bent Over Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicep Curl (Barbell)', 'Curl Bicipiti (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00311201-Barbell-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00311201-Barbell-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicep Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicep Curl (Cable)', 'Curl Bicipiti (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01561201-Cable-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01561201-Cable-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicep Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicep Curl (Dumbbell)', 'Curl Bicipiti (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02941201-Dumbbell-Biceps-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02941201-Dumbbell-Biceps-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicep Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicep Curl (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10321201-Lever-Alternate-Biceps-Curl_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10321101-Lever-Alternate-Biceps-Curl_Upper-Arms_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicep Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicep Curl (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10701201-Suspender-Arm-Curl-(female)_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10701201-Suspender-Arm-Curl-(female)_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicep Curl (Suspension)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicycle Crunch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00031201-air-bike-m_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00031201-air-bike-m_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicycle Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bicycle Crunch Raised Legs', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01471201-Bycicle-Twisting-Crunch_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01471201-Bycicle-Twisting-Crunch_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bicycle Crunch Raised Legs'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bird Dog', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/51821201-Bird-Dog-(VERSION-2)-(female)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/51821201-Bird-Dog-(VERSION-2)-(female)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bird Dog'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bird Dog'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bird Dog'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Box Jump', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/71591201-Jump-Box-(female)_Plyometrics_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/71591201-Jump-Box-(female)_Plyometrics_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Jump'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Jump'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Jump'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Jump'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Box Squat (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/49621201-Barbell-Box-Squat_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/49621201-Barbell-Box-Squat_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Box Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Boxing', NULL, 'NULL', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22731101-Boxing-Right-Cross_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Boxing'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Bulgarian Split Squat', 'Affondo Bulgaro', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22901201-Dumbbell-Bulgarian-Split-Squat-(female)_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22901101-Dumbbell-Bulgarian-Split-Squat-(female)_Thighs_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Bulgarian Split Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Burpee', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11601201-Burpee_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11601201-Burpee_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Burpee'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Burpee Over the Bar', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101811201-Burpee-Over-the-Bar-(male)_Plyometrics_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101811201-Burpee-Over-the-Bar-(male)_Plyometrics_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Burpee Over the Bar'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Butterfly (Pec Deck)', 'Farfalla (Pec Deck)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10301201-Lever-Pec-Deck-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10301201-Lever-Pec-Deck-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Butterfly (Pec Deck)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Core Palloff Press', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12021201-Cable-horizontal-Pallof-Press_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12021201-Cable-horizontal-Pallof-Press_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Core Palloff Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Crunch', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01751201-Cable-Kneeling-Crunch_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01751201-Cable-Kneeling-Crunch_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Fly Crossovers', 'Croci ai Cavi', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12691201-Cable-Standing-Up-Straight-Crossovers_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12691201-Cable-Standing-Up-Straight-Crossovers_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Fly Crossovers'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Pull Through', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12061201-Cable-pull-through_hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12061201-Cable-pull-through_hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Pull Through'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Pull Through'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Pull Through'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Twist (Down to up)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12071201-Cable-twist-(down-up)_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12071201-Cable-twist-(down-up)_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Twist (Down to up)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cable Twist (Up to down)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08621201-Cable-twist-(up-down)_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08621201-Cable-twist-(up-down)_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cable Twist (Up to down)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Calf Extension (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23151201-Lever-Rotary-Calf_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23151201-Lever-Rotary-Calf_Calves_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Calf Extension (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Calf Press (Machine)', 'Calf Press (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07381201-Sled-45-Calf-Press_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07381201-Sled-45-Calf-Press_Calves_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Calf Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Dip', 'Dip Petto', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02511201-Chest-Dip_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02511201-Chest-Dip_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Dip (Assisted)', 'Dip Petto (Assistito)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00091201-Assisted-Chest-Dip-(kneeling)_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00091201-Assisted-Chest-Dip-(kneeling)_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Dip (Weighted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17551201-Weighted-Tricep-Dips_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17551201-Weighted-Tricep-Dips_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Fly (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/09131201-Band-Middle-Fly-(female)_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09131201-Band-Middle-Fly-(female)_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Fly (Band)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Fly (Dumbbell)', 'Croci (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03081201-Dumbbell-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03081201-Dumbbell-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Fly (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05961201-Lever-Seated-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05961201-Lever-Seated-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Fly (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Fly (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57371201-Suspension-Fly_Chest-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57371201-Suspension-Fly_Chest-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Fly (Suspension)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Press (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/09201201-Band-Standing-Chest-Press-(female)_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09201201-Band-Standing-Chest-Press-(female)_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Band)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Band)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Band)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Press (Machine)', 'Chest Press (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05771201-Lever-Chest-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05771201-Lever-Chest-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Supported Incline Row (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03271201-Dumbbell-Incline-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03271201-Dumbbell-Incline-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Incline Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Incline Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Incline Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Incline Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Supported Reverse Fly (Dumbbell)', 'Croci Inverse Appoggiato (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03831201-Dumbbell-Reverse-Fly_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03831201-Dumbbell-Reverse-Fly_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Reverse Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Reverse Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chest Supported Y Raise (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/35411201-Dumbbell-Incline-Y-Raise_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/35411201-Dumbbell-Incline-Y-Raise_Shoulders__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Y Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chest Supported Y Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chin Up', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/13261201-Chin-Up_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/13261201-Chin-Up_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chin Up (Assisted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05721201-Lever-Assisted-Chin-Up_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05721301-assisted-chin-up_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Chin Up (Weighted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/41811201-Weighted-Hang-Chin-Up_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29871101-Weighted-Close-Grip-Chin-up-on-Dip-Cage_Back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Chin Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clamshell', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/98491201-Side-Plank-Clamshell-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/98491201-Side-Plank-Clamshell-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clamshell'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clap Push Ups', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12731201-Clap-Push-Up_Plyometrics_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12731101-Clap-Push-Up_Plyometrics_Chest_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clap Push Ups'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clap Push Ups'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clap Push Ups'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clean', NULL, 'Barbell', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15211101-Barbell-Hang-Clean-Below-the-Knees_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clean'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clean and Jerk', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00281201-Barbell-Clean-and-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00281201-Barbell-Clean-and-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clean and Jerk'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clean and Press', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00281201-Barbell-Clean-and-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00281201-Barbell-Clean-and-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clean and Press'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Clean Pull', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15171201-Barbell-Clean-Pull_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15171101-Barbell-Clean-Pull_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Clean Pull'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Climbing', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Climbing'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Concentration Curl', 'Concentration Curl', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02971201-Dumbbell-Concentration-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02971201-Dumbbell-Concentration-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Concentration Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cross Body Hammer Curl', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/16571201-Dumbbell-Cross-Body-Hammer-Curl-(Version-2)_Upper-Arms-FIX.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02981101-Dumbbell-Cross-Body-Hammer-Curl_Forearms_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cross Body Hammer Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cross Body Hammer Curl'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Crunch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02741201-Crunch-Floor-m_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02741201-Crunch-Floor-m_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Crunch (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05951201-Lever-Seated-Crunch-(chest-pad).mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05951201-Lever-Seated-Crunch-(chest-pad)_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Crunch (Machine)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Crunch (Weighted)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/66031201-Weighted-Plate-Lying-Crunch-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/66031201-Weighted-Plate-Lying-Crunch-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Crunch (Weighted)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Curtsy Lunge (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08811201-Dumbbell-Curtsey-lunge-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08811201-Dumbbell-Curtsey-lunge-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Curtsy Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Curtsy Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Curtsy Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Curtsy Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Cycling', NULL, 'Machine', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Cycling'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dead Bug', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/78391201-Dead-Bug-(VERSION-3)-(female)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/78391201-Dead-Bug-(VERSION-3)-(female)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dead Bug'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dead Hang', NULL, 'NULL', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50551101-Dead-Hang-Stretch_Stretching_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dead Hang'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dead Hang'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dead Hang'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08951201-Band-Deadlift-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08951201-Band-Deadlift-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Band)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift (Barbell)', 'Stacco da Terra (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00321201-Barbell-Deadlift_Hips-FIX.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00321201-Barbell-Deadlift_Hips-FIX_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03001201-Dumbbell-Deadlift_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03001201-Dumbbell-Deadlift_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift (Smith Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07521201-Smith-Deadlift_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07521201-Smith-Deadlift_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift (Trap bar)', 'Stacco da Terra (Trap Bar)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08111201-Trap-Bar-Deadlift_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08111201-Trap-Bar-Deadlift_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift (Trap bar)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Deadlift High Pull', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11991201-Sumo-Deadlift-High-Pull_Thighs_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11991201-Sumo-Deadlift-High-Pull_Thighs_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Deadlift High Pull'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Bench Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00331201-Barbell-Decline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00331201-Barbell-Decline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Bench Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03011201-Dumbbell-Decline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03011201-Dumbbell-Decline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Bench Press (Machine)', 'Panca Declinata (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/13001201-Lever-Decline-Chest-Press_Chest-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/13001201-Lever-Decline-Chest-Press_Chest-FIX__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Bench Press (Smith Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07531201-Smith-Decline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07531201-Smith-Decline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Chest Fly (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03021201-Dumbbell-Decline-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03021201-Dumbbell-Decline-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Chest Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Crunch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02771201-Decline-Crunch_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02771201-Decline-Crunch_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Crunch (Weighted)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21301201-Weighted-decline-crunch_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21301201-Weighted-decline-crunch_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Crunch (Weighted)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Decline Push Up', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02791201-Decline-Push-Up_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02791201-Decline-Push-Up_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Decline Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Diamond Push Up', 'Piegamenti Diamante', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02831201-Diamond-Push-up_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02831101-Diamond-Push-up_Upper-Arms_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Diamond Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Diamond Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Diamond Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Downward Dog', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/52511201-Downward-Facing-Dog-(female)_Stretching_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09491101-Downward-Facing-Dog-Adho-Mukha-Svanasana_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Downward Dog'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Drag Curl', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00381201-Barbell-Drag-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00381201-Barbell-Drag-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Drag Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dragon Flag', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/40581201-Leg-Raise-Dragon-Flag_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/40581201-Leg-Raise-Dragon-Flag_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dragon Flag'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dragonfly', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/40581201-Leg-Raise-Dragon-Flag_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/40581201-Leg-Raise-Dragon-Flag_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dragonfly'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dumbbell Row', 'Rematore Manubrio', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02921201-Dumbbell-Bent-over-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02921201-Dumbbell-Bent-over-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dumbbell Snatch', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/38881201-Dumbbell-One-Arm-Snatch_Weightlifting_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38881101-Dumbbell-One-Arm-Snatch_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Snatch'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dumbbell Squeeze Press', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/36811201-Dumbbell-Squeeze-Bench-Press_Chest-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/36811201-Dumbbell-Squeeze-Bench-Press_Chest-FIX__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Squeeze Press'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Squeeze Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Squeeze Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Dumbbell Step Up', 'Step Up Manubrio', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/58261201-Dumbbell-Step-up-(VERSION-2)-(male)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04311101-Dumbbell-Step-up_Hips_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Step Up'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Step Up'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Dumbbell Step Up'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Elbow to Knee', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23121201-Lying-Elbow-to-Knee_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23121201-Lying-Elbow-to-Knee_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Elbow to Knee'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Elliptical Trainer', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21921201-Elliptical-Machine-Walk_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21921201-Elliptical-Machine-Walk_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Elliptical Trainer'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('EZ Bar Biceps Curl', 'Curl Bicipiti con EZ Bar', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04471201-EZ-Barbell-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04471201-EZ-Barbell-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'EZ Bar Biceps Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Face Pull', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/77441201-Cable-Standing-Supinated-Face-Pull-(with-rope)_Sho.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/77441201-Cable-Standing-Supinated-Face-Pull-(with-rope)_Sho_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Face Pull'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Face Pull'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Farmers Walk', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21331201-Farmers-walk_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21331201-Farmers-walk_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Farmers Walk'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Feet Up Bench Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/62701201-Barbell-Larsen-Press-(male)_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/62701201-Barbell-Larsen-Press-(male)_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Feet Up Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Feet Up Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Feet Up Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Fire Hydrants', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14751201-Bent-Leg-Side-Kick-(kneeling)-(female)_Hips-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14751201-Bent-Leg-Side-Kick-(kneeling)-(female)_Hips-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Fire Hydrants'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Floor Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/37241201-Barbell-Floor-Chest-Press_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/37241201-Barbell-Floor-Chest-Press_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Floor Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/36681201-Dumbbell-Lying-on-Floor-Chest-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/36681201-Dumbbell-Lying-on-Floor-Chest-Press_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Floor Triceps Dip', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08151201-Triceps-Dips-Floor_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08151201-Triceps-Dips-Floor_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Triceps Dip'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Floor Triceps Dip'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Flutter Kicks', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12441201-Flutter-Kicks-(version-3)_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12441201-Flutter-Kicks-(version-3)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Flutter Kicks'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Frog Jumps', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101651201-Frog-Jump_Plyometrics_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101651201-Frog-Jump_Plyometrics_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Jumps'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Jumps'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Jumps'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Jumps'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Frog Pumps (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/61601201-Dumbbell-Frog-Hip-Thrust-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/61601201-Dumbbell-Frog-Hip-Thrust-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Pumps (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Frog Pumps (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Lever Hold', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/72511201-Hanging-Front-Lever-Raise-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/72511201-Hanging-Front-Lever-Raise-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Lever Hold'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Lever Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/72511201-Hanging-Front-Lever-Raise-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/72511201-Hanging-Front-Lever-Raise-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Lever Raise'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Raise (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/09781201-Band-front-raise_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09781201-Band-front-raise_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Raise (Band)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Raise (Barbell)', 'Alzata Frontale (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00411101-Barbell-Front-Raise_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00411101-Barbell-Front-Raise_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Raise (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Raise (Cable)', 'Alzata Frontale (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01621201-Cable-Front-Raise_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01621201-Cable-Front-Raise_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Raise (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Raise (Dumbbell)', 'Alzata Frontale (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03101201-Dumbbell-Front-Raise_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03101201-Dumbbell-Front-Raise_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Raise (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10751201-Suspender-Front-Raise-(female)_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10751201-Suspender-Front-Raise-(female)_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Raise (Suspension)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Front Squat', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00421201-Barbell-Front-Squat_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00421201-Barbell-Front-Squat_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Front Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Full Squat', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00431201-Barbell-Full-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00431201-Barbell-Full-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Full Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Full Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Full Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Glute Bridge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101801201-Hamstring-Bridge-(VERSION-2)-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101801201-Hamstring-Bridge-(VERSION-2)-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Glute Ham Raise', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57771201-Glute-Ham-Raise-(VERSION-2)-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57771201-Glute-Ham-Raise-(VERSION-2)-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Ham Raise'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Ham Raise'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Glute Kickback (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10371201-Lever-Standing-Rear-Kick_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10371201-Lever-Standing-Rear-Kick_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Kickback (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Kickback (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Glute Kickback on Floor', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14741201-Bent-Leg-Kickback-(kneeling)_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14741201-Bent-Leg-Kickback-(kneeling)_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Kickback on Floor'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Glute Kickback on Floor'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Goblet Squat', 'Goblet Squat', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22811201-Dumbbell-Goblet-Squat-(female)_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22811201-Dumbbell-Goblet-Squat-(female)_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Good Morning (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00441201-Barbell-Good-Morning_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00441201-Barbell-Good-Morning_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Good Morning (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Good Morning (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Good Morning (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Good Morning (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Good Morning (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Gorilla Row (Kettlebell)', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/72301201-Kettlebell-Gorilla-Row-(male)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/72301201-Kettlebell-Gorilla-Row-(male)_Back__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Gorilla Row (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Gorilla Row (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Gorilla Row (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Gorilla Row (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hack Squat', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00461201-Barbell-Hack-Squat_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00461201-Barbell-Hack-Squat_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hack Squat (Machine)', 'Hack Squat (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07431201-Sled-Hack-Squat_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07431201-Sled-Hack-Squat_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hack Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hammer Curl (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/46191201-Band-Standing-Hammer-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/46191201-Band-Standing-Hammer-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Band)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Band)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hammer Curl (Cable)', 'Bicipiti Martello (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01661201-Cable-Hammer-Curl_Forearm.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01661201-Cable-Hammer-Curl_Forearm_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hammer Curl (Dumbbell)', 'Bicipiti Martello (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03121201-Dumbbell-Hammer-Curl-(version-2)_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03121201-Dumbbell-Hammer-Curl-(version-2)_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hammer Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Handstand Hold', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/33021201-Handstand_Upper-arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/33021101-Handstand_Upper-arms_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Handstand Hold'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Handstand Push Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04711201-Handstand-Push-Up_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04711201-Handstand-Push-Up_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Handstand Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Handstand Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Handstand Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hang Clean', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15201201-Barbell-Hang-Clean_Weightlifts-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15201201-Barbell-Hang-Clean_Weightlifts-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hang Clean'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hang Snatch', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15231201-Barbell-Hang-Snatch-Below-the-Knees_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15221101-Barbell-Hang-Snatch_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hang Snatch'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hanging Knee Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/98191201-Hanging-Knee-Raise-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/98191201-Hanging-Knee-Raise-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hanging Knee Raise'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hanging Knee Raise'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hanging Leg Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17641201-Hanging-Leg-Hip-Raise_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17641201-Hanging-Leg-Hip-Raise_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hanging Leg Raise'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hanging Leg Raise'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Heel Taps', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00061201-Alternate-Heel-Touchers_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00061101-Alternate-Heel-Touchers_waist-FIX_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Heel Taps'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hex Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/36811201-Dumbbell-Squeeze-Bench-Press_Chest-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/36811201-Dumbbell-Squeeze-Bench-Press_Chest-FIX__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hex Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hex Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hex Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('High Knee Skips', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/30911201-High-Knee-Skips-(male)_Cardio-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/30911201-High-Knee-Skips-(male)_Cardio-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'High Knee Skips'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('High Knees', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/30911201-High-Knee-Skips-(male)_Cardio-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/30911201-High-Knee-Skips-(male)_Cardio-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'High Knees'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('HIIT', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'HIIT'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hiking', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hiking'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Abduction (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05971201-Lever-Seated-Hip-Abduction_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05971201-Lever-Seated-Hip-Abduction_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Abduction (Machine)'), (SELECT id FROM muscles WHERE name = 'Abduttori'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Adduction (Machine)', 'Adduzione Anche (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05981201-Lever-Seated-Hip-Adduction_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05981201-Lever-Seated-Hip-Adduction_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Adduction (Machine)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Thrust', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/80151201-Glute-Bridge-from-Bench-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/80151201-Glute-Bridge-from-Bench-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Thrust (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10601201-Barbell-Hip-Thrust_Hips-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10601101-Barbell-Hip-Thrust_Hips_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Barbell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Thrust (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21461201-Lever-Hip-Thrust_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21461201-Lever-Hip-Thrust_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Machine)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hip Thrust (Smith Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57611201-Smith-Hip-Thrust-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57611201-Smith-Hip-Thrust-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hip Thrust (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Hollow Rock', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/56491201-Hollow-Rock-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/56491201-Hollow-Rock-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Hollow Rock'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Bench Press (Barbell)', 'Panca Inclinata (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00471201-Barbell-Incline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00471201-Barbell-Incline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Bench Press (Dumbbell)', 'Panca Inclinata (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03141201-Dumbbell-Incline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03141201-Dumbbell-Incline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Bench Press (Smith Machine)', 'Panca Inclinata (Multipower)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07571201-Smith-Incline-Bench-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07571201-Smith-Incline-Bench-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Bench Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Chest Fly (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03191201-Dumbbell-Incline-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03191201-Dumbbell-Incline-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Chest Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Chest Press (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14791201-Lever-Incline-Chest-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14791201-Lever-Incline-Chest-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Incline Push Ups', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/37851201-Incline-Push-Up-(on-box).mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/37851201-Incline-Push-Up-(on-box)_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Push Ups'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Push Ups'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Incline Push Ups'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Inverted Row', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04991201-Inverted-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04991201-Inverted-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Inverted Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Inverted Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Inverted Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Inverted Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Iso-Lateral Chest Press (Machine)', 'Chest Press Convergente (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05761201-Lever-Chest-Press-(plate-loaded)_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05761201-Lever-Chest-Press-(plate-loaded)_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Chest Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Iso-Lateral High Row (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/43781201-Lever-Reverse-Grip-High-Row-(plate-loaded)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05811101-Lever-High-Row-(plate-loaded)_Back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral High Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral High Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral High Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral High Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Iso-Lateral Low Row', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/42141201-Lever-Low-Row-(plate-loaded)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/42141201-Lever-Low-Row-(plate-loaded)_Back__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Low Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Low Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Low Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Low Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Iso-Lateral Row (Machine)', 'Rematore Convergente (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05881201-Lever-Neutral-Grip-Seated-Row-(plate-loaded)_Back-.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05881201-Lever-Neutral-Grip-Seated-Row-(plate-loaded)_Back-_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Iso-Lateral Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jack Knife (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10821201-Suspender-Jack-knife-(female)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10821201-Suspender-Jack-knife-(female)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jack Knife (Suspension)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jackknife Sit Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/38841201-Jack-knife-Sit-up-(female)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38841201-Jack-knife-Sit-up-(female)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jackknife Sit Up'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('JM Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00521201-Barbell-JM-Bench-Press_Upper-Arms-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00521201-Barbell-JM-Bench-Press_Upper-Arms-FIX_-2_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'JM Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'JM Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'JM Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jump Rope', NULL, 'Other', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05111101-Jump-Rope_Cardio_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Rope'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jump Shrug', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/49641201-Jump-Shrug_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/49641201-Jump-Shrug_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Shrug'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jump Squat', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05141201-Jump-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05141201-Jump-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jump Squat'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jumping Jack', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/30941201-Jumping-Jack-(male)_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/30941201-Jumping-Jack-(male)_Cardio_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jumping Jack'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Jumping Lunge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11661201-Jump-Split-m_Plyometrics.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11661201-Jump-Split-m_Plyometrics_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jumping Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jumping Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jumping Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Jumping Lunge'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Around the World', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/45341201-Kettlebell-Standing-Slingshots-(female)_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/45341201-Kettlebell-Standing-Slingshots-(female)_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Around the World'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Around the World'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Around the World'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Around the World'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Clean', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/45301201-Kettlebell-Single-Arm-Clean-(female)_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/45301201-Kettlebell-Single-Arm-Clean-(female)_Weightlifts_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Clean'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Curl', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/69331201-Kettlebell-Biceps-Curl-(female)_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/69331201-Kettlebell-Biceps-Curl-(female)_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Goblet Squat', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23561201-Kettlebell-Goblet-Squat-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23561201-Kettlebell-Goblet-Squat-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Goblet Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Halo', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29391201-Kettlebell-Around-Head-Rotation_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29391201-Kettlebell-Around-Head-Rotation_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Halo'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Halo'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Halo'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell High Pull', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05481201-Kettlebell-Sumo-High-Pull_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05481101-Kettlebell-Sumo-High-Pull_back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell High Pull'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell High Pull'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Shoulder Press', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/99571201-Kettlebell-Single-Arm-Shoulder-Press-(male)_Should.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/99571201-Kettlebell-Single-Arm-Shoulder-Press-(male)_Should_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Shoulder Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Shoulder Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Snatch', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05421201-Kettlebell-One-Arm-Snatch_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05421101-Kettlebell-One-Arm-Snatch_Shoulders_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Snatch'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Swing', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05491201-Kettlebell-Swing_Hips-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05491201-Kettlebell-Swing_Hips-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Swing'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kettlebell Turkish Get Up', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05511201-Kettlebell-Turkish-Get-Up-(Squat-style)_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05511101-Kettlebell-Turkish-Get-Up-(Squat-style)_Thighs_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kettlebell Turkish Get Up'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kipping Pull Up', NULL, 'Machine', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kipping Pull Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kipping Pull Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kipping Pull Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kipping Pull Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Knee Raise Parallel Bars', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21261201-Captains-chair-leg-raise_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21261201-Captains-chair-leg-raise_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Knee Raise Parallel Bars'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kneeling Pulldown (band)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/43581201-Band-Knelling-Lat-Pulldown_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/43581201-Band-Knelling-Lat-Pulldown_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Pulldown (band)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Pulldown (band)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Pulldown (band)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Pulldown (band)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Kneeling Push Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/32111201-Kneeling-Push-up-(male)_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/32111101-Kneeling-Push-up-(male)_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Kneeling Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('L-Sit Hold', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14021201-L-sit_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14021201-L-sit_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'L-Sit Hold'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'L-Sit Hold'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Landmine 180', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05621201-Landmine-180_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05621201-Landmine-180_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine 180'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Landmine Row', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/32001201-Lever-Bent-over-Row-with-V-bar-(plate-loaded)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/32001201-Lever-Bent-over-Row-with-V-bar-(plate-loaded)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Landmine Squat and Press', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29761201-Landmine-Squat-and-Press_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29761301-Landmine-Squat-and-Press_360_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Landmine Squat and Press'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lat Pulldown (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/31161201-Band-Fixed-Back-Underhand-Pulldown_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09741101-Band-close-grip-pulldown_Back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Band)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Band)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Band)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Band)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lat Pulldown (Cable)', 'Lat Pulldown (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01501201-Cable-Bar-Lateral-Pulldown_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01501201-Cable-Bar-Lateral-Pulldown_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lat Pulldown (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05791201-Lever-Front-Pulldown_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05791201-Lever-Front-Pulldown_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown (Machine)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lat Pulldown - Close Grip (Cable)', 'Lat pulldown - Presa Stretta (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/63921201-Cable-Lateral-Pulldown-with-Mag-Grip_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/63921201-Cable-Lateral-Pulldown-with-Mag-Grip_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown - Close Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown - Close Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown - Close Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lat Pulldown - Close Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Band Walks', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/24601201-Resistance-Band-Lateral-Walk-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/24601101-Resistance-Band-Lateral-Walk_Hips_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Band Walks'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Band Walks'), (SELECT id FROM muscles WHERE name = 'Abduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Box Jump', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05641201-Lateral-Box-Jump-(female)_Plyometrics-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05641201-Lateral-Box-Jump-(female)_Plyometrics-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Box Jump'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Box Jump'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Box Jump'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Box Jump'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Leg Raises', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/86421201-Standing-Single-Side-Leg-Raise-Chair-Supported-(fe.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/86421201-Standing-Single-Side-Leg-Raise-Chair-Supported-(fe_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Leg Raises'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Leg Raises'), (SELECT id FROM muscles WHERE name = 'Abduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Lunge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29721201-Side-Lunge_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29721201-Side-Lunge_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Lunge'), (SELECT id FROM muscles WHERE name = 'Abduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Raise (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/09071201-Band-Lateral-Raise-(female)_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/09071101-Band-lateral-raise_Shoulders_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Raise (Band)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Raise (Cable)', 'Alzate Laterali (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01781201-Cable-Lateral-Raise_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01781201-Cable-Lateral-Raise_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Raise (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Raise (Dumbbell)', 'Aperture Laterali (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03341201-Dumbbell-Lateral-Raise_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03341201-Dumbbell-Lateral-Raise_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Raise (Machine)', 'Aperture Laterali (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05841201-Lever-Lateral-Raise_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05841201-Lever-Lateral-Raise_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Raise (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lateral Squat', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/69241201-Side-Step-Deep-Squat-(male)_Plyometrics_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/69241201-Side-Step-Deep-Squat-(male)_Plyometrics_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lateral Squat'), (SELECT id FROM muscles WHERE name = 'Abduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Leg Extension (Machine)', 'Leg Extension (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05851201-Lever-Leg-Extension_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05851201-Lever-Leg-Extension_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Extension (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Leg Press (Machine)', 'Leg Press (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07391201-Sled-45-Leg-Press_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07391201-Sled-45-Leg-Press_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Leg Press Horizontal (Machine)', 'Leg Press Orizzontale (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22671201-Lever-Seated-Leg-Press_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22671201-Lever-Seated-Leg-Press_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press Horizontal (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press Horizontal (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Press Horizontal (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Leg Raise Parallel Bars', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29631201-Captains-Chair-Straight-Leg-Raise_Waist-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29631101-Captains-Chair-Straight-Leg-Raise_Waist_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Leg Raise Parallel Bars'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Low Cable Fly Crossovers', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01791201-Cable-Low-Fly_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01791201-Cable-Low-Fly_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Low Cable Fly Crossovers'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Low Row (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10921201-Suspender-Row-(female)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10921101-Suspender-Row_Back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Low Row (Suspension)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Low Row (Suspension)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Low Row (Suspension)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Low Row (Suspension)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lunge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14601201-Walking-Lunge-Male_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14601201-Walking-Lunge-Male_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lunge (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00541201-Barbell-Lunge_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00541201-Barbell-Lunge_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lunge (Dumbbell)', 'Affondi (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03361201-Dumbbell-Lunge_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03361201-Dumbbell-Lunge_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Knee Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/81941201-Lying-Knee-Raise-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/81941201-Lying-Knee-Raise-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Knee Raise'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Leg Curl (Machine)', 'Leg Curl Sdraiato (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05861201-Lever-Lying-Leg-Curl_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05861201-Lever-Lying-Leg-Curl_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Leg Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Leg Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Leg Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11631201-Lying-Leg-Raise_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11631201-Lying-Leg-Raise_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Leg Raise'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Neck Curls', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101661201-Lying-Neck-Flexion_Neck_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101661201-Lying-Neck-Flexion_Neck_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Neck Curls'), (SELECT id FROM muscles WHERE name = 'Collo'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Neck Curls (Weighted)', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10431201-Weighted-Lying-Neck-Flexion_neck.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10431201-Weighted-Lying-Neck-Flexion_neck_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Neck Curls (Weighted)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Neck Extension', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101671201-Lying-Neck-Extension_Neck_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101671201-Lying-Neck-Extension_Neck_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Neck Extension'), (SELECT id FROM muscles WHERE name = 'Collo'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Lying Neck Extension (Weighted)', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10421201-Weighted-Lying-Neck-Extension_Neck_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10421101-Weighted-Lying-Neck-Extension_neck_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Lying Neck Extension (Weighted)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Meadows Rows (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/40381201-Landmine-One-Arm-Bent-Over-Row_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/40381201-Landmine-One-Arm-Bent-Over-Row_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Meadows Rows (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Meadows Rows (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Meadows Rows (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Meadows Rows (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Mountain Climber', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/75311201-Plank-Alternate-Knee-Tuck-(female)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/75311201-Plank-Alternate-Knee-Tuck-(female)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Mountain Climber'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Muscle Up', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/51941201-Bodyweight-Muscle-Up-(VERSION-2)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/51941201-Bodyweight-Muscle-Up-(VERSION-2)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Muscle Up'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Negative Pull Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/47741201-Pull-up-(negative)-(female)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/47741201-Pull-up-(negative)-(female)_Back__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Negative Pull Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Negative Pull Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Negative Pull Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Negative Pull Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Nordic Hamstrings Curls', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/77461201-Nordic-Hamstring-Curl-(male)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/77461201-Nordic-Hamstring-Curl-(male)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Nordic Hamstrings Curls'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Nordic Hamstrings Curls'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Oblique Crunch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06351201-Oblique-Crunches-Floor_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06351201-Oblique-Crunches-Floor_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Oblique Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('One Arm Push Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07251201-Single-Arm-Push-up_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07251201-Single-Arm-Push-up_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'One Arm Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'One Arm Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'One Arm Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Curl (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/16361201-Cable-Overhead-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/16361201-Cable-Overhead-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Dumbbell Lunge', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50761201-Dumbbell-Overhead-Lunge_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50761201-Dumbbell-Overhead-Lunge_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Dumbbell Lunge'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Plate Raise', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101141201-Weighted-Plate-LU-Raise-(male)_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101141201-Weighted-Plate-LU-Raise-(male)_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Plate Raise'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Plate Raise'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11651201-Barbell-Standing-Military-Press-(without-rack)_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11651201-Barbell-Standing-Military-Press-(without-rack)_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04261201-Dumbbell-Standing-Overhead-Press_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04261201-Dumbbell-Standing-Overhead-Press_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Press (Smith Machine)', 'Lento in Avanti (Smith Machine)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12241201-Smith-Standing-Shoulder-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12241201-Smith-Standing-Shoulder-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Press (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Squat', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00691201-Barbell-Overhead-Squat_Thighs-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00691201-Barbell-Overhead-Squat_Thighs-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Squat'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Overhead Triceps Extension (Cable)', 'Estensione dei tricipiti sopra la testa (cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01941201-Cable-Overhead-Triceps-Extension-(rope-attachment)_Upper-Arms-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01941201-Cable-Overhead-Triceps-Extension-(rope-attachment)_Upper-Arms-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Overhead Triceps Extension (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Partial Glute Bridge (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/54511201-Barbell-KAS-Glute-Bridge-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/54511201-Barbell-KAS-Glute-Bridge-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Partial Glute Bridge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Partial Glute Bridge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Partial Glute Bridge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pause Squat (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50161201-Barbell-Pause-Full-Squat_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50161201-Barbell-Pause-Full-Squat_Thighs__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pause Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pause Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pause Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pendlay Row (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/30171201-Barbell-Pendlay-Row_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/30171201-Barbell-Pendlay-Row_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendlay Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendlay Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendlay Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendlay Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pendulum Squat (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/49511201-Lever-Pendulum-Squat-(plate-loaded)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/49511201-Lever-Pendulum-Squat-(plate-loaded)_Thighs__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendulum Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendulum Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pendulum Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pike Pushup', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29211201-Pike-Push-up_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29211101-Pike-Push-up_Chest_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pike Pushup'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pike Pushup'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pike Pushup'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pilates', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pilates'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pinwheel Curl (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/16571201-Dumbbell-Cross-Body-Hammer-Curl-(Version-2)_Upper-Arms-FIX.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/16571201-Dumbbell-Cross-Body-Hammer-Curl-(Version-2)_Upper-Arms-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pinwheel Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pinwheel Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pistol Squat', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17591201-Single-Leg-Squat-(pistol)-(male)_Thighs-FIX2_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17591101-Single-Leg-Squat-(pistol)-male_Thighs_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pistol Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pistol Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pistol Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plank', 'Plank', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04631201-Front-Plank-m_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04631201-Front-Plank-m_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plank'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plank Pushup', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29781201-Elbow-Up-and-Down-Dynamic-Plank.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29781201-Elbow-Up-and-Down-Dynamic-Plank_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plank Pushup'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plank Pushup'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plank Pushup'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plank Pushup'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plate Curl', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/66981201-Weighted-Plate-Standing-Biceps-Curl-(male)_Forearm.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/66981201-Weighted-Plate-Standing-Biceps-Curl-(male)_Forearm_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Curl'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plate Front Raise', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08341201-Weighted-Front-Raise_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08341201-Weighted-Front-Raise_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Front Raise'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plate Press', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12251201-Standing-Plate-Press_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12251101-Standing-Plate-Presses_Shoulders_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Press'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Plate Squeeze (Svend Press)', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08561201-Weighted-Svend-Press_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08561201-Weighted-Svend-Press_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Squeeze (Svend Press)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Squeeze (Svend Press)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Plate Squeeze (Svend Press)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Power Clean', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06481201-Power-Clean_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06481201-Power-Clean_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Power Clean'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Power Snatch', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15301201-Barbell-Power-Snatch_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15301101-Barbell-Power-Snatch_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Power Snatch'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Preacher Curl (Barbell)', 'Preacher Curl (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00701201-Barbell-Preacher-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00701201-Barbell-Preacher-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Preacher Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Preacher Curl (Dumbbell)', 'Preacher Curl (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04021201-Dumbbell-Seated-Preacher-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04021201-Dumbbell-Seated-Preacher-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Preacher Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Preacher Curl (Machine)', 'Preacher Curl (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05921201-Lever-Preacher-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05921201-Lever-Preacher-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Preacher Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Press Under', NULL, 'Barbell', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Press Under'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pull Up', 'Trazione', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06521201-Pull-up_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06521201-Pull-up_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pull Up (Assisted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00171201-Assisted-Pull-up_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00171201-Assisted-Pull-up_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Assisted)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pull Up (Band)', 'Trazione (Banda)', 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/38441201-Band-Assisted-Pull-Up-(VERSION-3)-(female)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38441201-Band-Assisted-Pull-Up-(VERSION-3)-(female)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Band)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Band)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Band)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Band)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pull Up (Weighted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08411201-Weighted-Pull-Up_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08411201-Weighted-Pull-Up_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pull Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pullover (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03751201-Dumbbell-Pullover_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03751201-Dumbbell-Pullover_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Pullover (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22851201-Lever-Pullover-(plate-loaded)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22851201-Lever-Pullover-(plate-loaded)_Back__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Machine)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Pullover (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Push Press', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12001201-Push-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12001201-Push-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Press'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Press'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Push Up', 'Piegamenti', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06621201-Push-up-m_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06621201-Push-up-m_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Push Up (Weighted)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11721201-Assisted-Weighted-Push-up_Chest.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11721201-Assisted-Weighted-Push-up_Chest_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Push Up - Close Grip', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02591201-Close-Grip-Push-up_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02591201-Close-Grip-Push-up_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up - Close Grip'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up - Close Grip'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Push Up - Close Grip'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rack Pull', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00741201-Barbell-Rack-Pull_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00741101-Barbell-Rack-Pull_Hips-FIX_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rack Pull'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rear Delt Reverse Fly (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02251201-Cable-Standing-Cross-over-High-Reverse-Fly_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02251201-Cable-Standing-Cross-over-High-Reverse-Fly_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rear Delt Reverse Fly (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/24871201-Dumbbell-Rear-Delt-Fly-(female)_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/24871101-Dumbbell-Rear-Delt-Fly-(female)_Shoulders_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rear Delt Reverse Fly (Machine)', 'Croci Inverse Deltoide Posteriore (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06021201-Lever-Seated-Reverse-Fly_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06021201-Lever-Seated-Reverse-Fly_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Delt Reverse Fly (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rear Kick (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/99041201-Lever-Pure-Rear-Kick-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/99041201-Lever-Pure-Rear-Kick-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Kick (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rear Kick (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Renegade Row (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29811201-Dumbbell-Renegade-Row-(female)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29811201-Dumbbell-Renegade-Row-(female)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Renegade Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Renegade Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Renegade Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Renegade Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Crunch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08721201-Reverse-Crunch-m_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08721201-Reverse-Crunch-m_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Crunch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Curl (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00801201-Barbell-Reverse-Curl_Forearm.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00801201-Barbell-Reverse-Curl_Forearm_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Curl (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02061201-Cable-Reverse-Curl_Forearm.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02061201-Cable-Reverse-Curl_Forearm_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Curl (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03821201-Dumbbell-Revers-grip-Biceps-Curl_Forearms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03821201-Dumbbell-Revers-grip-Biceps-Curl_Forearms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Fly Single Arm (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/98681201-Cable-45-degrees-Single-Arm-Reverse-Fly-(male)_Sho.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/98681201-Cable-45-degrees-Single-Arm-Reverse-Fly-(male)_Sho_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Fly Single Arm (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Fly Single Arm (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Grip Concentration Curl', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04031201-Dumbbell-Seated-Revers-grip-Concentration-Curl_Forearms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04031201-Dumbbell-Seated-Revers-grip-Concentration-Curl_Forearms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Grip Concentration Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Grip Concentration Curl'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Grip Lat Pulldown (Cable)', 'Lat Pulldown Presa Inversa (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02081201-Cable-Reverse-grip-Straight-Back-Seated-High-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02081201-Cable-Reverse-grip-Straight-Back-Seated-High-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Grip Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Grip Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Grip Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Hyperextension', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05931201-Lever-Reverse-Hyperextension-(plate-loaded)_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05931201-Lever-Reverse-Hyperextension-(plate-loaded)_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Hyperextension'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Hyperextension'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Hyperextension'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Lunge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/63881201-Bodyweight-Reverse-Lunge-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/63881201-Bodyweight-Reverse-Lunge-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Lunge (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22261201-Barbell-Rear-Lunge-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22261201-Barbell-Rear-Lunge-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Lunge (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03811201-Dumbbell-Rear-Lunge_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03811201-Dumbbell-Rear-Lunge_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Reverse Plank', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08671201-Reverse-plank_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08671201-Reverse-plank_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Plank'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Reverse Plank'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ring Dips', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06771201-Ring-Dip_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06771201-Ring-Dip_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Dips'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Dips'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Dips'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ring Pull Up', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/55221201-Ring-Pull-Up_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/55221201-Ring-Pull-Up_Back_1_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Pull Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Pull Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Pull Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Pull Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Ring Push Up', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08061201-Suspended-Push-Up_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08061201-Suspended-Push-Up_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Push Up'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Push Up'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Ring Push Up'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Romanian Deadlift (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00851201-Barbell-Romanian-Deadlift_Hips-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00851201-Barbell-Romanian-Deadlift_Hips-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Romanian Deadlift (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14591201-Dumbbell-Romanian-Deadlift_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14591201-Dumbbell-Romanian-Deadlift_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rope Cable Curl', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01651201-Cable-Hammer-Curl-(with-rope)-(male)_Forearms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01651201-Cable-Hammer-Curl-(with-rope)-(male)_Forearms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rope Cable Curl'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rope Cable Curl'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rope Straight Arm Pulldown', 'Pulldown Corda a Braccia Dritte', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02371201-Cable-Straight-Arm-Pulldown-(with-rope)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02371201-Cable-Straight-Arm-Pulldown-(with-rope)_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rope Straight Arm Pulldown'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rope Straight Arm Pulldown'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Rowing Machine', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22701201-Rowing-Straight-Back-(with-rowing-machine)-(female)_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22701201-Rowing-Straight-Back-(with-rowing-machine)-(female)_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Rowing Machine'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Running', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21961201-Run-(female)_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21961201-Run-(female)_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Running'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Russian Twist (Bodyweight)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06871201-Russian-Twist_waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06871201-Russian-Twist_waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Russian Twist (Bodyweight)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Russian Twist (Weighted)', NULL, 'Plate', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23711201-Weighted-Russian-Twist_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23711201-Weighted-Russian-Twist_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Russian Twist (Weighted)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Scapular Pull Ups', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06881201-Scapular-Pull-Up_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06881201-Scapular-Pull-Up_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Scapular Pull Ups'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Scapular Pull Ups'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Scapular Pull Ups'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Cable Row - Bar Grip', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01801201-Cable-Low-Seated-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01801201-Cable-Low-Seated-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Grip'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Grip'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Grip'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Grip'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Cable Row - Bar Wide Grip', 'Rematore al Cavo da Seduto - Presa Larga', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02181201-Cable-Seated-Wide-grip-Row_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02181201-Cable-Seated-Wide-grip-Row_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Wide Grip'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Wide Grip'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Wide Grip'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Wide Grip'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - Bar Wide Grip'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Cable Row - V Grip (Cable)', 'Rematore al Cavo da Seduto', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/26611201-Cable-Seated-Row-with-V-bar_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/26611201-Cable-Seated-Row-with-V-bar_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - V Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - V Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - V Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Cable Row - V Grip (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Calf Raise', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05941201-Lever-Seated-Calf-Raise-(plate-loaded).mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05941201-Lever-Seated-Calf-Raise-(plate-loaded)_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Calf Raise'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Chest Flys (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/38691201-Cable-Seated-Chest-Fly_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/38691101-Cable-Seated-Chest-Fly_Chest_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Chest Flys (Cable)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Dip Machine', 'Dip Seduto Macchina', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14511201-Lever-Seated-Dip_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14511201-Lever-Seated-Dip_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Dip Machine'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Dip Machine'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Dip Machine'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Incline Curl (Dumbbell)', 'Curl Bicipiti Inclinato da Seduto (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03151201-Dumbbell-Incline-Biceps-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03151201-Dumbbell-Incline-Biceps-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Incline Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Lateral Raise (Dumbbell)', 'Aperture Laterali Seduto (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03961201-Dumbbell-Seated-Lateral-Raise_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03961201-Dumbbell-Seated-Lateral-Raise_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Lateral Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Leg Curl (Machine)', 'Leg Curl Seduto (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05991201-Lever-Seated-Leg-Curl_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05991201-Lever-Seated-Leg-Curl_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Leg Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Leg Curl (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Overhead Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/68771201-Barbell-Incline-Shoulders-Press-(inside-squat-cage.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/68771201-Barbell-Incline-Shoulders-Press-(inside-squat-cage_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Overhead Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Overhead Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Overhead Press (Dumbbell)', 'Lento in Avanti Seduto (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02901201-Dumbbell-Bench-Seated-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02901201-Dumbbell-Bench-Seated-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Overhead Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Overhead Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Palms Up Wrist Curl', 'Curl Polsi Presa Supina da Seduto', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/26331201-Dumbbell-Seated-Palms-Up-Wrist-Curl-(female)_Forea.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/26331201-Dumbbell-Seated-Palms-Up-Wrist-Curl-(female)_Forea_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Palms Up Wrist Curl'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Row (Machine)', 'Rematore Seduto (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22651201-Lever-Seated-Row-(version-2)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22651201-Lever-Seated-Row-(version-2)_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Row (Machine)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Shoulder Press (Machine)', 'Lento in Avanti Seduto (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14541201-Lever-Seated-Shoulder-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14541201-Lever-Seated-Shoulder-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Shoulder Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Shoulder Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Triceps Press', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/18711201-Lever-Triceps-Dip-(plate-loaded)_Upper-Arms-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/18711201-Lever-Triceps-Dip-(plate-loaded)_Upper-Arms-FIX_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Triceps Press'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Seated Wrist Extension (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00791201-Barbell-Revers-Wrist-Curl-II_Forearms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00791201-Barbell-Revers-Wrist-Curl-II_Forearms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Seated Wrist Extension (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shoulder Press (Dumbbell)', 'Lento in Avanti (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04051201-Dumbbell-Seated-Shoulder-Press_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04051201-Dumbbell-Seated-Shoulder-Press_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shoulder Press (Machine Plates)', 'Shoulder Press (Machine Plates)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05871201-Lever-Military-Press-(plate-loaded)_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05871201-Lever-Military-Press-(plate-loaded)_shoulder_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Machine Plates)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Press (Machine Plates)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shoulder Taps', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06991201-Shoulder-Tap-Push-up_Plyometrics.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06991201-Shoulder-Tap-Push-up_Plyometrics_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Taps'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Taps'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shoulder Taps'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shrug (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00951201-Barbell-Shrug_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00951201-Barbell-Shrug_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Barbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Barbell)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shrug (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02201201-Cable-Shrug_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02201201-Cable-Shrug_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Cable)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Cable)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shrug (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04061201-Dumbbell-Shrug_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04061201-Dumbbell-Shrug_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shrug (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06041201-Lever-Shrug-(plate-loaded)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06041201-Lever-Shrug-(plate-loaded)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Machine)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Machine)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Shrug (Smith Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07461201-Smith-Back-Shrug_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07461201-Smith-Back-Shrug_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Shrug (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Collo'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Side Bend', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00021201-45-Side-Bend_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00021201-45-Side-Bend_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Side Bend'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Side Bend (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04071201-Dumbbell-Side-Bend_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04071201-Dumbbell-Side-Bend_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Side Bend (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Side Lying External Rotation', NULL, 'Dumbbell', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/profile-images/ar336-cbc1b643-2436-412e-a8f3-af0f83e064d3.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Side Lying External Rotation'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Side Plank', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07151201-Side-Plank-m_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07151201-Side-Plank-m_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Side Plank'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Cable Crossover', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/62191201-Cable-Standing-Single-Arm-Fly_Chest_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/62191201-Cable-Standing-Single-Arm-Fly_Chest_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Cable Crossover'), (SELECT id FROM muscles WHERE name = 'Petto'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Cable Row', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/75641201-Cable-Split-Stance-Single-Arm-Row-(male)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/75641201-Cable-Split-Stance-Single-Arm-Row-(male)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Cable Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Cable Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Cable Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Cable Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Curl (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01901201-Cable-One-Arm-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01901201-Cable-One-Arm-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Curl (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Landmine Press (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50941201-Landmine-Single-Arm-Press_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50941201-Landmine-Single-Arm-Press_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Landmine Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Landmine Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Landmine Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Lat Pulldown', 'Lat Pulldown Braccio Singolo', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/12041201-Cable-one-arm-lat-pulldown_back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/12041101-Cable-one-arm-lat-pulldown_back_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Lat Pulldown'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Lat Pulldown'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Lat Pulldown'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Lat Pulldown'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Lateral Raise (Cable)', 'Single Arm Lateral Raise (Cable)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01921201-Cable-One-Arm-Lateral-Raise_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01921201-Cable-One-Arm-Lateral-Raise_Shoulders-3_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Lateral Raise (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Tricep Extension (Dumbbell)', 'Estensione Tricipiti Braccio Singolo (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03621201-Dumbbell-One-Arm-Triceps-Extension-(on-bench)_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03621201-Dumbbell-One-Arm-Triceps-Extension-(on-bench)_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Tricep Extension (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Arm Triceps Pushdown (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50331201-Cable-Single-Arm-Triceps-Pushdown-(rope-attachment.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50331201-Cable-Single-Arm-Triceps-Pushdown-(rope-attachment_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Arm Triceps Pushdown (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Extensions', 'Leg Extensions Gamba Singola', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/71081201-Lever-Seated-Leg-Extension-(VERSION-2)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/71081201-Lever-Seated-Leg-Extension-(VERSION-2)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Extensions'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Glute Bridge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/60001201-Single-Leg-Bridge-with-Outstretched-Leg-(left)-(ma.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/60001201-Single-Leg-Bridge-with-Outstretched-Leg-(left)-(ma_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Glute Bridge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Hip Thrust', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/20711201-Single-Leg%20_Hip-Thrusts_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/20711101-Single-Leg_Hip-Thrusts_Hips_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Hip Thrust (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/80751201-Dumbbell-Single-Leg-Hip-Thrust_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/47551101-Dumbbell-Single-Leg-Hip-Thrust_Hips_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Hip Thrust (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Press (Machine)', 'Leg Press Gamba Singola (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08831201-Lever-Horizontal-One-leg-Press_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08831201-Lever-Horizontal-One-leg-Press_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Press (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Romanian Deadlift (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17561201-Barbell-Single-Leg-Deadlift_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17561201-Barbell-Single-Leg-Deadlift_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Barbell)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Romanian Deadlift (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/97541201-Dumbbell-Single-Leg-Romanian-Deadlift-Leg-Raise-(m.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/97541201-Dumbbell-Single-Leg-Romanian-Deadlift-Leg-Raise-(m_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Romanian Deadlift (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Standing Calf Raise', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50521201-Single-Leg-Calf-Raise-Off-Step_Calves_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50521201-Single-Leg-Calf-Raise-Off-Step_Calves_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Standing Calf Raise'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Standing Calf Raise (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/101691201-Barbell-Standing-Single-Leg-Calf-Raise_Calves_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/101691201-Barbell-Standing-Single-Leg-Calf-Raise_Calves_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Standing Calf Raise (Barbell)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Standing Calf Raise (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/39731201-Dumbbell-Single-Leg-Calf-Raise-(female)-(VERSION-2)_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/39731201-Dumbbell-Single-Leg-Calf-Raise-(female)-(VERSION-2)_Calves_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Standing Calf Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Single Leg Standing Calf Raise (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/100761201-Lever-Standing-Single-Leg-Calf-Raise_Calves_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/100761201-Lever-Standing-Single-Leg-Calf-Raise_Calves_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Single Leg Standing Calf Raise (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sissy Squat (Weighted)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08511201-Weighted-Sissy-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08511201-Weighted-Sissy-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sissy Squat (Weighted)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sit Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00011201-3-4-Sit-up_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00011201-3-4-Sit-up_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sit Up'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sit Up (Weighted)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/47561201-Dumbbell-Sit-up_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/47561201-Dumbbell-Sit-up_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sit Up (Weighted)'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Skating', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Skating'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Skiing', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Skiing'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Skullcrusher (Barbell)', 'Skullcrusher (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00601201-Barbell-Lying-Triceps-Extension-Skull-Crusher_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00601201-Barbell-Lying-Triceps-Extension-Skull-Crusher_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Skullcrusher (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Skullcrusher (Dumbbell)', 'Skullcrusher (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22511201-Dumbbell-Lying-Triceps-Extension-(female)_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22511201-Dumbbell-Lying-Triceps-Extension-(female)_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Skullcrusher (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sled Push', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/25241201-Power-Sled-Push-(female)_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/25241201-Power-Sled-Push-(female)_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sled Push'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Snatch', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15331201-Barbell-Snatch_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15331101-Barbell-Snatch_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Snatch'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Snowboarding', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Snowboarding'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Spider Curl (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00721201-Barbell-Prone-Incline-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00721201-Barbell-Prone-Incline-Curl_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Spider Curl (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Spider Curl (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03741201-Dumbbell-Prone-Incline-Curl_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03741201-Dumbbell-Prone-Incline-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Spider Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Spiderman', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/48791201-Spiderman-Plank_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/48791201-Spiderman-Plank_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Spiderman'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Spinning', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/22791201-Stationary-Bike-Run-(version-4)_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/22791201-Stationary-Bike-Run-(version-4)_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Spinning'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Split Jerk', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15381201-Barbell-Split-Jerk_Weightlifts_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15381101-Barbell-Split-Jerk_Weightlifts_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Split Jerk'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Split Squat (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/29601201-Dumbbell-Split-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/29601201-Dumbbell-Split-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Split Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Split Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Split Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sprints', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sprints'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Band)', NULL, 'Resistance Band', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57491201-Band-squat-(female)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57491201-Band-squat-(female)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Band)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Band)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Band)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Barbell)', 'Squat (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00431201-Barbell-Full-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00431201-Barbell-Full-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Bodyweight)', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11971201-Squat-m_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11971201-Squat-m_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Bodyweight)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Bodyweight)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Bodyweight)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04131201-Dumbbell-Squat_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04131201-Dumbbell-Squat_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/57881201-Lever-Squat-(plate-loaded)-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/57881201-Lever-Squat-(plate-loaded)-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Smith Machine)', 'Squat (Multipower)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/07501201-Smith-Chair-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/07501201-Smith-Chair-Squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Smith Machine)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11431201-Suspender-Squat-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11431101-Suspender-Squat_Thighs_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Suspension)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Suspension)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat (Suspension)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Squat Row', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17171201-Cable-Squat-Row-(with-rope-attachment)_Back_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17171201-Cable-Squat-Row-(with-rope-attachment)_Back_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Squat Row'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Stair Machine (Floors)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23111201-Walking-on-Stepmill_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23111201-Walking-on-Stepmill_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Stair Machine (Floors)'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Stair Machine (Steps)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23111201-Walking-on-Stepmill_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23111201-Walking-on-Stepmill_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Stair Machine (Steps)'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Cable Glute Kickbacks', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/60401201-Cable-Donkey-Kickback-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/60401201-Cable-Donkey-Kickback-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Cable Glute Kickbacks'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Cable Glute Kickbacks'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Calf Raise', NULL, 'NULL', 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/13731101-Bodyweight-Standing-Calf-Raise_Calves_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Calf Raise'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Calf Raise (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01081201-Barbell-Standing-Leg-Calf-Raise_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01081101-Barbell-Standing-Leg-Calf-Raise_Calf_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Calf Raise (Barbell)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Calf Raise (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04171201-Dumbbell-Standing-Calf-Raise_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04171201-Dumbbell-Standing-Calf-Raise_Calves_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Calf Raise (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Calf Raise (Machine)', 'Calf Raise in Piedi (Macchina)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06051201-Lever-Standing-Calf-Raise_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06051201-Lever-Standing-Calf-Raise_Calves_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Calf Raise (Machine)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Calf Raise (Smith)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11641201-Smith-Calf-Raise-(version-2)_Calves.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11641101-Smith-Calf-Raise-(version-2)_Calves_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Calf Raise (Smith)'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Leg Curls', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/51811201-Lever-Standing-Single-Leg-Curl-(plate-loaded)_Thig.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/51811201-Lever-Standing-Single-Leg-Curl-(plate-loaded)_Thig_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Leg Curls'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Leg Curls'), (SELECT id FROM muscles WHERE name = 'Polpacci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Standing Military Press (Barbell)', 'Lento in Avanti in Piedi (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/11651201-Barbell-Standing-Military-Press-(without-rack)_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/11651201-Barbell-Standing-Military-Press-(without-rack)_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Military Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Standing Military Press (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Step Up', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/94901201-Step-Up-on-Box_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/94901201-Step-Up-on-Box_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Step Up'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Step Up'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Step Up'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sternum Pull up (Gironda)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04661201-Sternum-Pull-up-(Gironda)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04661201-Sternum-Pull-up-(Gironda)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sternum Pull up (Gironda)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sternum Pull up (Gironda)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sternum Pull up (Gironda)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sternum Pull up (Gironda)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Straight Arm Lat Pulldown (Cable)', 'Lat Pulldown Braccia Dritte (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02381201-Cable-Straight-Arm-Pulldown_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02381201-Cable-Straight-Arm-Pulldown_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Arm Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Arm Lat Pulldown (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Straight Leg Deadlift', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01161201-Barbell-Straight-Leg-Deadlift_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01161201-Barbell-Straight-Leg-Deadlift_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Straight Leg Deadlift'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Stretching', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Stretching'), (SELECT id FROM muscles WHERE name = 'Altro'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sumo Deadlift', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01171201-Barbell-Sumo-Deadlift_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01171201-Barbell-Sumo-Deadlift_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Deadlift'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sumo Squat', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10641201-Sumo-Squat-(male)_Thighs-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10641201-Sumo-Squat-(male)_Thighs-FIX__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sumo Squat (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10631201-Barbell-sumo-squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10631201-Barbell-sumo-squat_Thighs_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Barbell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sumo Squat (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/23221201-Dumbbell-Sumo-Squat-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/23221201-Dumbbell-Sumo-Squat-(female)_Thighs__thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Sumo Squat (Kettlebell)', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/50731201-Kettlebell-Sumo-Squat-(VERSION-2)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/50731201-Kettlebell-Sumo-Squat-(VERSION-2)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Adduttori'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Sumo Squat (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Superman', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/68861201-Superman-Hold-(male)_Hips_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/68861201-Superman-Hold-(male)_Hips_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Superman'), (SELECT id FROM muscles WHERE name = 'Parte bassa della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Superman'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Superman'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Swimming', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Swimming'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('T Bar Row', 'Rematore T Bar', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/06061201-Lever-T-bar-Row-(plate-loaded)_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/06061201-Lever-T-bar-Row-(plate-loaded)_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'T Bar Row'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'T Bar Row'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'T Bar Row'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'T Bar Row'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Thruster (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/33051201-Barbell-Thruster_Weightlifting_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/33051201-Barbell-Thruster_Weightlifting_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Thruster (Barbell)'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Thruster (Kettlebell)', NULL, 'Kettlebell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/05501201-Kettlebell-Thruster_Shoulders-FIX_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/05501101-Kettlebell-Thruster_Shoulders_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Thruster (Kettlebell)'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Toe Touch', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/52751201-Lying-Toe-Touch_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/52751201-Lying-Toe-Touch_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Toe Touch'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Toes to Bar', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04741201-Hanging-Straight-Leg-Hip-Raise_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04741201-Hanging-Straight-Leg-Hip-Raise_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Toes to Bar'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Toes to Bar'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Torso Rotation', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/100651201-Lever-Torso-Rotation-(male)_Waist_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/100651201-Lever-Torso-Rotation-(male)_Waist_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Torso Rotation'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Treadmill', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/21971201-Run-on-Treadmill-(female)_Cardio.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/21971201-Run-on-Treadmill-(female)_Cardio_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Treadmill'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Dip', 'Dip Tricipiti', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08141201-Triceps-Dip_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08141201-Triceps-Dip_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Dip (Assisted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00191201-Assisted-Triceps-Dip-(kneeling)_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00191201-Assisted-Triceps-Dip-(kneeling)_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Assisted)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Dip (Weighted)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/17551201-Weighted-Tricep-Dips_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/17551201-Weighted-Tricep-Dips_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Dip (Weighted)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Extension (Barbell)', 'Estensione Tricipiti (Bilanciere)', 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/00921201-Barbell-Seated-Overhead-Triceps-Extension_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/00921201-Barbell-Seated-Overhead-Triceps-Extension_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Extension (Barbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Extension (Cable)', 'Estensione Tricipiti (Cavo)', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01491201-Cable-Alternate-Triceps-Extension_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01491201-Cable-Alternate-Triceps-Extension_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Extension (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Extension (Dumbbell)', 'Estensione Tricipiti (Manubrio)', 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04301201-Dumbbell-Standing-Triceps-Extension_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04301201-Dumbbell-Standing-Triceps-Extension_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Extension (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Extension (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/10331201-Lever-Triceps-Extension_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/10331201-Lever-Triceps-Extension_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Extension (Machine)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Extension (Suspension)', NULL, 'Suspension', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/58761201-Suspension-Triceps-Extension-(male)_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/58761201-Suspension-Triceps-Extension-(male)_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Extension (Suspension)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Kickback (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/45661201-Cable-Neutral-Grip-Kickback_Upper-arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/45661101-Cable-Neutral-Grip-Kickback_Upper-arms_small_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Kickback (Cable)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Kickback (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/03331201-Dumbbell-Kickback_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/03331201-Dumbbell-Kickback_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Kickback (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Pressdown', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/16051201-Cable-Triceps-Pushdown-(SZ-bar)_Upper-arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/16051201-Cable-Triceps-Pushdown-(SZ-bar)_Upper-arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Pressdown'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Pushdown', 'Pushdown Tricipiti', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02011201-Cable-Pushdown_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02011201-Cable-Pushdown_Upper-Arms_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Pushdown'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Triceps Rope Pushdown', 'Pushdown Tricipiti con Corda', 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/24381201-Cable-Pushdown-(with-rope-attachment)-(female)_Upper-Arms.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/24381201-Cable-Pushdown-(with-rope-attachment)-(female)_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Triceps Rope Pushdown'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Upright Row (Barbell)', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/01211201-Barbell-Upright-Row_Shoulders.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/01211201-Barbell-Upright-Row_Shoulders_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Barbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Upright Row (Cable)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/02461201-Cable-Upright-Row_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/02461201-Cable-Upright-Row_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Cable)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Cable)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Cable)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Cable)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Cable)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Upright Row (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04371201-Dumbbell-Upright-Row_shoulder.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04371201-Dumbbell-Upright-Row_shoulder_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Trapezi'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Upright Row (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('V Up', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08251201-V-up_Waist.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08251201-V-up_Waist_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'V Up'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Vertical Traction (Machine)', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/71791201-Lever-Cross-Lat-Pulldown-(VERSION-2)-(male)_Back_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/71791201-Lever-Cross-Lat-Pulldown-(VERSION-2)-(male)_Back_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Vertical Traction (Machine)'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Vertical Traction (Machine)'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Vertical Traction (Machine)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Vertical Traction (Machine)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Waiter Curl (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/52011201-Dumbbell-Waiter-Biceps-Curl_Upper-Arms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/52011201-Dumbbell-Waiter-Biceps-Curl_Upper-Arms_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Waiter Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Waiter Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Walking', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking'), (SELECT id FROM muscles WHERE name = 'Cardio'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Walking Lunge', NULL, 'NULL', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14601201-Walking-Lunge-Male_Hips.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14601201-Walking-Lunge-Male_Hips_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Walking Lunge (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15571201-Dumbbell-Walking-Lunges_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15571201-Dumbbell-Walking-Lunges_Thighs___thumbnail_@3x.png');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Walking Lunge (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Wall Ball', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/51611201-Medicine-Ball-Throw-Squat-with-Wall_Shoulders_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/51611201-Medicine-Ball-Throw-Squat-with-Wall_Shoulders_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wall Ball'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Wall Sit', NULL, 'Other', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/66961201-Sit-(wall)-(female)_Thighs_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/66961201-Sit-(wall)-(female)_Thighs_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wall Sit'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wall Sit'), (SELECT id FROM muscles WHERE name = 'Addominali'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Warm Up', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Warm Up'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Wide Pull Up', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/14291201-Wide-Grip-Pull-Up_Back.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/14291201-Wide-Grip-Pull-Up_Back_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide Pull Up'), (SELECT id FROM muscles WHERE name = 'Dorsali'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide Pull Up'), (SELECT id FROM muscles WHERE name = 'Parte superiore della schiena'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide Pull Up'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide Pull Up'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Wide-Elbow Triceps Press (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04361201-Dumbbell-Tate-Press_Triceps.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04361201-Dumbbell-Tate-Press_Triceps_thumbnail_@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide-Elbow Triceps Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Tricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide-Elbow Triceps Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Petto'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wide-Elbow Triceps Press (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Wrist Roller', NULL, 'Machine', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/08591201-Wrist-Roller_Forearms_.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/08591101-Wrist-Roller_Forearms_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wrist Roller'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Wrist Roller'), (SELECT id FROM muscles WHERE name = 'Spalle'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Yoga', NULL, 'NULL', 'NULL', 'NULL');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Yoga'), (SELECT id FROM muscles WHERE name = 'Corpo intero'), 'primary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Zercher Squat', NULL, 'Barbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/15451201-Barbell-full-Zercher-Squat_Thighs.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/15451101-Barbell-full-Zercher-Squat_Thighs_small_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zercher Squat'), (SELECT id FROM muscles WHERE name = 'Quadricipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zercher Squat'), (SELECT id FROM muscles WHERE name = 'Tendine del ginocchio'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zercher Squat'), (SELECT id FROM muscles WHERE name = 'Glutei'), 'secondary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zercher Squat'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'secondary');

INSERT INTO exercises (name, alias, equipment, video, thumbnail) VALUES ('Zottman Curl (Dumbbell)', NULL, 'Dumbbell', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-assets/04391201-Dumbbell-Zottman-Curl_Upper-Arms-FIX.mp4', 'https://d2l9nsnmtah87f.cloudfront.net/exercise-thumbnails/04391201-Dumbbell-Zottman-Curl_Upper-Arms-FIX_thumbnail@3x.jpg');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zottman Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Bicipiti'), 'primary');
INSERT INTO exercise_muscles (exercise_id, muscle_id, role) VALUES ((SELECT id FROM exercises WHERE name = 'Zottman Curl (Dumbbell)'), (SELECT id FROM muscles WHERE name = 'Avambracci'), 'secondary');
