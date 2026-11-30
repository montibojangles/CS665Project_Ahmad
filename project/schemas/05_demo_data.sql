-- =====================================================================
-- 05_demo_data.sql -- GENERATED FILE, DO NOT EDIT BY HAND
--
--   regen: python scripts/build_sqlite.py
--          python scripts/gen_demo_data.py --matches 1200 --seed 20261111
--
-- Demo volume for the stats layer: 1200 matches, 3008 games across 170 events.
-- Loads AFTER 04_sample.sql and continues its id sequences.
--
-- Drawn from a hidden model (per-matchup win rates, a play/draw bonus,
-- an opening-hand effect and a true per-card sideboard effect), so the
-- Phase 5 queries have real structure to recover. Not real results.
-- =====================================================================

USE riftbound;

-- --- Deck versions ---------------------------------------------------
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 4, 1, 3, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-03-06 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 5, 1, 4, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-02-27 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 6, 1, 5, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-02-20 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 7, 1, 6, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-02-13 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 8, 2, 2, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-03-13 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Rek''sai - Void Burrower'
JOIN cards cp ON cp.name = 'Rek''Sai - Breacher'
WHERE ch.name = 'Rek''Sai';
INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 9, 2, 3, ch.id, lg.id, cp.id, 'Generated variant for demo volume.', '2025-03-06 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Rek''sai - Void Burrower'
JOIN cards cp ON cp.name = 'Rek''Sai - Breacher'
WHERE ch.name = 'Rek''Sai';

-- --- Deck version cards ----------------------------------------------
INSERT INTO deck_version_cards (deck_version_id, card_id, zone_id, quantity)
SELECT v.a, c.id, v.b, v.c FROM (
  SELECT 4 AS a, 'Arise!' AS nm, 1 AS b, 3 AS c
  UNION ALL SELECT 4, 'B.F. Sword', 1, 3
  UNION ALL SELECT 4, 'Back Off', 1, 3
  UNION ALL SELECT 4, 'Moonfall', 1, 3
  UNION ALL SELECT 4, 'Calm Rune', 3, 7
  UNION ALL SELECT 4, 'Deathgrip', 1, 2
  UNION ALL SELECT 4, 'Playful Phantom', 1, 3
  UNION ALL SELECT 4, 'Discipline', 1, 3
  UNION ALL SELECT 4, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 4, 'En Garde', 1, 2
  UNION ALL SELECT 4, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 4, 'Guards!', 1, 3
  UNION ALL SELECT 4, 'Hall of Legends', 2, 1
  UNION ALL SELECT 4, 'Hand Hammer', 1, 1
  UNION ALL SELECT 4, 'Hidden Blade', 1, 3
  UNION ALL SELECT 4, 'Kennen, Keeper of Balance', 1, 1
  UNION ALL SELECT 4, 'Order Rune', 3, 5
  UNION ALL SELECT 4, 'Seat of Power', 2, 1
  UNION ALL SELECT 4, 'Soul Sword', 1, 3
  UNION ALL SELECT 4, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 5, 'Arise!', 1, 3
  UNION ALL SELECT 5, 'B.F. Sword', 1, 3
  UNION ALL SELECT 5, 'Back Off', 1, 3
  UNION ALL SELECT 5, 'Brutalizer', 1, 3
  UNION ALL SELECT 5, 'Calm Rune', 3, 7
  UNION ALL SELECT 5, 'Deathgrip', 1, 2
  UNION ALL SELECT 5, 'Defy', 1, 3
  UNION ALL SELECT 5, 'Discipline', 1, 3
  UNION ALL SELECT 5, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 5, 'En Garde', 1, 2
  UNION ALL SELECT 5, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 5, 'Experimental Hexplate', 1, 3
  UNION ALL SELECT 5, 'Hall of Legends', 2, 1
  UNION ALL SELECT 5, 'Hand Hammer', 1, 1
  UNION ALL SELECT 5, 'Hidden Blade', 1, 3
  UNION ALL SELECT 5, 'Kennen, Keeper of Balance', 1, 1
  UNION ALL SELECT 5, 'Order Rune', 3, 5
  UNION ALL SELECT 5, 'Seat of Power', 2, 1
  UNION ALL SELECT 5, 'Soul Sword', 1, 3
  UNION ALL SELECT 5, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 6, 'Arise!', 1, 3
  UNION ALL SELECT 6, 'B.F. Sword', 1, 3
  UNION ALL SELECT 6, 'Back Off', 1, 3
  UNION ALL SELECT 6, 'Brutalizer', 1, 3
  UNION ALL SELECT 6, 'Calm Rune', 3, 7
  UNION ALL SELECT 6, 'Deathgrip', 1, 2
  UNION ALL SELECT 6, 'Defy', 1, 3
  UNION ALL SELECT 6, 'Discipline', 1, 3
  UNION ALL SELECT 6, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 6, 'En Garde', 1, 3
  UNION ALL SELECT 6, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 6, 'Guards!', 1, 3
  UNION ALL SELECT 6, 'Hall of Legends', 2, 1
  UNION ALL SELECT 6, 'Hidden Blade', 1, 3
  UNION ALL SELECT 6, 'Kennen, Keeper of Balance', 1, 1
  UNION ALL SELECT 6, 'Order Rune', 3, 5
  UNION ALL SELECT 6, 'Seat of Power', 2, 1
  UNION ALL SELECT 6, 'Zaunite Bouncer', 1, 3
  UNION ALL SELECT 6, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 7, 'Arise!', 1, 3
  UNION ALL SELECT 7, 'B.F. Sword', 1, 3
  UNION ALL SELECT 7, 'Back Off', 1, 3
  UNION ALL SELECT 7, 'Brutalizer', 1, 3
  UNION ALL SELECT 7, 'Calm Rune', 3, 7
  UNION ALL SELECT 7, 'Deathgrip', 1, 2
  UNION ALL SELECT 7, 'Relentless Pursuit', 1, 3
  UNION ALL SELECT 7, 'Discipline', 1, 3
  UNION ALL SELECT 7, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 7, 'En Garde', 1, 3
  UNION ALL SELECT 7, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 7, 'Guards!', 1, 3
  UNION ALL SELECT 7, 'Hall of Legends', 2, 1
  UNION ALL SELECT 7, 'Hidden Blade', 1, 3
  UNION ALL SELECT 7, 'Kennen, Keeper of Balance', 1, 1
  UNION ALL SELECT 7, 'Order Rune', 3, 5
  UNION ALL SELECT 7, 'Seat of Power', 2, 1
  UNION ALL SELECT 7, 'Soul Sword', 1, 3
  UNION ALL SELECT 7, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 8, 'Ashe - Focused', 1, 1
  UNION ALL SELECT 8, 'Blood Rush', 1, 2
  UNION ALL SELECT 8, 'Brittle Steel', 4, 1
  UNION ALL SELECT 8, 'Carrion Dredger', 1, 3
  UNION ALL SELECT 8, 'Cleave', 1, 2
  UNION ALL SELECT 8, 'Cull the Weak', 1, 2
  UNION ALL SELECT 8, 'Daring Poro', 1, 2
  UNION ALL SELECT 8, 'Decree of Unity', 4, 1
  UNION ALL SELECT 8, 'Sandstone Chimera', 1, 3
  UNION ALL SELECT 8, 'Faithful Manufactor', 1, 3
  UNION ALL SELECT 8, 'Ahri - Alluring (Launch Exclusive)', 1, 3
  UNION ALL SELECT 8, 'Ferrous Forerunner', 4, 2
  UNION ALL SELECT 8, 'Forbidding Waste', 2, 1
  UNION ALL SELECT 8, 'Forge of the Future', 4, 2
  UNION ALL SELECT 8, 'Fury Rune', 3, 6
  UNION ALL SELECT 8, 'Hextech Ray', 4, 1
  UNION ALL SELECT 8, 'Hidden Blade', 1, 2
  UNION ALL SELECT 8, 'Imperial Decree', 4, 1
  UNION ALL SELECT 8, 'Inferna', 1, 3
  UNION ALL SELECT 8, 'Noxian Emissary', 1, 2
  UNION ALL SELECT 8, 'Noxus Hopeful', 1, 3
  UNION ALL SELECT 8, 'Order Rune', 3, 6
  UNION ALL SELECT 8, 'Pyke - Dockside Butcher', 1, 1
  UNION ALL SELECT 8, 'The Candlelit Sanctum', 2, 1
  UNION ALL SELECT 8, 'Thermo Beam', 4, 2
  UNION ALL SELECT 8, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 8, 'Undertitan', 1, 3
  UNION ALL SELECT 8, 'Vi - Peacekeeper', 1, 1
  UNION ALL SELECT 8, 'Void Rush', 1, 3
  UNION ALL SELECT 9, 'Ashe - Focused', 1, 1
  UNION ALL SELECT 9, 'Blood Rush', 1, 2
  UNION ALL SELECT 9, 'Brittle Steel', 4, 1
  UNION ALL SELECT 9, 'Carrion Dredger', 1, 3
  UNION ALL SELECT 9, 'Cleave', 1, 2
  UNION ALL SELECT 9, 'Cull the Weak', 1, 2
  UNION ALL SELECT 9, 'Daring Poro', 1, 2
  UNION ALL SELECT 9, 'Decree of Unity', 4, 1
  UNION ALL SELECT 9, 'Escaped Grayback', 1, 3
  UNION ALL SELECT 9, 'Faithful Manufactor', 1, 3
  UNION ALL SELECT 9, 'Falling Star', 1, 3
  UNION ALL SELECT 9, 'Ferrous Forerunner', 4, 2
  UNION ALL SELECT 9, 'Forbidding Waste', 2, 1
  UNION ALL SELECT 9, 'Forge of the Future', 4, 2
  UNION ALL SELECT 9, 'Fury Rune', 3, 6
  UNION ALL SELECT 9, 'Hextech Ray', 4, 1
  UNION ALL SELECT 9, 'Hidden Blade', 1, 2
  UNION ALL SELECT 9, 'Imperial Decree', 4, 1
  UNION ALL SELECT 9, 'Inferna', 1, 3
  UNION ALL SELECT 9, 'Noxian Emissary', 1, 2
  UNION ALL SELECT 9, 'Divining Shells', 1, 3
  UNION ALL SELECT 9, 'Order Rune', 3, 6
  UNION ALL SELECT 9, 'Pyke - Dockside Butcher', 1, 1
  UNION ALL SELECT 9, 'The Candlelit Sanctum', 2, 1
  UNION ALL SELECT 9, 'Thermo Beam', 4, 2
  UNION ALL SELECT 9, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 9, 'Undertitan', 1, 3
  UNION ALL SELECT 9, 'Vi - Peacekeeper', 1, 1
  UNION ALL SELECT 9, 'Void Rush', 1, 3
) v JOIN cards c ON c.name = v.nm;

-- --- Events -----------------------------------------------------------
INSERT INTO events (id, name, event_date, location, format) VALUES
  (4, 'Wednesday Locals, week 1', '2025-03-27', 'Game Haven', '1v1'),
  (5, 'Saturday Locals, week 1', '2025-03-30', 'Game Haven', '1v1'),
  (6, 'Wednesday Locals, week 2', '2025-04-03', 'Game Haven', '1v1'),
  (7, 'Saturday Locals, week 2', '2025-04-06', 'Game Haven', '1v1'),
  (8, 'Wednesday Locals, week 3', '2025-04-10', 'Game Haven', '1v1'),
  (9, 'Saturday Locals, week 3', '2025-04-13', 'Game Haven', '1v1'),
  (10, 'Wednesday Locals, week 4', '2025-04-17', 'Game Haven', '1v1'),
  (11, 'Saturday Locals, week 4', '2025-04-20', 'Game Haven', '1v1'),
  (12, 'Wednesday Locals, week 5', '2025-04-24', 'Game Haven', '1v1'),
  (13, 'Saturday Locals, week 5', '2025-04-27', 'Game Haven', '1v1'),
  (14, 'Wednesday Locals, week 6', '2025-05-01', 'Game Haven', '1v1'),
  (15, 'Saturday Locals, week 6', '2025-05-04', 'Game Haven', '1v1'),
  (16, 'Wednesday Locals, week 7', '2025-05-08', 'Game Haven', '1v1'),
  (17, 'Saturday Locals, week 7', '2025-05-11', 'Game Haven', '1v1'),
  (18, 'Wednesday Locals, week 8', '2025-05-15', 'Game Haven', '1v1'),
  (19, 'Saturday Locals, week 8', '2025-05-18', 'Game Haven', '1v1'),
  (20, 'Wednesday Locals, week 9', '2025-05-22', 'Game Haven', '1v1'),
  (21, 'Saturday Locals, week 9', '2025-05-25', 'Game Haven', '1v1'),
  (22, 'Wednesday Locals, week 10', '2025-05-29', 'Game Haven', '1v1'),
  (23, 'Saturday Locals, week 10', '2025-06-01', 'Game Haven', '1v1'),
  (24, 'Wednesday Locals, week 11', '2025-06-05', 'Game Haven', '1v1'),
  (25, 'Saturday Locals, week 11', '2025-06-08', 'Game Haven', '1v1'),
  (26, 'Wednesday Locals, week 12', '2025-06-12', 'Game Haven', '1v1'),
  (27, 'Saturday Locals, week 12', '2025-06-15', 'Game Haven', '1v1'),
  (28, 'Wednesday Locals, week 13', '2025-06-19', 'Game Haven', '1v1'),
  (29, 'Saturday Locals, week 13', '2025-06-22', 'Game Haven', '1v1'),
  (30, 'Wednesday Locals, week 14', '2025-06-26', 'Game Haven', '1v1'),
  (31, 'Saturday Locals, week 14', '2025-06-29', 'Game Haven', '1v1'),
  (32, 'Wednesday Locals, week 15', '2025-07-03', 'Game Haven', '1v1'),
  (33, 'Saturday Locals, week 15', '2025-07-06', 'Game Haven', '1v1'),
  (34, 'Wednesday Locals, week 16', '2025-07-10', 'Game Haven', '1v1'),
  (35, 'Saturday Locals, week 16', '2025-07-13', 'Game Haven', '1v1'),
  (36, 'Wednesday Locals, week 17', '2025-07-17', 'Game Haven', '1v1'),
  (37, 'Saturday Locals, week 17', '2025-07-20', 'Game Haven', '1v1'),
  (38, 'Wednesday Locals, week 18', '2025-07-24', 'Game Haven', '1v1'),
  (39, 'Saturday Locals, week 18', '2025-07-27', 'Game Haven', '1v1'),
  (40, 'Wednesday Locals, week 19', '2025-07-31', 'Game Haven', '1v1'),
  (41, 'Saturday Locals, week 19', '2025-08-03', 'Game Haven', '1v1'),
  (42, 'Wednesday Locals, week 20', '2025-08-07', 'Game Haven', '1v1'),
  (43, 'Saturday Locals, week 20', '2025-08-10', 'Game Haven', '1v1'),
  (44, 'Wednesday Locals, week 21', '2025-08-14', 'Game Haven', '1v1'),
  (45, 'Saturday Locals, week 21', '2025-08-17', 'Game Haven', '1v1'),
  (46, 'Wednesday Locals, week 22', '2025-08-21', 'Game Haven', '1v1'),
  (47, 'Saturday Locals, week 22', '2025-08-24', 'Game Haven', '1v1'),
  (48, 'Wednesday Locals, week 23', '2025-08-28', 'Game Haven', '1v1'),
  (49, 'Saturday Locals, week 23', '2025-08-31', 'Game Haven', '1v1'),
  (50, 'Wednesday Locals, week 24', '2025-09-04', 'Game Haven', '1v1'),
  (51, 'Saturday Locals, week 24', '2025-09-07', 'Game Haven', '1v1'),
  (52, 'Wednesday Locals, week 25', '2025-09-11', 'Game Haven', '1v1'),
  (53, 'Saturday Locals, week 25', '2025-09-14', 'Game Haven', '1v1'),
  (54, 'Wednesday Locals, week 26', '2025-09-18', 'Game Haven', '1v1'),
  (55, 'Saturday Locals, week 26', '2025-09-21', 'Game Haven', '1v1'),
  (56, 'Wednesday Locals, week 27', '2025-09-25', 'Game Haven', '1v1'),
  (57, 'Saturday Locals, week 27', '2025-09-28', 'Game Haven', '1v1'),
  (58, 'Wednesday Locals, week 28', '2025-10-02', 'Game Haven', '1v1'),
  (59, 'Saturday Locals, week 28', '2025-10-05', 'Game Haven', '1v1'),
  (60, 'Wednesday Locals, week 29', '2025-10-09', 'Game Haven', '1v1'),
  (61, 'Saturday Locals, week 29', '2025-10-12', 'Game Haven', '1v1'),
  (62, 'Wednesday Locals, week 30', '2025-10-16', 'Game Haven', '1v1'),
  (63, 'Saturday Locals, week 30', '2025-10-19', 'Game Haven', '1v1'),
  (64, 'Wednesday Locals, week 31', '2025-10-23', 'Game Haven', '1v1'),
  (65, 'Saturday Locals, week 31', '2025-10-26', 'Game Haven', '1v1'),
  (66, 'Wednesday Locals, week 32', '2025-10-30', 'Game Haven', '1v1'),
  (67, 'Saturday Locals, week 32', '2025-11-02', 'Game Haven', '1v1'),
  (68, 'Wednesday Locals, week 33', '2025-11-06', 'Game Haven', '1v1'),
  (69, 'Saturday Locals, week 33', '2025-11-09', 'Game Haven', '1v1'),
  (70, 'Wednesday Locals, week 34', '2025-11-13', 'Game Haven', '1v1'),
  (71, 'Saturday Locals, week 34', '2025-11-16', 'Game Haven', '1v1'),
  (72, 'Wednesday Locals, week 35', '2025-11-20', 'Game Haven', '1v1'),
  (73, 'Saturday Locals, week 35', '2025-11-23', 'Game Haven', '1v1'),
  (74, 'Wednesday Locals, week 36', '2025-11-27', 'Game Haven', '1v1'),
  (75, 'Saturday Locals, week 36', '2025-11-30', 'Game Haven', '1v1'),
  (76, 'Wednesday Locals, week 37', '2025-12-04', 'Game Haven', '1v1'),
  (77, 'Saturday Locals, week 37', '2025-12-07', 'Game Haven', '1v1'),
  (78, 'Wednesday Locals, week 38', '2025-12-11', 'Game Haven', '1v1'),
  (79, 'Saturday Locals, week 38', '2025-12-14', 'Game Haven', '1v1'),
  (80, 'Wednesday Locals, week 39', '2025-12-18', 'Game Haven', '1v1'),
  (81, 'Saturday Locals, week 39', '2025-12-21', 'Game Haven', '1v1'),
  (82, 'Wednesday Locals, week 40', '2025-12-25', 'Game Haven', '1v1'),
  (83, 'Saturday Locals, week 40', '2025-12-28', 'Game Haven', '1v1'),
  (84, 'Wednesday Locals, week 41', '2026-01-01', 'Game Haven', '1v1'),
  (85, 'Saturday Locals, week 41', '2026-01-04', 'Game Haven', '1v1'),
  (86, 'Wednesday Locals, week 42', '2026-01-08', 'Game Haven', '1v1'),
  (87, 'Saturday Locals, week 42', '2026-01-11', 'Game Haven', '1v1'),
  (88, 'Wednesday Locals, week 43', '2026-01-15', 'Game Haven', '1v1'),
  (89, 'Saturday Locals, week 43', '2026-01-18', 'Game Haven', '1v1'),
  (90, 'Wednesday Locals, week 44', '2026-01-22', 'Game Haven', '1v1'),
  (91, 'Saturday Locals, week 44', '2026-01-25', 'Game Haven', '1v1'),
  (92, 'Wednesday Locals, week 45', '2026-01-29', 'Game Haven', '1v1'),
  (93, 'Saturday Locals, week 45', '2026-02-01', 'Game Haven', '1v1'),
  (94, 'Wednesday Locals, week 46', '2026-02-05', 'Game Haven', '1v1'),
  (95, 'Saturday Locals, week 46', '2026-02-08', 'Game Haven', '1v1'),
  (96, 'Wednesday Locals, week 47', '2026-02-12', 'Game Haven', '1v1'),
  (97, 'Saturday Locals, week 47', '2026-02-15', 'Game Haven', '1v1'),
  (98, 'Wednesday Locals, week 48', '2026-02-19', 'Game Haven', '1v1'),
  (99, 'Saturday Locals, week 48', '2026-02-22', 'Game Haven', '1v1'),
  (100, 'Wednesday Locals, week 49', '2026-02-26', 'Game Haven', '1v1'),
  (101, 'Saturday Locals, week 49', '2026-03-01', 'Game Haven', '1v1'),
  (102, 'Wednesday Locals, week 50', '2026-03-05', 'Game Haven', '1v1'),
  (103, 'Saturday Locals, week 50', '2026-03-08', 'Game Haven', '1v1'),
  (104, 'Wednesday Locals, week 51', '2026-03-12', 'Game Haven', '1v1'),
  (105, 'Saturday Locals, week 51', '2026-03-15', 'Game Haven', '1v1'),
  (106, 'Wednesday Locals, week 52', '2026-03-19', 'Game Haven', '1v1'),
  (107, 'Saturday Locals, week 52', '2026-03-22', 'Game Haven', '1v1'),
  (108, 'Wednesday Locals, week 53', '2026-03-26', 'Game Haven', '1v1'),
  (109, 'Saturday Locals, week 53', '2026-03-29', 'Game Haven', '1v1'),
  (110, 'Wednesday Locals, week 54', '2026-04-02', 'Game Haven', '1v1'),
  (111, 'Saturday Locals, week 54', '2026-04-05', 'Game Haven', '1v1'),
  (112, 'Wednesday Locals, week 55', '2026-04-09', 'Game Haven', '1v1'),
  (113, 'Saturday Locals, week 55', '2026-04-12', 'Game Haven', '1v1'),
  (114, 'Wednesday Locals, week 56', '2026-04-16', 'Game Haven', '1v1'),
  (115, 'Saturday Locals, week 56', '2026-04-19', 'Game Haven', '1v1'),
  (116, 'Wednesday Locals, week 57', '2026-04-23', 'Game Haven', '1v1'),
  (117, 'Saturday Locals, week 57', '2026-04-26', 'Game Haven', '1v1'),
  (118, 'Wednesday Locals, week 58', '2026-04-30', 'Game Haven', '1v1'),
  (119, 'Saturday Locals, week 58', '2026-05-03', 'Game Haven', '1v1'),
  (120, 'Wednesday Locals, week 59', '2026-05-07', 'Game Haven', '1v1'),
  (121, 'Saturday Locals, week 59', '2026-05-10', 'Game Haven', '1v1'),
  (122, 'Wednesday Locals, week 60', '2026-05-14', 'Game Haven', '1v1'),
  (123, 'Saturday Locals, week 60', '2026-05-17', 'Game Haven', '1v1'),
  (124, 'Wednesday Locals, week 61', '2026-05-21', 'Game Haven', '1v1'),
  (125, 'Saturday Locals, week 61', '2026-05-24', 'Game Haven', '1v1'),
  (126, 'Wednesday Locals, week 62', '2026-05-28', 'Game Haven', '1v1'),
  (127, 'Saturday Locals, week 62', '2026-05-31', 'Game Haven', '1v1'),
  (128, 'Wednesday Locals, week 63', '2026-06-04', 'Game Haven', '1v1'),
  (129, 'Saturday Locals, week 63', '2026-06-07', 'Game Haven', '1v1'),
  (130, 'Wednesday Locals, week 64', '2026-06-11', 'Game Haven', '1v1'),
  (131, 'Saturday Locals, week 64', '2026-06-14', 'Game Haven', '1v1'),
  (132, 'Wednesday Locals, week 65', '2026-06-18', 'Game Haven', '1v1'),
  (133, 'Saturday Locals, week 65', '2026-06-21', 'Game Haven', '1v1'),
  (134, 'Wednesday Locals, week 66', '2026-06-25', 'Game Haven', '1v1'),
  (135, 'Saturday Locals, week 66', '2026-06-28', 'Game Haven', '1v1'),
  (136, 'Wednesday Locals, week 67', '2026-07-02', 'Game Haven', '1v1'),
  (137, 'Saturday Locals, week 67', '2026-07-05', 'Game Haven', '1v1'),
  (138, 'Wednesday Locals, week 68', '2026-07-09', 'Game Haven', '1v1'),
  (139, 'Saturday Locals, week 68', '2026-07-12', 'Game Haven', '1v1'),
  (140, 'Wednesday Locals, week 69', '2026-07-16', 'Game Haven', '1v1'),
  (141, 'Saturday Locals, week 69', '2026-07-19', 'Game Haven', '1v1'),
  (142, 'Wednesday Locals, week 70', '2026-07-23', 'Game Haven', '1v1'),
  (143, 'Saturday Locals, week 70', '2026-07-26', 'Game Haven', '1v1'),
  (144, 'Wednesday Locals, week 71', '2026-07-30', 'Game Haven', '1v1'),
  (145, 'Saturday Locals, week 71', '2026-08-02', 'Game Haven', '1v1'),
  (146, 'Wednesday Locals, week 72', '2026-08-06', 'Game Haven', '1v1'),
  (147, 'Saturday Locals, week 72', '2026-08-09', 'Game Haven', '1v1'),
  (148, 'Wednesday Locals, week 73', '2026-08-13', 'Game Haven', '1v1'),
  (149, 'Saturday Locals, week 73', '2026-08-16', 'Game Haven', '1v1'),
  (150, 'Wednesday Locals, week 74', '2026-08-20', 'Game Haven', '1v1'),
  (151, 'Saturday Locals, week 74', '2026-08-23', 'Game Haven', '1v1'),
  (152, 'Wednesday Locals, week 75', '2026-08-27', 'Game Haven', '1v1'),
  (153, 'Saturday Locals, week 75', '2026-08-30', 'Game Haven', '1v1'),
  (154, 'Wednesday Locals, week 76', '2026-09-03', 'Game Haven', '1v1'),
  (155, 'Saturday Locals, week 76', '2026-09-06', 'Game Haven', '1v1'),
  (156, 'Wednesday Locals, week 77', '2026-09-10', 'Game Haven', '1v1'),
  (157, 'Saturday Locals, week 77', '2026-09-13', 'Game Haven', '1v1'),
  (158, 'Wednesday Locals, week 78', '2026-09-17', 'Game Haven', '1v1'),
  (159, 'Saturday Locals, week 78', '2026-09-20', 'Game Haven', '1v1'),
  (160, 'Wednesday Locals, week 79', '2026-09-24', 'Game Haven', '1v1'),
  (161, 'Saturday Locals, week 79', '2026-09-27', 'Game Haven', '1v1'),
  (162, 'Wednesday Locals, week 80', '2026-10-01', 'Game Haven', '1v1'),
  (163, 'Saturday Locals, week 80', '2026-10-04', 'Game Haven', '1v1'),
  (164, 'Wednesday Locals, week 81', '2026-10-08', 'Game Haven', '1v1'),
  (165, 'Saturday Locals, week 81', '2026-10-11', 'Game Haven', '1v1'),
  (166, 'Wednesday Locals, week 82', '2026-10-15', 'Game Haven', '1v1'),
  (167, 'Saturday Locals, week 82', '2026-10-18', 'Game Haven', '1v1'),
  (168, 'Wednesday Locals, week 83', '2026-10-22', 'Game Haven', '1v1'),
  (169, 'Saturday Locals, week 83', '2026-10-25', 'Game Haven', '1v1'),
  (170, 'Wednesday Locals, week 84', '2026-10-29', 'Game Haven', '1v1'),
  (171, 'Saturday Locals, week 84', '2026-11-01', 'Game Haven', '1v1'),
  (172, 'Wednesday Locals, week 85', '2026-11-05', 'Game Haven', '1v1'),
  (173, 'Saturday Locals, week 85', '2026-11-08', 'Game Haven', '1v1');

-- --- Matches ----------------------------------------------------------
INSERT INTO matches
  (id, deck_version_id, archetype_id, opponent_note, event_id,
   round_no, played_at)
VALUES
  (9, 1, 2, NULL, 4, 1, '2025-03-27 18:00:00'),
  (10, 1, 3, NULL, 4, 2, '2025-03-27 19:00:00'),
  (11, 1, 5, NULL, 4, 3, '2025-03-27 20:00:00'),
  (12, 1, 3, NULL, 4, 4, '2025-03-27 21:00:00'),
  (13, 1, 3, NULL, 4, 5, '2025-03-27 17:00:00'),
  (14, 1, 1, NULL, 4, 6, '2025-03-27 18:00:00'),
  (15, 1, 1, NULL, 4, 7, '2025-03-27 19:00:00'),
  (16, 1, 3, NULL, 4, 8, '2025-03-27 20:00:00'),
  (17, 1, 3, NULL, 5, 1, '2025-03-30 18:00:00'),
  (18, 1, 4, NULL, 5, 2, '2025-03-30 19:00:00'),
  (19, 1, 1, NULL, 5, 3, '2025-03-30 20:00:00'),
  (20, 1, 3, NULL, 5, 4, '2025-03-30 21:00:00'),
  (21, 1, 3, NULL, 5, 5, '2025-03-30 17:00:00'),
  (22, 1, 3, NULL, 5, 6, '2025-03-30 18:00:00'),
  (23, 1, 5, NULL, 5, 7, '2025-03-30 19:00:00'),
  (24, 1, 2, NULL, 6, 1, '2025-04-03 18:00:00'),
  (25, 1, 4, NULL, 6, 2, '2025-04-03 19:00:00'),
  (26, 1, 4, NULL, 6, 3, '2025-04-03 20:00:00'),
  (27, 1, 2, NULL, 6, 4, '2025-04-03 21:00:00'),
  (28, 1, 1, NULL, 6, 5, '2025-04-03 17:00:00'),
  (29, 1, 2, NULL, 6, 6, '2025-04-03 18:00:00'),
  (30, 1, 1, NULL, 6, 7, '2025-04-03 19:00:00'),
  (31, 1, 2, NULL, 6, 8, '2025-04-03 20:00:00'),
  (32, 1, 3, NULL, 7, 1, '2025-04-06 18:00:00'),
  (33, 1, 1, NULL, 7, 2, '2025-04-06 19:00:00'),
  (34, 1, 4, NULL, 7, 3, '2025-04-06 20:00:00'),
  (35, 1, 1, NULL, 7, 4, '2025-04-06 21:00:00'),
  (36, 1, 2, NULL, 7, 5, '2025-04-06 17:00:00'),
  (37, 1, 1, NULL, 7, 6, '2025-04-06 18:00:00'),
  (38, 1, 2, NULL, 7, 7, '2025-04-06 19:00:00'),
  (39, 1, 1, NULL, 7, 8, '2025-04-06 20:00:00'),
  (40, 1, 4, NULL, 8, 1, '2025-04-10 18:00:00'),
  (41, 1, 1, NULL, 8, 2, '2025-04-10 19:00:00'),
  (42, 1, 1, NULL, 8, 3, '2025-04-10 20:00:00'),
  (43, 1, 3, NULL, 8, 4, '2025-04-10 21:00:00'),
  (44, 1, 2, NULL, 8, 5, '2025-04-10 17:00:00'),
  (45, 1, 1, NULL, 8, 6, '2025-04-10 18:00:00'),
  (46, 1, 1, NULL, 9, 1, '2025-04-13 18:00:00'),
  (47, 1, 1, NULL, 9, 2, '2025-04-13 19:00:00'),
  (48, 1, 2, NULL, 9, 3, '2025-04-13 20:00:00'),
  (49, 1, 1, NULL, 9, 4, '2025-04-13 21:00:00'),
  (50, 1, 1, NULL, 9, 5, '2025-04-13 17:00:00'),
  (51, 1, 3, NULL, 9, 6, '2025-04-13 18:00:00'),
  (52, 1, 3, NULL, NULL, NULL, '2025-04-17 18:00:00'),
  (53, 1, 1, NULL, NULL, NULL, '2025-04-17 19:00:00'),
  (54, 1, 4, NULL, NULL, NULL, '2025-04-17 20:00:00'),
  (55, 1, 1, NULL, NULL, NULL, '2025-04-17 21:00:00'),
  (56, 1, 4, NULL, NULL, NULL, '2025-04-17 17:00:00'),
  (57, 1, 1, NULL, NULL, NULL, '2025-04-17 18:00:00'),
  (58, 1, 4, NULL, NULL, NULL, '2025-04-17 19:00:00'),
  (59, 1, 1, NULL, 11, 1, '2025-04-20 18:00:00'),
  (60, 1, 3, NULL, 11, 2, '2025-04-20 19:00:00'),
  (61, 1, 2, NULL, 11, 3, '2025-04-20 20:00:00'),
  (62, 1, 1, NULL, 11, 4, '2025-04-20 21:00:00'),
  (63, 1, 1, NULL, 11, 5, '2025-04-20 17:00:00'),
  (64, 1, 1, NULL, 11, 6, '2025-04-20 18:00:00'),
  (65, 1, 3, NULL, 12, 1, '2025-04-24 18:00:00'),
  (66, 1, 1, NULL, 12, 2, '2025-04-24 19:00:00'),
  (67, 1, 1, NULL, 12, 3, '2025-04-24 20:00:00'),
  (68, 1, 1, NULL, 12, 4, '2025-04-24 21:00:00'),
  (69, 1, 3, NULL, 12, 5, '2025-04-24 17:00:00'),
  (70, 1, 2, NULL, 12, 6, '2025-04-24 18:00:00'),
  (71, 1, 5, NULL, 12, 7, '2025-04-24 19:00:00'),
  (72, 1, 4, NULL, 13, 1, '2025-04-27 18:00:00'),
  (73, 1, 2, NULL, 13, 2, '2025-04-27 19:00:00'),
  (74, 1, 1, NULL, 13, 3, '2025-04-27 20:00:00'),
  (75, 1, 3, NULL, 13, 4, '2025-04-27 21:00:00'),
  (76, 1, 1, NULL, 13, 5, '2025-04-27 17:00:00'),
  (77, 1, 2, NULL, 13, 6, '2025-04-27 18:00:00'),
  (78, 1, 1, NULL, 13, 7, '2025-04-27 19:00:00'),
  (79, 1, 4, NULL, 14, 1, '2025-05-01 18:00:00'),
  (80, 1, 3, NULL, 14, 2, '2025-05-01 19:00:00'),
  (81, 1, 1, NULL, 14, 3, '2025-05-01 20:00:00'),
  (82, 1, 1, NULL, 14, 4, '2025-05-01 21:00:00'),
  (83, 1, 1, NULL, 14, 5, '2025-05-01 17:00:00'),
  (84, 1, 4, NULL, 14, 6, '2025-05-01 18:00:00'),
  (85, 1, 4, NULL, 14, 7, '2025-05-01 19:00:00'),
  (86, 1, 3, NULL, 15, 1, '2025-05-04 18:00:00'),
  (87, 1, 1, NULL, 15, 2, '2025-05-04 19:00:00'),
  (88, 1, 3, NULL, 15, 3, '2025-05-04 20:00:00'),
  (89, 1, 1, NULL, 15, 4, '2025-05-04 21:00:00'),
  (90, 1, 3, NULL, 15, 5, '2025-05-04 17:00:00'),
  (91, 1, 2, NULL, 15, 6, '2025-05-04 18:00:00'),
  (92, 1, 3, NULL, 16, 1, '2025-05-08 18:00:00'),
  (93, 1, 2, NULL, 16, 2, '2025-05-08 19:00:00'),
  (94, 1, 3, NULL, 16, 3, '2025-05-08 20:00:00'),
  (95, 1, 3, NULL, 16, 4, '2025-05-08 21:00:00'),
  (96, 1, 1, NULL, 16, 5, '2025-05-08 17:00:00'),
  (97, 1, 3, NULL, 16, 6, '2025-05-08 18:00:00'),
  (98, 1, 3, NULL, 16, 7, '2025-05-08 19:00:00'),
  (99, 1, 2, NULL, NULL, NULL, '2025-05-11 18:00:00'),
  (100, 1, 3, NULL, NULL, NULL, '2025-05-11 19:00:00'),
  (101, 1, 1, NULL, NULL, NULL, '2025-05-11 20:00:00'),
  (102, 1, 1, NULL, NULL, NULL, '2025-05-11 21:00:00'),
  (103, 1, 4, NULL, NULL, NULL, '2025-05-11 17:00:00'),
  (104, 1, 3, NULL, NULL, NULL, '2025-05-11 18:00:00'),
  (105, 1, 3, NULL, NULL, NULL, '2025-05-11 19:00:00'),
  (106, 1, 5, NULL, NULL, NULL, '2025-05-11 20:00:00'),
  (107, 1, 2, NULL, 18, 1, '2025-05-15 18:00:00'),
  (108, 1, 2, NULL, 18, 2, '2025-05-15 19:00:00'),
  (109, 1, 3, NULL, 18, 3, '2025-05-15 20:00:00'),
  (110, 1, 4, NULL, 18, 4, '2025-05-15 21:00:00'),
  (111, 1, 5, NULL, 18, 5, '2025-05-15 17:00:00'),
  (112, 1, 3, NULL, 18, 6, '2025-05-15 18:00:00'),
  (113, 1, 3, NULL, 18, 7, '2025-05-15 19:00:00'),
  (114, 1, 3, NULL, 19, 1, '2025-05-18 18:00:00'),
  (115, 1, 1, NULL, 19, 2, '2025-05-18 19:00:00'),
  (116, 1, 4, NULL, 19, 3, '2025-05-18 20:00:00'),
  (117, 1, 3, NULL, 19, 4, '2025-05-18 21:00:00'),
  (118, 1, 3, NULL, 19, 5, '2025-05-18 17:00:00'),
  (119, 1, 4, NULL, 19, 6, '2025-05-18 18:00:00'),
  (120, 1, 2, NULL, 20, 1, '2025-05-22 18:00:00'),
  (121, 1, 2, NULL, 20, 2, '2025-05-22 19:00:00'),
  (122, 1, 3, NULL, 20, 3, '2025-05-22 20:00:00'),
  (123, 1, 3, NULL, 20, 4, '2025-05-22 21:00:00'),
  (124, 1, 3, NULL, 20, 5, '2025-05-22 17:00:00'),
  (125, 1, 1, NULL, 20, 6, '2025-05-22 18:00:00'),
  (126, 1, 2, NULL, 20, 7, '2025-05-22 19:00:00'),
  (127, 1, 2, NULL, 20, 8, '2025-05-22 20:00:00'),
  (128, 1, 4, NULL, 21, 1, '2025-05-25 18:00:00'),
  (129, 1, 3, NULL, 21, 2, '2025-05-25 19:00:00'),
  (130, 1, 1, NULL, 21, 3, '2025-05-25 20:00:00'),
  (131, 1, 3, NULL, 21, 4, '2025-05-25 21:00:00'),
  (132, 1, 2, NULL, 21, 5, '2025-05-25 17:00:00'),
  (133, 1, 3, NULL, 21, 6, '2025-05-25 18:00:00'),
  (134, 1, 1, NULL, 21, 7, '2025-05-25 19:00:00'),
  (135, 1, 3, NULL, 22, 1, '2025-05-29 18:00:00'),
  (136, 1, 3, NULL, 22, 2, '2025-05-29 19:00:00'),
  (137, 1, 3, NULL, 22, 3, '2025-05-29 20:00:00'),
  (138, 1, 4, NULL, 22, 4, '2025-05-29 21:00:00'),
  (139, 1, 1, NULL, 22, 5, '2025-05-29 17:00:00'),
  (140, 1, 5, NULL, 22, 6, '2025-05-29 18:00:00'),
  (141, 1, 3, NULL, 22, 7, '2025-05-29 19:00:00'),
  (142, 1, 1, NULL, 22, 8, '2025-05-29 20:00:00'),
  (143, 3, 2, NULL, 23, 1, '2025-06-01 18:00:00'),
  (144, 3, 1, NULL, 23, 2, '2025-06-01 19:00:00'),
  (145, 3, 4, NULL, 23, 3, '2025-06-01 20:00:00'),
  (146, 3, 1, NULL, 23, 4, '2025-06-01 21:00:00'),
  (147, 3, 3, NULL, 23, 5, '2025-06-01 17:00:00'),
  (148, 3, 3, NULL, 23, 6, '2025-06-01 18:00:00'),
  (149, 3, 1, NULL, 23, 7, '2025-06-01 19:00:00'),
  (150, 3, 1, NULL, NULL, NULL, '2025-06-05 18:00:00'),
  (151, 3, 4, NULL, NULL, NULL, '2025-06-05 19:00:00'),
  (152, 3, 1, NULL, NULL, NULL, '2025-06-05 20:00:00'),
  (153, 3, 2, NULL, NULL, NULL, '2025-06-05 21:00:00'),
  (154, 3, 4, NULL, NULL, NULL, '2025-06-05 17:00:00'),
  (155, 3, 1, NULL, NULL, NULL, '2025-06-05 18:00:00'),
  (156, 3, 2, NULL, 25, 1, '2025-06-08 18:00:00'),
  (157, 3, 2, NULL, 25, 2, '2025-06-08 19:00:00'),
  (158, 3, 5, NULL, 25, 3, '2025-06-08 20:00:00'),
  (159, 3, 3, NULL, 25, 4, '2025-06-08 21:00:00'),
  (160, 3, 5, NULL, 25, 5, '2025-06-08 17:00:00'),
  (161, 3, 3, NULL, 25, 6, '2025-06-08 18:00:00'),
  (162, 3, 1, NULL, 25, 7, '2025-06-08 19:00:00'),
  (163, 3, 2, NULL, 26, 1, '2025-06-12 18:00:00'),
  (164, 3, 2, NULL, 26, 2, '2025-06-12 19:00:00'),
  (165, 3, 4, NULL, 26, 3, '2025-06-12 20:00:00'),
  (166, 3, 1, NULL, 26, 4, '2025-06-12 21:00:00'),
  (167, 3, 1, NULL, 26, 5, '2025-06-12 17:00:00'),
  (168, 3, 1, NULL, 26, 6, '2025-06-12 18:00:00'),
  (169, 3, 3, NULL, 26, 7, '2025-06-12 19:00:00'),
  (170, 3, 4, NULL, 26, 8, '2025-06-12 20:00:00'),
  (171, 3, 2, NULL, 27, 1, '2025-06-15 18:00:00'),
  (172, 3, 4, NULL, 27, 2, '2025-06-15 19:00:00'),
  (173, 3, 3, NULL, 27, 3, '2025-06-15 20:00:00'),
  (174, 3, 1, NULL, 27, 4, '2025-06-15 21:00:00'),
  (175, 3, 1, NULL, 27, 5, '2025-06-15 17:00:00'),
  (176, 3, 4, NULL, 27, 6, '2025-06-15 18:00:00'),
  (177, 3, 1, NULL, 27, 7, '2025-06-15 19:00:00'),
  (178, 3, 2, NULL, 27, 8, '2025-06-15 20:00:00'),
  (179, 3, 1, NULL, 28, 1, '2025-06-19 18:00:00'),
  (180, 3, 2, NULL, 28, 2, '2025-06-19 19:00:00'),
  (181, 3, 2, NULL, 28, 3, '2025-06-19 20:00:00'),
  (182, 3, 3, NULL, 28, 4, '2025-06-19 21:00:00'),
  (183, 3, 2, NULL, 28, 5, '2025-06-19 17:00:00'),
  (184, 3, 1, NULL, 28, 6, '2025-06-19 18:00:00'),
  (185, 3, 5, NULL, 28, 7, '2025-06-19 19:00:00'),
  (186, 3, 1, NULL, 28, 8, '2025-06-19 20:00:00'),
  (187, 3, 1, NULL, 29, 1, '2025-06-22 18:00:00'),
  (188, 3, 1, NULL, 29, 2, '2025-06-22 19:00:00'),
  (189, 3, 1, NULL, 29, 3, '2025-06-22 20:00:00'),
  (190, 3, 2, NULL, 29, 4, '2025-06-22 21:00:00'),
  (191, 3, 3, NULL, 29, 5, '2025-06-22 17:00:00'),
  (192, 3, 2, NULL, 29, 6, '2025-06-22 18:00:00'),
  (193, 3, 2, NULL, 29, 7, '2025-06-22 19:00:00'),
  (194, 3, 1, NULL, 29, 8, '2025-06-22 20:00:00'),
  (195, 3, 2, NULL, 30, 1, '2025-06-26 18:00:00'),
  (196, 3, 4, NULL, 30, 2, '2025-06-26 19:00:00'),
  (197, 3, 2, NULL, 30, 3, '2025-06-26 20:00:00'),
  (198, 3, 1, NULL, 30, 4, '2025-06-26 21:00:00'),
  (199, 3, 3, NULL, 30, 5, '2025-06-26 17:00:00'),
  (200, 3, 1, NULL, 30, 6, '2025-06-26 18:00:00'),
  (201, 3, 3, NULL, 30, 7, '2025-06-26 19:00:00'),
  (202, 3, 2, NULL, 30, 8, '2025-06-26 20:00:00'),
  (203, 3, 1, NULL, NULL, NULL, '2025-06-29 18:00:00'),
  (204, 3, 3, NULL, NULL, NULL, '2025-06-29 19:00:00'),
  (205, 3, 1, NULL, NULL, NULL, '2025-06-29 20:00:00'),
  (206, 3, 1, NULL, NULL, NULL, '2025-06-29 21:00:00'),
  (207, 3, 2, NULL, NULL, NULL, '2025-06-29 17:00:00'),
  (208, 3, 1, NULL, NULL, NULL, '2025-06-29 18:00:00'),
  (209, 3, 1, NULL, 32, 1, '2025-07-03 18:00:00'),
  (210, 3, 3, NULL, 32, 2, '2025-07-03 19:00:00'),
  (211, 3, 2, NULL, 32, 3, '2025-07-03 20:00:00'),
  (212, 3, 3, NULL, 32, 4, '2025-07-03 21:00:00'),
  (213, 3, 4, NULL, 32, 5, '2025-07-03 17:00:00'),
  (214, 3, 1, NULL, 32, 6, '2025-07-03 18:00:00'),
  (215, 3, 3, NULL, 32, 7, '2025-07-03 19:00:00'),
  (216, 3, 3, NULL, 33, 1, '2025-07-06 18:00:00'),
  (217, 3, 4, NULL, 33, 2, '2025-07-06 19:00:00'),
  (218, 3, 2, NULL, 33, 3, '2025-07-06 20:00:00'),
  (219, 3, 1, NULL, 33, 4, '2025-07-06 21:00:00'),
  (220, 3, 2, NULL, 33, 5, '2025-07-06 17:00:00'),
  (221, 3, 1, NULL, 33, 6, '2025-07-06 18:00:00'),
  (222, 3, 2, NULL, 33, 7, '2025-07-06 19:00:00'),
  (223, 3, 5, NULL, 33, 8, '2025-07-06 20:00:00'),
  (224, 3, 4, NULL, 34, 1, '2025-07-10 18:00:00'),
  (225, 3, 2, NULL, 34, 2, '2025-07-10 19:00:00'),
  (226, 3, 3, NULL, 34, 3, '2025-07-10 20:00:00'),
  (227, 3, 3, NULL, 34, 4, '2025-07-10 21:00:00'),
  (228, 3, 3, NULL, 34, 5, '2025-07-10 17:00:00'),
  (229, 3, 2, NULL, 34, 6, '2025-07-10 18:00:00'),
  (230, 3, 3, NULL, 35, 1, '2025-07-13 18:00:00'),
  (231, 3, 4, NULL, 35, 2, '2025-07-13 19:00:00'),
  (232, 3, 1, NULL, 35, 3, '2025-07-13 20:00:00'),
  (233, 3, 3, NULL, 35, 4, '2025-07-13 21:00:00'),
  (234, 3, 1, NULL, 35, 5, '2025-07-13 17:00:00'),
  (235, 3, 1, NULL, 35, 6, '2025-07-13 18:00:00'),
  (236, 3, 4, NULL, 35, 7, '2025-07-13 19:00:00'),
  (237, 3, 4, NULL, 35, 8, '2025-07-13 20:00:00'),
  (238, 3, 4, NULL, 36, 1, '2025-07-17 18:00:00'),
  (239, 3, 1, NULL, 36, 2, '2025-07-17 19:00:00'),
  (240, 3, 1, NULL, 36, 3, '2025-07-17 20:00:00'),
  (241, 3, 1, NULL, 36, 4, '2025-07-17 21:00:00'),
  (242, 3, 2, NULL, 36, 5, '2025-07-17 17:00:00'),
  (243, 3, 3, NULL, 36, 6, '2025-07-17 18:00:00'),
  (244, 3, 3, NULL, 36, 7, '2025-07-17 19:00:00'),
  (245, 3, 2, NULL, 37, 1, '2025-07-20 18:00:00'),
  (246, 3, 2, NULL, 37, 2, '2025-07-20 19:00:00'),
  (247, 3, 1, NULL, 37, 3, '2025-07-20 20:00:00'),
  (248, 3, 3, NULL, 37, 4, '2025-07-20 21:00:00'),
  (249, 3, 2, NULL, 37, 5, '2025-07-20 17:00:00'),
  (250, 3, 4, NULL, 37, 6, '2025-07-20 18:00:00'),
  (251, 3, 4, NULL, 37, 7, '2025-07-20 19:00:00'),
  (252, 3, 4, NULL, 37, 8, '2025-07-20 20:00:00'),
  (253, 3, 1, NULL, NULL, NULL, '2025-07-24 18:00:00'),
  (254, 3, 1, NULL, NULL, NULL, '2025-07-24 19:00:00'),
  (255, 3, 1, NULL, NULL, NULL, '2025-07-24 20:00:00'),
  (256, 3, 1, NULL, NULL, NULL, '2025-07-24 21:00:00'),
  (257, 3, 3, NULL, NULL, NULL, '2025-07-24 17:00:00'),
  (258, 3, 1, NULL, NULL, NULL, '2025-07-24 18:00:00'),
  (259, 3, 2, NULL, NULL, NULL, '2025-07-24 19:00:00'),
  (260, 3, 1, NULL, 39, 1, '2025-07-27 18:00:00'),
  (261, 3, 4, NULL, 39, 2, '2025-07-27 19:00:00'),
  (262, 3, 1, NULL, 39, 3, '2025-07-27 20:00:00'),
  (263, 3, 1, NULL, 39, 4, '2025-07-27 21:00:00'),
  (264, 3, 3, NULL, 39, 5, '2025-07-27 17:00:00'),
  (265, 3, 3, NULL, 39, 6, '2025-07-27 18:00:00'),
  (266, 3, 1, NULL, 39, 7, '2025-07-27 19:00:00'),
  (267, 3, 2, NULL, 39, 8, '2025-07-27 20:00:00'),
  (268, 3, 1, NULL, 40, 1, '2025-07-31 18:00:00'),
  (269, 3, 2, NULL, 40, 2, '2025-07-31 19:00:00'),
  (270, 3, 1, NULL, 40, 3, '2025-07-31 20:00:00'),
  (271, 3, 1, NULL, 40, 4, '2025-07-31 21:00:00'),
  (272, 3, 1, NULL, 40, 5, '2025-07-31 17:00:00'),
  (273, 3, 2, NULL, 40, 6, '2025-07-31 18:00:00'),
  (274, 3, 2, NULL, 40, 7, '2025-07-31 19:00:00'),
  (275, 3, 2, NULL, 40, 8, '2025-07-31 20:00:00'),
  (276, 2, 3, NULL, 41, 1, '2025-08-03 18:00:00'),
  (277, 2, 3, NULL, 41, 2, '2025-08-03 19:00:00'),
  (278, 2, 2, NULL, 41, 3, '2025-08-03 20:00:00'),
  (279, 2, 1, NULL, 41, 4, '2025-08-03 21:00:00'),
  (280, 2, 1, NULL, 41, 5, '2025-08-03 17:00:00'),
  (281, 2, 2, NULL, 41, 6, '2025-08-03 18:00:00'),
  (282, 2, 3, NULL, 41, 7, '2025-08-03 19:00:00'),
  (283, 2, 5, NULL, 42, 1, '2025-08-07 18:00:00'),
  (284, 2, 4, NULL, 42, 2, '2025-08-07 19:00:00'),
  (285, 2, 2, NULL, 42, 3, '2025-08-07 20:00:00'),
  (286, 2, 2, NULL, 42, 4, '2025-08-07 21:00:00'),
  (287, 2, 2, NULL, 42, 5, '2025-08-07 17:00:00'),
  (288, 2, 2, NULL, 42, 6, '2025-08-07 18:00:00'),
  (289, 2, 2, NULL, 43, 1, '2025-08-10 18:00:00'),
  (290, 2, 1, NULL, 43, 2, '2025-08-10 19:00:00'),
  (291, 2, 4, NULL, 43, 3, '2025-08-10 20:00:00'),
  (292, 2, 1, NULL, 43, 4, '2025-08-10 21:00:00'),
  (293, 2, 2, NULL, 43, 5, '2025-08-10 17:00:00'),
  (294, 2, 3, NULL, 43, 6, '2025-08-10 18:00:00'),
  (295, 2, 5, NULL, 43, 7, '2025-08-10 19:00:00'),
  (296, 2, 4, NULL, 44, 1, '2025-08-14 18:00:00'),
  (297, 2, 3, NULL, 44, 2, '2025-08-14 19:00:00'),
  (298, 2, 1, NULL, 44, 3, '2025-08-14 20:00:00'),
  (299, 2, 2, NULL, 44, 4, '2025-08-14 21:00:00'),
  (300, 2, 3, NULL, 44, 5, '2025-08-14 17:00:00'),
  (301, 2, 3, NULL, 44, 6, '2025-08-14 18:00:00'),
  (302, 2, 2, NULL, 44, 7, '2025-08-14 19:00:00'),
  (303, 2, 2, NULL, NULL, NULL, '2025-08-17 18:00:00'),
  (304, 2, 2, NULL, NULL, NULL, '2025-08-17 19:00:00'),
  (305, 2, 2, NULL, NULL, NULL, '2025-08-17 20:00:00'),
  (306, 2, 2, NULL, NULL, NULL, '2025-08-17 21:00:00'),
  (307, 2, 3, NULL, NULL, NULL, '2025-08-17 17:00:00'),
  (308, 2, 1, NULL, NULL, NULL, '2025-08-17 18:00:00'),
  (309, 2, 2, NULL, NULL, NULL, '2025-08-17 19:00:00'),
  (310, 2, 2, NULL, 46, 1, '2025-08-21 18:00:00'),
  (311, 2, 2, NULL, 46, 2, '2025-08-21 19:00:00'),
  (312, 2, 3, NULL, 46, 3, '2025-08-21 20:00:00'),
  (313, 2, 2, NULL, 46, 4, '2025-08-21 21:00:00'),
  (314, 2, 3, NULL, 46, 5, '2025-08-21 17:00:00'),
  (315, 2, 1, NULL, 46, 6, '2025-08-21 18:00:00'),
  (316, 2, 1, NULL, 47, 1, '2025-08-24 18:00:00'),
  (317, 2, 3, NULL, 47, 2, '2025-08-24 19:00:00'),
  (318, 2, 1, NULL, 47, 3, '2025-08-24 20:00:00'),
  (319, 2, 1, NULL, 47, 4, '2025-08-24 21:00:00'),
  (320, 2, 3, NULL, 47, 5, '2025-08-24 17:00:00'),
  (321, 2, 1, NULL, 47, 6, '2025-08-24 18:00:00'),
  (322, 2, 1, NULL, 47, 7, '2025-08-24 19:00:00'),
  (323, 2, 1, NULL, 48, 1, '2025-08-28 18:00:00'),
  (324, 2, 2, NULL, 48, 2, '2025-08-28 19:00:00'),
  (325, 2, 2, NULL, 48, 3, '2025-08-28 20:00:00'),
  (326, 2, 3, NULL, 48, 4, '2025-08-28 21:00:00'),
  (327, 2, 1, NULL, 48, 5, '2025-08-28 17:00:00'),
  (328, 2, 2, NULL, 48, 6, '2025-08-28 18:00:00'),
  (329, 2, 2, NULL, 48, 7, '2025-08-28 19:00:00'),
  (330, 2, 1, NULL, 48, 8, '2025-08-28 20:00:00'),
  (331, 2, 3, NULL, 49, 1, '2025-08-31 18:00:00'),
  (332, 2, 3, NULL, 49, 2, '2025-08-31 19:00:00'),
  (333, 2, 3, NULL, 49, 3, '2025-08-31 20:00:00'),
  (334, 2, 3, NULL, 49, 4, '2025-08-31 21:00:00'),
  (335, 2, 4, NULL, 49, 5, '2025-08-31 17:00:00'),
  (336, 2, 1, NULL, 49, 6, '2025-08-31 18:00:00'),
  (337, 2, 4, NULL, 49, 7, '2025-08-31 19:00:00'),
  (338, 2, 1, NULL, 49, 8, '2025-08-31 20:00:00'),
  (339, 2, 4, NULL, 50, 1, '2025-09-04 18:00:00'),
  (340, 2, 2, NULL, 50, 2, '2025-09-04 19:00:00'),
  (341, 2, 4, NULL, 50, 3, '2025-09-04 20:00:00'),
  (342, 2, 1, NULL, 50, 4, '2025-09-04 21:00:00'),
  (343, 2, 1, NULL, 50, 5, '2025-09-04 17:00:00'),
  (344, 2, 2, NULL, 50, 6, '2025-09-04 18:00:00'),
  (345, 2, 3, NULL, 50, 7, '2025-09-04 19:00:00'),
  (346, 2, 3, NULL, 51, 1, '2025-09-07 18:00:00'),
  (347, 2, 4, NULL, 51, 2, '2025-09-07 19:00:00'),
  (348, 2, 2, NULL, 51, 3, '2025-09-07 20:00:00'),
  (349, 2, 1, NULL, 51, 4, '2025-09-07 21:00:00'),
  (350, 2, 1, NULL, 51, 5, '2025-09-07 17:00:00'),
  (351, 2, 3, NULL, 51, 6, '2025-09-07 18:00:00'),
  (352, 2, 1, NULL, 51, 7, '2025-09-07 19:00:00'),
  (353, 2, 3, NULL, 51, 8, '2025-09-07 20:00:00'),
  (354, 2, 5, NULL, NULL, NULL, '2025-09-11 18:00:00'),
  (355, 2, 1, NULL, NULL, NULL, '2025-09-11 19:00:00'),
  (356, 2, 1, NULL, NULL, NULL, '2025-09-11 20:00:00'),
  (357, 2, 3, NULL, NULL, NULL, '2025-09-11 21:00:00'),
  (358, 2, 3, NULL, NULL, NULL, '2025-09-11 17:00:00'),
  (359, 2, 2, NULL, NULL, NULL, '2025-09-11 18:00:00'),
  (360, 2, 2, NULL, 53, 1, '2025-09-14 18:00:00'),
  (361, 2, 1, NULL, 53, 2, '2025-09-14 19:00:00'),
  (362, 2, 3, NULL, 53, 3, '2025-09-14 20:00:00'),
  (363, 2, 2, NULL, 53, 4, '2025-09-14 21:00:00'),
  (364, 2, 2, NULL, 53, 5, '2025-09-14 17:00:00'),
  (365, 2, 4, NULL, 53, 6, '2025-09-14 18:00:00'),
  (366, 2, 2, NULL, 54, 1, '2025-09-18 18:00:00'),
  (367, 2, 2, NULL, 54, 2, '2025-09-18 19:00:00'),
  (368, 2, 1, NULL, 54, 3, '2025-09-18 20:00:00'),
  (369, 2, 1, NULL, 54, 4, '2025-09-18 21:00:00'),
  (370, 2, 4, NULL, 54, 5, '2025-09-18 17:00:00'),
  (371, 2, 1, NULL, 54, 6, '2025-09-18 18:00:00'),
  (372, 2, 1, NULL, 55, 1, '2025-09-21 18:00:00'),
  (373, 2, 2, NULL, 55, 2, '2025-09-21 19:00:00'),
  (374, 2, 2, NULL, 55, 3, '2025-09-21 20:00:00'),
  (375, 2, 1, NULL, 55, 4, '2025-09-21 21:00:00'),
  (376, 2, 1, NULL, 55, 5, '2025-09-21 17:00:00'),
  (377, 2, 2, NULL, 55, 6, '2025-09-21 18:00:00'),
  (378, 2, 3, NULL, 55, 7, '2025-09-21 19:00:00'),
  (379, 2, 4, NULL, 55, 8, '2025-09-21 20:00:00'),
  (380, 2, 1, NULL, 56, 1, '2025-09-25 18:00:00'),
  (381, 2, 2, NULL, 56, 2, '2025-09-25 19:00:00'),
  (382, 2, 1, NULL, 56, 3, '2025-09-25 20:00:00'),
  (383, 2, 5, NULL, 56, 4, '2025-09-25 21:00:00'),
  (384, 2, 2, NULL, 56, 5, '2025-09-25 17:00:00'),
  (385, 2, 3, NULL, 56, 6, '2025-09-25 18:00:00'),
  (386, 2, 3, NULL, 56, 7, '2025-09-25 19:00:00'),
  (387, 2, 1, NULL, 56, 8, '2025-09-25 20:00:00'),
  (388, 2, 3, NULL, 57, 1, '2025-09-28 18:00:00'),
  (389, 2, 1, NULL, 57, 2, '2025-09-28 19:00:00'),
  (390, 2, 2, NULL, 57, 3, '2025-09-28 20:00:00'),
  (391, 2, 4, NULL, 57, 4, '2025-09-28 21:00:00'),
  (392, 2, 1, NULL, 57, 5, '2025-09-28 17:00:00'),
  (393, 2, 2, NULL, 57, 6, '2025-09-28 18:00:00'),
  (394, 2, 1, NULL, 57, 7, '2025-09-28 19:00:00'),
  (395, 2, 3, NULL, 57, 8, '2025-09-28 20:00:00'),
  (396, 2, 1, NULL, 58, 1, '2025-10-02 18:00:00'),
  (397, 2, 2, NULL, 58, 2, '2025-10-02 19:00:00'),
  (398, 2, 5, NULL, 58, 3, '2025-10-02 20:00:00'),
  (399, 2, 4, NULL, 58, 4, '2025-10-02 21:00:00'),
  (400, 2, 1, NULL, 58, 5, '2025-10-02 17:00:00'),
  (401, 2, 5, NULL, 58, 6, '2025-10-02 18:00:00'),
  (402, 2, 1, NULL, NULL, NULL, '2025-10-05 18:00:00'),
  (403, 2, 4, NULL, NULL, NULL, '2025-10-05 19:00:00'),
  (404, 2, 1, NULL, NULL, NULL, '2025-10-05 20:00:00'),
  (405, 2, 2, NULL, NULL, NULL, '2025-10-05 21:00:00'),
  (406, 2, 3, NULL, NULL, NULL, '2025-10-05 17:00:00'),
  (407, 2, 1, NULL, NULL, NULL, '2025-10-05 18:00:00'),
  (408, 2, 4, NULL, NULL, NULL, '2025-10-05 19:00:00'),
  (409, 8, 1, NULL, 60, 1, '2025-10-09 18:00:00'),
  (410, 8, 3, NULL, 60, 2, '2025-10-09 19:00:00'),
  (411, 8, 1, NULL, 60, 3, '2025-10-09 20:00:00'),
  (412, 8, 2, NULL, 60, 4, '2025-10-09 21:00:00'),
  (413, 8, 2, NULL, 60, 5, '2025-10-09 17:00:00'),
  (414, 8, 3, NULL, 60, 6, '2025-10-09 18:00:00'),
  (415, 8, 1, NULL, 60, 7, '2025-10-09 19:00:00'),
  (416, 8, 2, NULL, 61, 1, '2025-10-12 18:00:00'),
  (417, 8, 3, NULL, 61, 2, '2025-10-12 19:00:00'),
  (418, 8, 2, NULL, 61, 3, '2025-10-12 20:00:00'),
  (419, 8, 2, NULL, 61, 4, '2025-10-12 21:00:00'),
  (420, 8, 1, NULL, 61, 5, '2025-10-12 17:00:00'),
  (421, 8, 4, NULL, 61, 6, '2025-10-12 18:00:00'),
  (422, 8, 2, NULL, 61, 7, '2025-10-12 19:00:00'),
  (423, 8, 1, NULL, 61, 8, '2025-10-12 20:00:00'),
  (424, 8, 2, NULL, 62, 1, '2025-10-16 18:00:00'),
  (425, 8, 1, NULL, 62, 2, '2025-10-16 19:00:00'),
  (426, 8, 1, NULL, 62, 3, '2025-10-16 20:00:00'),
  (427, 8, 1, NULL, 62, 4, '2025-10-16 21:00:00'),
  (428, 8, 3, NULL, 62, 5, '2025-10-16 17:00:00'),
  (429, 8, 3, NULL, 62, 6, '2025-10-16 18:00:00'),
  (430, 8, 3, NULL, 62, 7, '2025-10-16 19:00:00'),
  (431, 8, 5, NULL, 62, 8, '2025-10-16 20:00:00'),
  (432, 8, 2, NULL, 63, 1, '2025-10-19 18:00:00'),
  (433, 8, 2, NULL, 63, 2, '2025-10-19 19:00:00'),
  (434, 8, 1, NULL, 63, 3, '2025-10-19 20:00:00'),
  (435, 8, 1, NULL, 63, 4, '2025-10-19 21:00:00'),
  (436, 8, 2, NULL, 63, 5, '2025-10-19 17:00:00'),
  (437, 8, 3, NULL, 63, 6, '2025-10-19 18:00:00'),
  (438, 8, 1, NULL, 64, 1, '2025-10-23 18:00:00'),
  (439, 8, 1, NULL, 64, 2, '2025-10-23 19:00:00'),
  (440, 8, 3, NULL, 64, 3, '2025-10-23 20:00:00'),
  (441, 8, 1, NULL, 64, 4, '2025-10-23 21:00:00'),
  (442, 8, 2, NULL, 64, 5, '2025-10-23 17:00:00'),
  (443, 8, 1, NULL, 64, 6, '2025-10-23 18:00:00'),
  (444, 8, 3, NULL, 64, 7, '2025-10-23 19:00:00'),
  (445, 8, 1, NULL, 65, 1, '2025-10-26 18:00:00'),
  (446, 8, 2, NULL, 65, 2, '2025-10-26 19:00:00'),
  (447, 8, 1, NULL, 65, 3, '2025-10-26 20:00:00'),
  (448, 8, 1, NULL, 65, 4, '2025-10-26 21:00:00'),
  (449, 8, 2, NULL, 65, 5, '2025-10-26 17:00:00'),
  (450, 8, 1, NULL, 65, 6, '2025-10-26 18:00:00'),
  (451, 8, 1, NULL, 65, 7, '2025-10-26 19:00:00'),
  (452, 8, 3, NULL, NULL, NULL, '2025-10-30 18:00:00'),
  (453, 8, 2, NULL, NULL, NULL, '2025-10-30 19:00:00'),
  (454, 8, 1, NULL, NULL, NULL, '2025-10-30 20:00:00'),
  (455, 8, 3, NULL, NULL, NULL, '2025-10-30 21:00:00'),
  (456, 8, 3, NULL, NULL, NULL, '2025-10-30 17:00:00'),
  (457, 8, 3, NULL, NULL, NULL, '2025-10-30 18:00:00'),
  (458, 8, 3, NULL, 67, 1, '2025-11-02 18:00:00'),
  (459, 8, 2, NULL, 67, 2, '2025-11-02 19:00:00'),
  (460, 8, 1, NULL, 67, 3, '2025-11-02 20:00:00'),
  (461, 8, 1, NULL, 67, 4, '2025-11-02 21:00:00'),
  (462, 8, 3, NULL, 67, 5, '2025-11-02 17:00:00'),
  (463, 8, 2, NULL, 67, 6, '2025-11-02 18:00:00'),
  (464, 8, 1, NULL, 68, 1, '2025-11-06 18:00:00'),
  (465, 8, 4, NULL, 68, 2, '2025-11-06 19:00:00'),
  (466, 8, 5, NULL, 68, 3, '2025-11-06 20:00:00'),
  (467, 8, 2, NULL, 68, 4, '2025-11-06 21:00:00'),
  (468, 8, 1, NULL, 68, 5, '2025-11-06 17:00:00'),
  (469, 8, 2, NULL, 68, 6, '2025-11-06 18:00:00'),
  (470, 8, 1, NULL, 68, 7, '2025-11-06 19:00:00'),
  (471, 8, 1, NULL, 68, 8, '2025-11-06 20:00:00'),
  (472, 8, 3, NULL, 69, 1, '2025-11-09 18:00:00'),
  (473, 8, 3, NULL, 69, 2, '2025-11-09 19:00:00'),
  (474, 8, 2, NULL, 69, 3, '2025-11-09 20:00:00'),
  (475, 8, 2, NULL, 69, 4, '2025-11-09 21:00:00'),
  (476, 8, 3, NULL, 69, 5, '2025-11-09 17:00:00'),
  (477, 8, 2, NULL, 69, 6, '2025-11-09 18:00:00'),
  (478, 8, 1, NULL, 69, 7, '2025-11-09 19:00:00'),
  (479, 8, 1, NULL, 69, 8, '2025-11-09 20:00:00'),
  (480, 8, 3, NULL, 70, 1, '2025-11-13 18:00:00'),
  (481, 8, 4, NULL, 70, 2, '2025-11-13 19:00:00'),
  (482, 8, 2, NULL, 70, 3, '2025-11-13 20:00:00'),
  (483, 8, 4, NULL, 70, 4, '2025-11-13 21:00:00'),
  (484, 8, 2, NULL, 70, 5, '2025-11-13 17:00:00'),
  (485, 8, 4, NULL, 70, 6, '2025-11-13 18:00:00'),
  (486, 8, 1, NULL, 71, 1, '2025-11-16 18:00:00'),
  (487, 8, 1, NULL, 71, 2, '2025-11-16 19:00:00'),
  (488, 8, 4, NULL, 71, 3, '2025-11-16 20:00:00'),
  (489, 8, 3, NULL, 71, 4, '2025-11-16 21:00:00'),
  (490, 8, 4, NULL, 71, 5, '2025-11-16 17:00:00'),
  (491, 8, 2, NULL, 71, 6, '2025-11-16 18:00:00'),
  (492, 8, 1, NULL, 71, 7, '2025-11-16 19:00:00'),
  (493, 8, 1, NULL, 71, 8, '2025-11-16 20:00:00'),
  (494, 8, 1, NULL, 72, 1, '2025-11-20 18:00:00'),
  (495, 8, 2, NULL, 72, 2, '2025-11-20 19:00:00'),
  (496, 8, 3, NULL, 72, 3, '2025-11-20 20:00:00'),
  (497, 8, 1, NULL, 72, 4, '2025-11-20 21:00:00'),
  (498, 8, 1, NULL, 72, 5, '2025-11-20 17:00:00'),
  (499, 8, 2, NULL, 72, 6, '2025-11-20 18:00:00'),
  (500, 8, 3, NULL, 72, 7, '2025-11-20 19:00:00'),
  (501, 8, 2, NULL, 72, 8, '2025-11-20 20:00:00'),
  (502, 8, 2, NULL, NULL, NULL, '2025-11-23 18:00:00'),
  (503, 8, 1, NULL, NULL, NULL, '2025-11-23 19:00:00'),
  (504, 8, 3, NULL, NULL, NULL, '2025-11-23 20:00:00'),
  (505, 8, 2, NULL, NULL, NULL, '2025-11-23 21:00:00'),
  (506, 8, 3, NULL, NULL, NULL, '2025-11-23 17:00:00'),
  (507, 8, 3, NULL, NULL, NULL, '2025-11-23 18:00:00'),
  (508, 8, 3, NULL, 74, 1, '2025-11-27 18:00:00');

INSERT INTO matches
  (id, deck_version_id, archetype_id, opponent_note, event_id,
   round_no, played_at)
VALUES
  (509, 8, 3, NULL, 74, 2, '2025-11-27 19:00:00'),
  (510, 8, 3, NULL, 74, 3, '2025-11-27 20:00:00'),
  (511, 8, 4, NULL, 74, 4, '2025-11-27 21:00:00'),
  (512, 8, 5, NULL, 74, 5, '2025-11-27 17:00:00'),
  (513, 8, 5, NULL, 74, 6, '2025-11-27 18:00:00'),
  (514, 8, 3, NULL, 75, 1, '2025-11-30 18:00:00'),
  (515, 8, 1, NULL, 75, 2, '2025-11-30 19:00:00'),
  (516, 8, 1, NULL, 75, 3, '2025-11-30 20:00:00'),
  (517, 8, 4, NULL, 75, 4, '2025-11-30 21:00:00'),
  (518, 8, 3, NULL, 75, 5, '2025-11-30 17:00:00'),
  (519, 8, 1, NULL, 75, 6, '2025-11-30 18:00:00'),
  (520, 8, 2, NULL, 76, 1, '2025-12-04 18:00:00'),
  (521, 8, 1, NULL, 76, 2, '2025-12-04 19:00:00'),
  (522, 8, 2, NULL, 76, 3, '2025-12-04 20:00:00'),
  (523, 8, 2, NULL, 76, 4, '2025-12-04 21:00:00'),
  (524, 8, 5, NULL, 76, 5, '2025-12-04 17:00:00'),
  (525, 8, 3, NULL, 76, 6, '2025-12-04 18:00:00'),
  (526, 8, 3, NULL, 76, 7, '2025-12-04 19:00:00'),
  (527, 8, 1, NULL, 77, 1, '2025-12-07 18:00:00'),
  (528, 8, 2, NULL, 77, 2, '2025-12-07 19:00:00'),
  (529, 8, 4, NULL, 77, 3, '2025-12-07 20:00:00'),
  (530, 8, 3, NULL, 77, 4, '2025-12-07 21:00:00'),
  (531, 8, 3, NULL, 77, 5, '2025-12-07 17:00:00'),
  (532, 8, 2, NULL, 77, 6, '2025-12-07 18:00:00'),
  (533, 8, 3, NULL, 77, 7, '2025-12-07 19:00:00'),
  (534, 8, 3, NULL, 78, 1, '2025-12-11 18:00:00'),
  (535, 8, 1, NULL, 78, 2, '2025-12-11 19:00:00'),
  (536, 8, 4, NULL, 78, 3, '2025-12-11 20:00:00'),
  (537, 8, 2, NULL, 78, 4, '2025-12-11 21:00:00'),
  (538, 8, 3, NULL, 78, 5, '2025-12-11 17:00:00'),
  (539, 8, 1, NULL, 78, 6, '2025-12-11 18:00:00'),
  (540, 8, 2, NULL, 78, 7, '2025-12-11 19:00:00'),
  (541, 8, 2, NULL, 78, 8, '2025-12-11 20:00:00'),
  (542, 8, 1, NULL, 79, 1, '2025-12-14 18:00:00'),
  (543, 8, 3, NULL, 79, 2, '2025-12-14 19:00:00'),
  (544, 8, 3, NULL, 79, 3, '2025-12-14 20:00:00'),
  (545, 8, 3, NULL, 79, 4, '2025-12-14 21:00:00'),
  (546, 8, 2, NULL, 79, 5, '2025-12-14 17:00:00'),
  (547, 8, 3, NULL, 79, 6, '2025-12-14 18:00:00'),
  (548, 8, 3, NULL, 79, 7, '2025-12-14 19:00:00'),
  (549, 8, 3, NULL, 79, 8, '2025-12-14 20:00:00'),
  (550, 4, 2, NULL, NULL, NULL, '2025-12-18 18:00:00'),
  (551, 4, 1, NULL, NULL, NULL, '2025-12-18 19:00:00'),
  (552, 4, 2, NULL, NULL, NULL, '2025-12-18 20:00:00'),
  (553, 4, 2, NULL, NULL, NULL, '2025-12-18 21:00:00'),
  (554, 4, 3, NULL, NULL, NULL, '2025-12-18 17:00:00'),
  (555, 4, 1, NULL, NULL, NULL, '2025-12-18 18:00:00'),
  (556, 4, 5, NULL, NULL, NULL, '2025-12-18 19:00:00'),
  (557, 4, 2, NULL, NULL, NULL, '2025-12-18 20:00:00'),
  (558, 4, 1, NULL, 81, 1, '2025-12-21 18:00:00'),
  (559, 4, 5, NULL, 81, 2, '2025-12-21 19:00:00'),
  (560, 4, 2, NULL, 81, 3, '2025-12-21 20:00:00'),
  (561, 4, 2, NULL, 81, 4, '2025-12-21 21:00:00'),
  (562, 4, 3, NULL, 81, 5, '2025-12-21 17:00:00'),
  (563, 4, 2, NULL, 81, 6, '2025-12-21 18:00:00'),
  (564, 4, 2, NULL, 81, 7, '2025-12-21 19:00:00'),
  (565, 4, 1, NULL, 81, 8, '2025-12-21 20:00:00'),
  (566, 4, 5, NULL, 82, 1, '2025-12-25 18:00:00'),
  (567, 4, 2, NULL, 82, 2, '2025-12-25 19:00:00'),
  (568, 4, 2, NULL, 82, 3, '2025-12-25 20:00:00'),
  (569, 4, 2, NULL, 82, 4, '2025-12-25 21:00:00'),
  (570, 4, 3, NULL, 82, 5, '2025-12-25 17:00:00'),
  (571, 4, 1, NULL, 82, 6, '2025-12-25 18:00:00'),
  (572, 4, 1, NULL, 83, 1, '2025-12-28 18:00:00'),
  (573, 4, 1, NULL, 83, 2, '2025-12-28 19:00:00'),
  (574, 4, 1, NULL, 83, 3, '2025-12-28 20:00:00'),
  (575, 4, 2, NULL, 83, 4, '2025-12-28 21:00:00'),
  (576, 4, 1, NULL, 83, 5, '2025-12-28 17:00:00'),
  (577, 4, 1, NULL, 83, 6, '2025-12-28 18:00:00'),
  (578, 4, 2, NULL, 83, 7, '2025-12-28 19:00:00'),
  (579, 4, 2, NULL, 83, 8, '2025-12-28 20:00:00'),
  (580, 4, 3, NULL, 84, 1, '2026-01-01 18:00:00'),
  (581, 4, 3, NULL, 84, 2, '2026-01-01 19:00:00'),
  (582, 4, 2, NULL, 84, 3, '2026-01-01 20:00:00'),
  (583, 4, 2, NULL, 84, 4, '2026-01-01 21:00:00'),
  (584, 4, 1, NULL, 84, 5, '2026-01-01 17:00:00'),
  (585, 4, 1, NULL, 84, 6, '2026-01-01 18:00:00'),
  (586, 4, 3, NULL, 85, 1, '2026-01-04 18:00:00'),
  (587, 4, 4, NULL, 85, 2, '2026-01-04 19:00:00'),
  (588, 4, 3, NULL, 85, 3, '2026-01-04 20:00:00'),
  (589, 4, 3, NULL, 85, 4, '2026-01-04 21:00:00'),
  (590, 4, 2, NULL, 85, 5, '2026-01-04 17:00:00'),
  (591, 4, 1, NULL, 85, 6, '2026-01-04 18:00:00'),
  (592, 4, 3, NULL, 85, 7, '2026-01-04 19:00:00'),
  (593, 4, 1, NULL, 85, 8, '2026-01-04 20:00:00'),
  (594, 4, 1, NULL, 86, 1, '2026-01-08 18:00:00'),
  (595, 4, 3, NULL, 86, 2, '2026-01-08 19:00:00'),
  (596, 4, 2, NULL, 86, 3, '2026-01-08 20:00:00'),
  (597, 4, 3, NULL, 86, 4, '2026-01-08 21:00:00'),
  (598, 4, 1, NULL, 86, 5, '2026-01-08 17:00:00'),
  (599, 4, 1, NULL, 86, 6, '2026-01-08 18:00:00'),
  (600, 4, 2, NULL, 86, 7, '2026-01-08 19:00:00'),
  (601, 4, 4, NULL, 86, 8, '2026-01-08 20:00:00'),
  (602, 4, 1, NULL, NULL, NULL, '2026-01-11 18:00:00'),
  (603, 4, 1, NULL, NULL, NULL, '2026-01-11 19:00:00'),
  (604, 4, 1, NULL, NULL, NULL, '2026-01-11 20:00:00'),
  (605, 4, 1, NULL, NULL, NULL, '2026-01-11 21:00:00'),
  (606, 4, 2, NULL, NULL, NULL, '2026-01-11 17:00:00'),
  (607, 4, 3, NULL, NULL, NULL, '2026-01-11 18:00:00'),
  (608, 4, 4, NULL, NULL, NULL, '2026-01-11 19:00:00'),
  (609, 4, 1, NULL, 88, 1, '2026-01-15 18:00:00'),
  (610, 4, 3, NULL, 88, 2, '2026-01-15 19:00:00'),
  (611, 4, 1, NULL, 88, 3, '2026-01-15 20:00:00'),
  (612, 4, 3, NULL, 88, 4, '2026-01-15 21:00:00'),
  (613, 4, 1, NULL, 88, 5, '2026-01-15 17:00:00'),
  (614, 4, 3, NULL, 88, 6, '2026-01-15 18:00:00'),
  (615, 4, 1, NULL, 88, 7, '2026-01-15 19:00:00'),
  (616, 4, 2, NULL, 88, 8, '2026-01-15 20:00:00'),
  (617, 4, 2, NULL, 89, 1, '2026-01-18 18:00:00'),
  (618, 4, 2, NULL, 89, 2, '2026-01-18 19:00:00'),
  (619, 4, 1, NULL, 89, 3, '2026-01-18 20:00:00'),
  (620, 4, 2, NULL, 89, 4, '2026-01-18 21:00:00'),
  (621, 4, 4, NULL, 89, 5, '2026-01-18 17:00:00'),
  (622, 4, 4, NULL, 89, 6, '2026-01-18 18:00:00'),
  (623, 4, 2, NULL, 90, 1, '2026-01-22 18:00:00'),
  (624, 4, 1, NULL, 90, 2, '2026-01-22 19:00:00'),
  (625, 4, 3, NULL, 90, 3, '2026-01-22 20:00:00'),
  (626, 4, 3, NULL, 90, 4, '2026-01-22 21:00:00'),
  (627, 4, 3, NULL, 90, 5, '2026-01-22 17:00:00'),
  (628, 4, 3, NULL, 90, 6, '2026-01-22 18:00:00'),
  (629, 4, 1, NULL, 90, 7, '2026-01-22 19:00:00'),
  (630, 4, 2, NULL, 91, 1, '2026-01-25 18:00:00'),
  (631, 4, 2, NULL, 91, 2, '2026-01-25 19:00:00'),
  (632, 4, 4, NULL, 91, 3, '2026-01-25 20:00:00'),
  (633, 4, 1, NULL, 91, 4, '2026-01-25 21:00:00'),
  (634, 4, 3, NULL, 91, 5, '2026-01-25 17:00:00'),
  (635, 4, 1, NULL, 91, 6, '2026-01-25 18:00:00'),
  (636, 4, 3, NULL, 92, 1, '2026-01-29 18:00:00'),
  (637, 4, 3, NULL, 92, 2, '2026-01-29 19:00:00'),
  (638, 4, 1, NULL, 92, 3, '2026-01-29 20:00:00'),
  (639, 4, 3, NULL, 92, 4, '2026-01-29 21:00:00'),
  (640, 4, 3, NULL, 92, 5, '2026-01-29 17:00:00'),
  (641, 4, 2, NULL, 92, 6, '2026-01-29 18:00:00'),
  (642, 4, 1, NULL, 92, 7, '2026-01-29 19:00:00'),
  (643, 4, 3, NULL, 92, 8, '2026-01-29 20:00:00'),
  (644, 4, 1, NULL, 93, 1, '2026-02-01 18:00:00'),
  (645, 4, 1, NULL, 93, 2, '2026-02-01 19:00:00'),
  (646, 4, 3, NULL, 93, 3, '2026-02-01 20:00:00'),
  (647, 4, 1, NULL, 93, 4, '2026-02-01 21:00:00'),
  (648, 4, 1, NULL, 93, 5, '2026-02-01 17:00:00'),
  (649, 4, 4, NULL, 93, 6, '2026-02-01 18:00:00'),
  (650, 4, 1, NULL, NULL, NULL, '2026-02-05 18:00:00'),
  (651, 4, 2, NULL, NULL, NULL, '2026-02-05 19:00:00'),
  (652, 4, 3, NULL, NULL, NULL, '2026-02-05 20:00:00'),
  (653, 4, 2, NULL, NULL, NULL, '2026-02-05 21:00:00'),
  (654, 4, 3, NULL, NULL, NULL, '2026-02-05 17:00:00'),
  (655, 4, 1, NULL, NULL, NULL, '2026-02-05 18:00:00'),
  (656, 4, 2, NULL, NULL, NULL, '2026-02-05 19:00:00'),
  (657, 4, 4, NULL, 95, 1, '2026-02-08 18:00:00'),
  (658, 4, 3, NULL, 95, 2, '2026-02-08 19:00:00'),
  (659, 4, 1, NULL, 95, 3, '2026-02-08 20:00:00'),
  (660, 4, 3, NULL, 95, 4, '2026-02-08 21:00:00'),
  (661, 4, 2, NULL, 95, 5, '2026-02-08 17:00:00'),
  (662, 4, 2, NULL, 95, 6, '2026-02-08 18:00:00'),
  (663, 4, 1, NULL, 95, 7, '2026-02-08 19:00:00'),
  (664, 4, 1, NULL, 96, 1, '2026-02-12 18:00:00'),
  (665, 4, 3, NULL, 96, 2, '2026-02-12 19:00:00'),
  (666, 4, 3, NULL, 96, 3, '2026-02-12 20:00:00'),
  (667, 4, 2, NULL, 96, 4, '2026-02-12 21:00:00'),
  (668, 4, 2, NULL, 96, 5, '2026-02-12 17:00:00'),
  (669, 4, 3, NULL, 96, 6, '2026-02-12 18:00:00'),
  (670, 4, 3, NULL, 97, 1, '2026-02-15 18:00:00'),
  (671, 4, 1, NULL, 97, 2, '2026-02-15 19:00:00'),
  (672, 4, 1, NULL, 97, 3, '2026-02-15 20:00:00'),
  (673, 4, 1, NULL, 97, 4, '2026-02-15 21:00:00'),
  (674, 4, 2, NULL, 97, 5, '2026-02-15 17:00:00'),
  (675, 4, 1, NULL, 97, 6, '2026-02-15 18:00:00'),
  (676, 4, 2, NULL, 97, 7, '2026-02-15 19:00:00'),
  (677, 9, 3, NULL, 98, 1, '2026-02-19 18:00:00'),
  (678, 9, 3, NULL, 98, 2, '2026-02-19 19:00:00'),
  (679, 9, 4, NULL, 98, 3, '2026-02-19 20:00:00'),
  (680, 9, 2, NULL, 98, 4, '2026-02-19 21:00:00'),
  (681, 9, 1, NULL, 98, 5, '2026-02-19 17:00:00'),
  (682, 9, 1, NULL, 98, 6, '2026-02-19 18:00:00'),
  (683, 9, 3, NULL, 99, 1, '2026-02-22 18:00:00'),
  (684, 9, 3, NULL, 99, 2, '2026-02-22 19:00:00'),
  (685, 9, 4, NULL, 99, 3, '2026-02-22 20:00:00'),
  (686, 9, 1, NULL, 99, 4, '2026-02-22 21:00:00'),
  (687, 9, 1, NULL, 99, 5, '2026-02-22 17:00:00'),
  (688, 9, 2, NULL, 99, 6, '2026-02-22 18:00:00'),
  (689, 9, 1, NULL, 99, 7, '2026-02-22 19:00:00'),
  (690, 9, 2, NULL, 99, 8, '2026-02-22 20:00:00'),
  (691, 9, 1, NULL, 100, 1, '2026-02-26 18:00:00'),
  (692, 9, 1, NULL, 100, 2, '2026-02-26 19:00:00'),
  (693, 9, 1, NULL, 100, 3, '2026-02-26 20:00:00'),
  (694, 9, 2, NULL, 100, 4, '2026-02-26 21:00:00'),
  (695, 9, 1, NULL, 100, 5, '2026-02-26 17:00:00'),
  (696, 9, 3, NULL, 100, 6, '2026-02-26 18:00:00'),
  (697, 9, 3, NULL, NULL, NULL, '2026-03-01 18:00:00'),
  (698, 9, 3, NULL, NULL, NULL, '2026-03-01 19:00:00'),
  (699, 9, 2, NULL, NULL, NULL, '2026-03-01 20:00:00'),
  (700, 9, 3, NULL, NULL, NULL, '2026-03-01 21:00:00'),
  (701, 9, 1, NULL, NULL, NULL, '2026-03-01 17:00:00'),
  (702, 9, 2, NULL, NULL, NULL, '2026-03-01 18:00:00'),
  (703, 9, 2, NULL, 102, 1, '2026-03-05 18:00:00'),
  (704, 9, 4, NULL, 102, 2, '2026-03-05 19:00:00'),
  (705, 9, 2, NULL, 102, 3, '2026-03-05 20:00:00'),
  (706, 9, 1, NULL, 102, 4, '2026-03-05 21:00:00'),
  (707, 9, 1, NULL, 102, 5, '2026-03-05 17:00:00'),
  (708, 9, 3, NULL, 102, 6, '2026-03-05 18:00:00'),
  (709, 9, 1, NULL, 103, 1, '2026-03-08 18:00:00'),
  (710, 9, 3, NULL, 103, 2, '2026-03-08 19:00:00'),
  (711, 9, 1, NULL, 103, 3, '2026-03-08 20:00:00'),
  (712, 9, 2, NULL, 103, 4, '2026-03-08 21:00:00'),
  (713, 9, 3, NULL, 103, 5, '2026-03-08 17:00:00'),
  (714, 9, 3, NULL, 103, 6, '2026-03-08 18:00:00'),
  (715, 9, 1, NULL, 103, 7, '2026-03-08 19:00:00'),
  (716, 9, 1, NULL, 104, 1, '2026-03-12 18:00:00'),
  (717, 9, 2, NULL, 104, 2, '2026-03-12 19:00:00'),
  (718, 9, 3, NULL, 104, 3, '2026-03-12 20:00:00'),
  (719, 9, 1, NULL, 104, 4, '2026-03-12 21:00:00'),
  (720, 9, 5, NULL, 104, 5, '2026-03-12 17:00:00'),
  (721, 9, 2, NULL, 104, 6, '2026-03-12 18:00:00'),
  (722, 9, 3, NULL, 104, 7, '2026-03-12 19:00:00'),
  (723, 9, 3, NULL, 105, 1, '2026-03-15 18:00:00'),
  (724, 9, 1, NULL, 105, 2, '2026-03-15 19:00:00'),
  (725, 9, 3, NULL, 105, 3, '2026-03-15 20:00:00'),
  (726, 9, 1, NULL, 105, 4, '2026-03-15 21:00:00'),
  (727, 9, 1, NULL, 105, 5, '2026-03-15 17:00:00'),
  (728, 9, 3, NULL, 105, 6, '2026-03-15 18:00:00'),
  (729, 9, 5, NULL, 105, 7, '2026-03-15 19:00:00'),
  (730, 9, 2, NULL, 105, 8, '2026-03-15 20:00:00'),
  (731, 9, 1, NULL, 106, 1, '2026-03-19 18:00:00'),
  (732, 9, 4, NULL, 106, 2, '2026-03-19 19:00:00'),
  (733, 9, 2, NULL, 106, 3, '2026-03-19 20:00:00'),
  (734, 9, 4, NULL, 106, 4, '2026-03-19 21:00:00'),
  (735, 9, 1, NULL, 106, 5, '2026-03-19 17:00:00'),
  (736, 9, 1, NULL, 106, 6, '2026-03-19 18:00:00'),
  (737, 9, 2, NULL, 106, 7, '2026-03-19 19:00:00'),
  (738, 9, 3, NULL, 107, 1, '2026-03-22 18:00:00'),
  (739, 9, 3, NULL, 107, 2, '2026-03-22 19:00:00'),
  (740, 9, 1, NULL, 107, 3, '2026-03-22 20:00:00'),
  (741, 9, 1, NULL, 107, 4, '2026-03-22 21:00:00'),
  (742, 9, 1, NULL, 107, 5, '2026-03-22 17:00:00'),
  (743, 9, 2, NULL, 107, 6, '2026-03-22 18:00:00'),
  (744, 9, 2, NULL, NULL, NULL, '2026-03-26 18:00:00'),
  (745, 9, 2, NULL, NULL, NULL, '2026-03-26 19:00:00'),
  (746, 9, 2, NULL, NULL, NULL, '2026-03-26 20:00:00'),
  (747, 9, 3, NULL, NULL, NULL, '2026-03-26 21:00:00'),
  (748, 9, 3, NULL, NULL, NULL, '2026-03-26 17:00:00'),
  (749, 9, 3, NULL, NULL, NULL, '2026-03-26 18:00:00'),
  (750, 9, 4, NULL, 109, 1, '2026-03-29 18:00:00'),
  (751, 9, 1, NULL, 109, 2, '2026-03-29 19:00:00'),
  (752, 9, 3, NULL, 109, 3, '2026-03-29 20:00:00'),
  (753, 9, 2, NULL, 109, 4, '2026-03-29 21:00:00'),
  (754, 9, 2, NULL, 109, 5, '2026-03-29 17:00:00'),
  (755, 9, 3, NULL, 109, 6, '2026-03-29 18:00:00'),
  (756, 9, 1, NULL, 109, 7, '2026-03-29 19:00:00'),
  (757, 9, 1, NULL, 110, 1, '2026-04-02 18:00:00'),
  (758, 9, 1, NULL, 110, 2, '2026-04-02 19:00:00'),
  (759, 9, 2, NULL, 110, 3, '2026-04-02 20:00:00'),
  (760, 9, 3, NULL, 110, 4, '2026-04-02 21:00:00'),
  (761, 9, 5, NULL, 110, 5, '2026-04-02 17:00:00'),
  (762, 9, 3, NULL, 110, 6, '2026-04-02 18:00:00'),
  (763, 9, 1, NULL, 110, 7, '2026-04-02 19:00:00'),
  (764, 9, 4, NULL, 110, 8, '2026-04-02 20:00:00'),
  (765, 9, 1, NULL, 111, 1, '2026-04-05 18:00:00'),
  (766, 9, 3, NULL, 111, 2, '2026-04-05 19:00:00'),
  (767, 9, 1, NULL, 111, 3, '2026-04-05 20:00:00'),
  (768, 9, 1, NULL, 111, 4, '2026-04-05 21:00:00'),
  (769, 9, 1, NULL, 111, 5, '2026-04-05 17:00:00'),
  (770, 9, 1, NULL, 111, 6, '2026-04-05 18:00:00'),
  (771, 9, 3, NULL, 111, 7, '2026-04-05 19:00:00'),
  (772, 9, 2, NULL, 112, 1, '2026-04-09 18:00:00'),
  (773, 9, 1, NULL, 112, 2, '2026-04-09 19:00:00'),
  (774, 9, 1, NULL, 112, 3, '2026-04-09 20:00:00'),
  (775, 9, 3, NULL, 112, 4, '2026-04-09 21:00:00'),
  (776, 9, 2, NULL, 112, 5, '2026-04-09 17:00:00'),
  (777, 9, 2, NULL, 112, 6, '2026-04-09 18:00:00'),
  (778, 9, 4, NULL, 112, 7, '2026-04-09 19:00:00'),
  (779, 9, 2, NULL, 112, 8, '2026-04-09 20:00:00'),
  (780, 9, 3, NULL, 113, 1, '2026-04-12 18:00:00'),
  (781, 9, 1, NULL, 113, 2, '2026-04-12 19:00:00'),
  (782, 9, 3, NULL, 113, 3, '2026-04-12 20:00:00'),
  (783, 9, 3, NULL, 113, 4, '2026-04-12 21:00:00'),
  (784, 9, 4, NULL, 113, 5, '2026-04-12 17:00:00'),
  (785, 9, 2, NULL, 113, 6, '2026-04-12 18:00:00'),
  (786, 9, 1, NULL, 114, 1, '2026-04-16 18:00:00'),
  (787, 9, 4, NULL, 114, 2, '2026-04-16 19:00:00'),
  (788, 9, 1, NULL, 114, 3, '2026-04-16 20:00:00'),
  (789, 9, 2, NULL, 114, 4, '2026-04-16 21:00:00'),
  (790, 9, 3, NULL, 114, 5, '2026-04-16 17:00:00'),
  (791, 9, 1, NULL, 114, 6, '2026-04-16 18:00:00'),
  (792, 9, 1, NULL, 114, 7, '2026-04-16 19:00:00'),
  (793, 9, 3, NULL, 114, 8, '2026-04-16 20:00:00'),
  (794, 9, 3, NULL, NULL, NULL, '2026-04-19 18:00:00'),
  (795, 9, 1, NULL, NULL, NULL, '2026-04-19 19:00:00'),
  (796, 9, 2, NULL, NULL, NULL, '2026-04-19 20:00:00'),
  (797, 9, 3, NULL, NULL, NULL, '2026-04-19 21:00:00'),
  (798, 9, 2, NULL, NULL, NULL, '2026-04-19 17:00:00'),
  (799, 9, 2, NULL, NULL, NULL, '2026-04-19 18:00:00'),
  (800, 9, 1, NULL, 116, 1, '2026-04-23 18:00:00'),
  (801, 9, 1, NULL, 116, 2, '2026-04-23 19:00:00'),
  (802, 9, 1, NULL, 116, 3, '2026-04-23 20:00:00'),
  (803, 9, 1, NULL, 116, 4, '2026-04-23 21:00:00'),
  (804, 9, 2, NULL, 116, 5, '2026-04-23 17:00:00'),
  (805, 9, 2, NULL, 116, 6, '2026-04-23 18:00:00'),
  (806, 9, 4, NULL, 116, 7, '2026-04-23 19:00:00'),
  (807, 9, 1, NULL, 116, 8, '2026-04-23 20:00:00'),
  (808, 9, 5, NULL, 117, 1, '2026-04-26 18:00:00'),
  (809, 9, 5, NULL, 117, 2, '2026-04-26 19:00:00'),
  (810, 9, 2, NULL, 117, 3, '2026-04-26 20:00:00'),
  (811, 9, 4, NULL, 117, 4, '2026-04-26 21:00:00'),
  (812, 9, 2, NULL, 117, 5, '2026-04-26 17:00:00'),
  (813, 9, 1, NULL, 117, 6, '2026-04-26 18:00:00'),
  (814, 9, 1, NULL, 117, 7, '2026-04-26 19:00:00'),
  (815, 9, 4, NULL, 117, 8, '2026-04-26 20:00:00'),
  (816, 5, 2, NULL, 118, 1, '2026-04-30 18:00:00'),
  (817, 5, 1, NULL, 118, 2, '2026-04-30 19:00:00'),
  (818, 5, 4, NULL, 118, 3, '2026-04-30 20:00:00'),
  (819, 5, 2, NULL, 118, 4, '2026-04-30 21:00:00'),
  (820, 5, 1, NULL, 118, 5, '2026-04-30 17:00:00'),
  (821, 5, 3, NULL, 118, 6, '2026-04-30 18:00:00'),
  (822, 5, 1, NULL, 118, 7, '2026-04-30 19:00:00'),
  (823, 5, 2, NULL, 118, 8, '2026-04-30 20:00:00'),
  (824, 5, 1, NULL, 119, 1, '2026-05-03 18:00:00'),
  (825, 5, 3, NULL, 119, 2, '2026-05-03 19:00:00'),
  (826, 5, 1, NULL, 119, 3, '2026-05-03 20:00:00'),
  (827, 5, 4, NULL, 119, 4, '2026-05-03 21:00:00'),
  (828, 5, 3, NULL, 119, 5, '2026-05-03 17:00:00'),
  (829, 5, 1, NULL, 119, 6, '2026-05-03 18:00:00'),
  (830, 5, 2, NULL, 119, 7, '2026-05-03 19:00:00'),
  (831, 5, 3, NULL, 120, 1, '2026-05-07 18:00:00'),
  (832, 5, 1, NULL, 120, 2, '2026-05-07 19:00:00'),
  (833, 5, 1, NULL, 120, 3, '2026-05-07 20:00:00'),
  (834, 5, 1, NULL, 120, 4, '2026-05-07 21:00:00'),
  (835, 5, 1, NULL, 120, 5, '2026-05-07 17:00:00'),
  (836, 5, 3, NULL, 120, 6, '2026-05-07 18:00:00'),
  (837, 5, 4, NULL, 120, 7, '2026-05-07 19:00:00'),
  (838, 5, 5, NULL, 121, 1, '2026-05-10 18:00:00'),
  (839, 5, 1, NULL, 121, 2, '2026-05-10 19:00:00'),
  (840, 5, 2, NULL, 121, 3, '2026-05-10 20:00:00'),
  (841, 5, 1, NULL, 121, 4, '2026-05-10 21:00:00'),
  (842, 5, 1, NULL, 121, 5, '2026-05-10 17:00:00'),
  (843, 5, 3, NULL, 121, 6, '2026-05-10 18:00:00'),
  (844, 5, 5, NULL, NULL, NULL, '2026-05-14 18:00:00'),
  (845, 5, 2, NULL, NULL, NULL, '2026-05-14 19:00:00'),
  (846, 5, 2, NULL, NULL, NULL, '2026-05-14 20:00:00'),
  (847, 5, 4, NULL, NULL, NULL, '2026-05-14 21:00:00'),
  (848, 5, 5, NULL, NULL, NULL, '2026-05-14 17:00:00'),
  (849, 5, 2, NULL, NULL, NULL, '2026-05-14 18:00:00'),
  (850, 5, 3, NULL, NULL, NULL, '2026-05-14 19:00:00'),
  (851, 5, 4, NULL, 123, 1, '2026-05-17 18:00:00'),
  (852, 5, 2, NULL, 123, 2, '2026-05-17 19:00:00'),
  (853, 5, 4, NULL, 123, 3, '2026-05-17 20:00:00'),
  (854, 5, 5, NULL, 123, 4, '2026-05-17 21:00:00'),
  (855, 5, 3, NULL, 123, 5, '2026-05-17 17:00:00'),
  (856, 5, 2, NULL, 123, 6, '2026-05-17 18:00:00'),
  (857, 5, 2, NULL, 123, 7, '2026-05-17 19:00:00'),
  (858, 5, 2, NULL, 124, 1, '2026-05-21 18:00:00'),
  (859, 5, 1, NULL, 124, 2, '2026-05-21 19:00:00'),
  (860, 5, 4, NULL, 124, 3, '2026-05-21 20:00:00'),
  (861, 5, 5, NULL, 124, 4, '2026-05-21 21:00:00'),
  (862, 5, 1, NULL, 124, 5, '2026-05-21 17:00:00'),
  (863, 5, 1, NULL, 124, 6, '2026-05-21 18:00:00'),
  (864, 5, 3, NULL, 124, 7, '2026-05-21 19:00:00'),
  (865, 5, 1, NULL, 125, 1, '2026-05-24 18:00:00'),
  (866, 5, 2, NULL, 125, 2, '2026-05-24 19:00:00'),
  (867, 5, 2, NULL, 125, 3, '2026-05-24 20:00:00'),
  (868, 5, 2, NULL, 125, 4, '2026-05-24 21:00:00'),
  (869, 5, 4, NULL, 125, 5, '2026-05-24 17:00:00'),
  (870, 5, 1, NULL, 125, 6, '2026-05-24 18:00:00'),
  (871, 5, 2, NULL, 125, 7, '2026-05-24 19:00:00'),
  (872, 5, 2, NULL, 125, 8, '2026-05-24 20:00:00'),
  (873, 5, 2, NULL, 126, 1, '2026-05-28 18:00:00'),
  (874, 5, 1, NULL, 126, 2, '2026-05-28 19:00:00'),
  (875, 5, 1, NULL, 126, 3, '2026-05-28 20:00:00'),
  (876, 5, 3, NULL, 126, 4, '2026-05-28 21:00:00'),
  (877, 5, 2, NULL, 126, 5, '2026-05-28 17:00:00'),
  (878, 5, 4, NULL, 126, 6, '2026-05-28 18:00:00'),
  (879, 5, 1, NULL, 126, 7, '2026-05-28 19:00:00'),
  (880, 5, 2, NULL, 127, 1, '2026-05-31 18:00:00'),
  (881, 5, 1, NULL, 127, 2, '2026-05-31 19:00:00'),
  (882, 5, 5, NULL, 127, 3, '2026-05-31 20:00:00'),
  (883, 5, 4, NULL, 127, 4, '2026-05-31 21:00:00'),
  (884, 5, 2, NULL, 127, 5, '2026-05-31 17:00:00'),
  (885, 5, 5, NULL, 127, 6, '2026-05-31 18:00:00'),
  (886, 5, 1, NULL, 127, 7, '2026-05-31 19:00:00'),
  (887, 5, 1, NULL, 128, 1, '2026-06-04 18:00:00'),
  (888, 5, 1, NULL, 128, 2, '2026-06-04 19:00:00'),
  (889, 5, 2, NULL, 128, 3, '2026-06-04 20:00:00'),
  (890, 5, 4, NULL, 128, 4, '2026-06-04 21:00:00'),
  (891, 5, 4, NULL, 128, 5, '2026-06-04 17:00:00'),
  (892, 5, 4, NULL, 128, 6, '2026-06-04 18:00:00'),
  (893, 5, 2, NULL, 128, 7, '2026-06-04 19:00:00'),
  (894, 5, 3, NULL, 128, 8, '2026-06-04 20:00:00'),
  (895, 5, 1, NULL, NULL, NULL, '2026-06-07 18:00:00'),
  (896, 5, 3, NULL, NULL, NULL, '2026-06-07 19:00:00'),
  (897, 5, 2, NULL, NULL, NULL, '2026-06-07 20:00:00'),
  (898, 5, 2, NULL, NULL, NULL, '2026-06-07 21:00:00'),
  (899, 5, 2, NULL, NULL, NULL, '2026-06-07 17:00:00'),
  (900, 5, 1, NULL, NULL, NULL, '2026-06-07 18:00:00'),
  (901, 5, 1, NULL, 130, 1, '2026-06-11 18:00:00'),
  (902, 5, 1, NULL, 130, 2, '2026-06-11 19:00:00'),
  (903, 5, 1, NULL, 130, 3, '2026-06-11 20:00:00'),
  (904, 5, 1, NULL, 130, 4, '2026-06-11 21:00:00'),
  (905, 5, 1, NULL, 130, 5, '2026-06-11 17:00:00'),
  (906, 5, 2, NULL, 130, 6, '2026-06-11 18:00:00'),
  (907, 5, 1, NULL, 131, 1, '2026-06-14 18:00:00'),
  (908, 5, 4, NULL, 131, 2, '2026-06-14 19:00:00'),
  (909, 5, 2, NULL, 131, 3, '2026-06-14 20:00:00'),
  (910, 5, 1, NULL, 131, 4, '2026-06-14 21:00:00'),
  (911, 5, 1, NULL, 131, 5, '2026-06-14 17:00:00'),
  (912, 5, 1, NULL, 131, 6, '2026-06-14 18:00:00'),
  (913, 5, 4, NULL, 132, 1, '2026-06-18 18:00:00'),
  (914, 5, 3, NULL, 132, 2, '2026-06-18 19:00:00'),
  (915, 5, 2, NULL, 132, 3, '2026-06-18 20:00:00'),
  (916, 5, 4, NULL, 132, 4, '2026-06-18 21:00:00'),
  (917, 5, 3, NULL, 132, 5, '2026-06-18 17:00:00'),
  (918, 5, 4, NULL, 132, 6, '2026-06-18 18:00:00'),
  (919, 5, 4, NULL, 132, 7, '2026-06-18 19:00:00'),
  (920, 5, 4, NULL, 133, 1, '2026-06-21 18:00:00'),
  (921, 5, 3, NULL, 133, 2, '2026-06-21 19:00:00'),
  (922, 5, 1, NULL, 133, 3, '2026-06-21 20:00:00'),
  (923, 5, 2, NULL, 133, 4, '2026-06-21 21:00:00'),
  (924, 5, 2, NULL, 133, 5, '2026-06-21 17:00:00'),
  (925, 5, 3, NULL, 133, 6, '2026-06-21 18:00:00'),
  (926, 5, 5, NULL, 134, 1, '2026-06-25 18:00:00'),
  (927, 5, 2, NULL, 134, 2, '2026-06-25 19:00:00'),
  (928, 5, 2, NULL, 134, 3, '2026-06-25 20:00:00'),
  (929, 5, 4, NULL, 134, 4, '2026-06-25 21:00:00'),
  (930, 5, 2, NULL, 134, 5, '2026-06-25 17:00:00'),
  (931, 5, 3, NULL, 134, 6, '2026-06-25 18:00:00'),
  (932, 5, 1, NULL, 135, 1, '2026-06-28 18:00:00'),
  (933, 5, 3, NULL, 135, 2, '2026-06-28 19:00:00'),
  (934, 5, 2, NULL, 135, 3, '2026-06-28 20:00:00'),
  (935, 5, 1, NULL, 135, 4, '2026-06-28 21:00:00'),
  (936, 5, 1, NULL, 135, 5, '2026-06-28 17:00:00'),
  (937, 5, 3, NULL, 135, 6, '2026-06-28 18:00:00'),
  (938, 5, 1, NULL, 135, 7, '2026-06-28 19:00:00'),
  (939, 5, 4, NULL, NULL, NULL, '2026-07-02 18:00:00'),
  (940, 5, 3, NULL, NULL, NULL, '2026-07-02 19:00:00'),
  (941, 5, 5, NULL, NULL, NULL, '2026-07-02 20:00:00'),
  (942, 5, 2, NULL, NULL, NULL, '2026-07-02 21:00:00'),
  (943, 5, 5, NULL, NULL, NULL, '2026-07-02 17:00:00'),
  (944, 5, 1, NULL, NULL, NULL, '2026-07-02 18:00:00'),
  (945, 5, 4, NULL, NULL, NULL, '2026-07-02 19:00:00'),
  (946, 5, 1, NULL, NULL, NULL, '2026-07-02 20:00:00'),
  (947, 6, 4, NULL, 137, 1, '2026-07-05 18:00:00'),
  (948, 6, 3, NULL, 137, 2, '2026-07-05 19:00:00'),
  (949, 6, 3, NULL, 137, 3, '2026-07-05 20:00:00'),
  (950, 6, 1, NULL, 137, 4, '2026-07-05 21:00:00'),
  (951, 6, 1, NULL, 137, 5, '2026-07-05 17:00:00'),
  (952, 6, 2, NULL, 137, 6, '2026-07-05 18:00:00'),
  (953, 6, 1, NULL, 137, 7, '2026-07-05 19:00:00'),
  (954, 6, 1, NULL, 137, 8, '2026-07-05 20:00:00'),
  (955, 6, 4, NULL, 138, 1, '2026-07-09 18:00:00'),
  (956, 6, 1, NULL, 138, 2, '2026-07-09 19:00:00'),
  (957, 6, 4, NULL, 138, 3, '2026-07-09 20:00:00'),
  (958, 6, 4, NULL, 138, 4, '2026-07-09 21:00:00'),
  (959, 6, 2, NULL, 138, 5, '2026-07-09 17:00:00'),
  (960, 6, 2, NULL, 138, 6, '2026-07-09 18:00:00'),
  (961, 6, 1, NULL, 138, 7, '2026-07-09 19:00:00'),
  (962, 6, 1, NULL, 139, 1, '2026-07-12 18:00:00'),
  (963, 6, 1, NULL, 139, 2, '2026-07-12 19:00:00'),
  (964, 6, 3, NULL, 139, 3, '2026-07-12 20:00:00'),
  (965, 6, 3, NULL, 139, 4, '2026-07-12 21:00:00'),
  (966, 6, 2, NULL, 139, 5, '2026-07-12 17:00:00'),
  (967, 6, 2, NULL, 139, 6, '2026-07-12 18:00:00'),
  (968, 6, 1, NULL, 139, 7, '2026-07-12 19:00:00'),
  (969, 6, 1, NULL, 140, 1, '2026-07-16 18:00:00'),
  (970, 6, 1, NULL, 140, 2, '2026-07-16 19:00:00'),
  (971, 6, 1, NULL, 140, 3, '2026-07-16 20:00:00'),
  (972, 6, 3, NULL, 140, 4, '2026-07-16 21:00:00'),
  (973, 6, 1, NULL, 140, 5, '2026-07-16 17:00:00'),
  (974, 6, 1, NULL, 140, 6, '2026-07-16 18:00:00'),
  (975, 6, 3, NULL, 140, 7, '2026-07-16 19:00:00'),
  (976, 6, 3, NULL, 140, 8, '2026-07-16 20:00:00'),
  (977, 6, 3, NULL, 141, 1, '2026-07-19 18:00:00'),
  (978, 6, 1, NULL, 141, 2, '2026-07-19 19:00:00'),
  (979, 6, 3, NULL, 141, 3, '2026-07-19 20:00:00'),
  (980, 6, 1, NULL, 141, 4, '2026-07-19 21:00:00'),
  (981, 6, 5, NULL, 141, 5, '2026-07-19 17:00:00'),
  (982, 6, 2, NULL, 141, 6, '2026-07-19 18:00:00'),
  (983, 6, 2, NULL, 142, 1, '2026-07-23 18:00:00'),
  (984, 6, 4, NULL, 142, 2, '2026-07-23 19:00:00'),
  (985, 6, 4, NULL, 142, 3, '2026-07-23 20:00:00'),
  (986, 6, 2, NULL, 142, 4, '2026-07-23 21:00:00'),
  (987, 6, 1, NULL, 142, 5, '2026-07-23 17:00:00'),
  (988, 6, 2, NULL, 142, 6, '2026-07-23 18:00:00'),
  (989, 6, 5, NULL, NULL, NULL, '2026-07-26 18:00:00'),
  (990, 6, 2, NULL, NULL, NULL, '2026-07-26 19:00:00'),
  (991, 6, 3, NULL, NULL, NULL, '2026-07-26 20:00:00'),
  (992, 6, 3, NULL, NULL, NULL, '2026-07-26 21:00:00'),
  (993, 6, 5, NULL, NULL, NULL, '2026-07-26 17:00:00'),
  (994, 6, 3, NULL, NULL, NULL, '2026-07-26 18:00:00'),
  (995, 6, 1, NULL, NULL, NULL, '2026-07-26 19:00:00'),
  (996, 6, 1, NULL, NULL, NULL, '2026-07-26 20:00:00'),
  (997, 6, 2, NULL, 144, 1, '2026-07-30 18:00:00'),
  (998, 6, 2, NULL, 144, 2, '2026-07-30 19:00:00'),
  (999, 6, 4, NULL, 144, 3, '2026-07-30 20:00:00'),
  (1000, 6, 1, NULL, 144, 4, '2026-07-30 21:00:00'),
  (1001, 6, 3, NULL, 144, 5, '2026-07-30 17:00:00'),
  (1002, 6, 3, NULL, 144, 6, '2026-07-30 18:00:00'),
  (1003, 6, 3, NULL, 145, 1, '2026-08-02 18:00:00'),
  (1004, 6, 2, NULL, 145, 2, '2026-08-02 19:00:00'),
  (1005, 6, 3, NULL, 145, 3, '2026-08-02 20:00:00'),
  (1006, 6, 1, NULL, 145, 4, '2026-08-02 21:00:00'),
  (1007, 6, 2, NULL, 145, 5, '2026-08-02 17:00:00'),
  (1008, 6, 2, NULL, 145, 6, '2026-08-02 18:00:00');

INSERT INTO matches
  (id, deck_version_id, archetype_id, opponent_note, event_id,
   round_no, played_at)
VALUES
  (1009, 6, 1, NULL, 145, 7, '2026-08-02 19:00:00'),
  (1010, 6, 2, NULL, 145, 8, '2026-08-02 20:00:00'),
  (1011, 6, 3, NULL, 146, 1, '2026-08-06 18:00:00'),
  (1012, 6, 3, NULL, 146, 2, '2026-08-06 19:00:00'),
  (1013, 6, 2, NULL, 146, 3, '2026-08-06 20:00:00'),
  (1014, 6, 2, NULL, 146, 4, '2026-08-06 21:00:00'),
  (1015, 6, 2, NULL, 146, 5, '2026-08-06 17:00:00'),
  (1016, 6, 3, NULL, 146, 6, '2026-08-06 18:00:00'),
  (1017, 6, 4, NULL, 146, 7, '2026-08-06 19:00:00'),
  (1018, 6, 1, NULL, 147, 1, '2026-08-09 18:00:00'),
  (1019, 6, 4, NULL, 147, 2, '2026-08-09 19:00:00'),
  (1020, 6, 2, NULL, 147, 3, '2026-08-09 20:00:00'),
  (1021, 6, 3, NULL, 147, 4, '2026-08-09 21:00:00'),
  (1022, 6, 1, NULL, 147, 5, '2026-08-09 17:00:00'),
  (1023, 6, 2, NULL, 147, 6, '2026-08-09 18:00:00'),
  (1024, 6, 2, NULL, 147, 7, '2026-08-09 19:00:00'),
  (1025, 6, 2, NULL, 147, 8, '2026-08-09 20:00:00'),
  (1026, 6, 2, NULL, 148, 1, '2026-08-13 18:00:00'),
  (1027, 6, 2, NULL, 148, 2, '2026-08-13 19:00:00'),
  (1028, 6, 2, NULL, 148, 3, '2026-08-13 20:00:00'),
  (1029, 6, 3, NULL, 148, 4, '2026-08-13 21:00:00'),
  (1030, 6, 2, NULL, 148, 5, '2026-08-13 17:00:00'),
  (1031, 6, 1, NULL, 148, 6, '2026-08-13 18:00:00'),
  (1032, 6, 2, NULL, 149, 1, '2026-08-16 18:00:00'),
  (1033, 6, 3, NULL, 149, 2, '2026-08-16 19:00:00'),
  (1034, 6, 4, NULL, 149, 3, '2026-08-16 20:00:00'),
  (1035, 6, 2, NULL, 149, 4, '2026-08-16 21:00:00'),
  (1036, 6, 1, NULL, 149, 5, '2026-08-16 17:00:00'),
  (1037, 6, 4, NULL, 149, 6, '2026-08-16 18:00:00'),
  (1038, 6, 4, NULL, 149, 7, '2026-08-16 19:00:00'),
  (1039, 6, 4, NULL, 149, 8, '2026-08-16 20:00:00'),
  (1040, 6, 2, NULL, NULL, NULL, '2026-08-20 18:00:00'),
  (1041, 6, 1, NULL, NULL, NULL, '2026-08-20 19:00:00'),
  (1042, 6, 1, NULL, NULL, NULL, '2026-08-20 20:00:00'),
  (1043, 6, 1, NULL, NULL, NULL, '2026-08-20 21:00:00'),
  (1044, 6, 4, NULL, NULL, NULL, '2026-08-20 17:00:00'),
  (1045, 6, 5, NULL, NULL, NULL, '2026-08-20 18:00:00'),
  (1046, 6, 2, NULL, NULL, NULL, '2026-08-20 19:00:00'),
  (1047, 6, 1, NULL, 151, 1, '2026-08-23 18:00:00'),
  (1048, 6, 2, NULL, 151, 2, '2026-08-23 19:00:00'),
  (1049, 6, 1, NULL, 151, 3, '2026-08-23 20:00:00'),
  (1050, 6, 2, NULL, 151, 4, '2026-08-23 21:00:00'),
  (1051, 6, 5, NULL, 151, 5, '2026-08-23 17:00:00'),
  (1052, 6, 1, NULL, 151, 6, '2026-08-23 18:00:00'),
  (1053, 6, 2, NULL, 151, 7, '2026-08-23 19:00:00'),
  (1054, 6, 1, NULL, 152, 1, '2026-08-27 18:00:00'),
  (1055, 6, 1, NULL, 152, 2, '2026-08-27 19:00:00'),
  (1056, 6, 1, NULL, 152, 3, '2026-08-27 20:00:00'),
  (1057, 6, 4, NULL, 152, 4, '2026-08-27 21:00:00'),
  (1058, 6, 3, NULL, 152, 5, '2026-08-27 17:00:00'),
  (1059, 6, 3, NULL, 152, 6, '2026-08-27 18:00:00'),
  (1060, 6, 1, NULL, 153, 1, '2026-08-30 18:00:00'),
  (1061, 6, 3, NULL, 153, 2, '2026-08-30 19:00:00'),
  (1062, 6, 5, NULL, 153, 3, '2026-08-30 20:00:00'),
  (1063, 6, 4, NULL, 153, 4, '2026-08-30 21:00:00'),
  (1064, 6, 4, NULL, 153, 5, '2026-08-30 17:00:00'),
  (1065, 6, 1, NULL, 153, 6, '2026-08-30 18:00:00'),
  (1066, 6, 2, NULL, 153, 7, '2026-08-30 19:00:00'),
  (1067, 6, 1, NULL, 153, 8, '2026-08-30 20:00:00'),
  (1068, 6, 1, NULL, 154, 1, '2026-09-03 18:00:00'),
  (1069, 6, 4, NULL, 154, 2, '2026-09-03 19:00:00'),
  (1070, 6, 1, NULL, 154, 3, '2026-09-03 20:00:00'),
  (1071, 6, 3, NULL, 154, 4, '2026-09-03 21:00:00'),
  (1072, 6, 2, NULL, 154, 5, '2026-09-03 17:00:00'),
  (1073, 6, 1, NULL, 154, 6, '2026-09-03 18:00:00'),
  (1074, 6, 2, NULL, 155, 1, '2026-09-06 18:00:00'),
  (1075, 6, 1, NULL, 155, 2, '2026-09-06 19:00:00'),
  (1076, 6, 1, NULL, 155, 3, '2026-09-06 20:00:00'),
  (1077, 6, 1, NULL, 155, 4, '2026-09-06 21:00:00'),
  (1078, 6, 3, NULL, 155, 5, '2026-09-06 17:00:00'),
  (1079, 6, 1, NULL, 155, 6, '2026-09-06 18:00:00'),
  (1080, 6, 1, NULL, 155, 7, '2026-09-06 19:00:00'),
  (1081, 6, 2, NULL, 155, 8, '2026-09-06 20:00:00'),
  (1082, 7, 4, NULL, 156, 1, '2026-09-10 18:00:00'),
  (1083, 7, 3, NULL, 156, 2, '2026-09-10 19:00:00'),
  (1084, 7, 2, NULL, 156, 3, '2026-09-10 20:00:00'),
  (1085, 7, 2, NULL, 156, 4, '2026-09-10 21:00:00'),
  (1086, 7, 5, NULL, 156, 5, '2026-09-10 17:00:00'),
  (1087, 7, 1, NULL, 156, 6, '2026-09-10 18:00:00'),
  (1088, 7, 3, NULL, 156, 7, '2026-09-10 19:00:00'),
  (1089, 7, 2, NULL, NULL, NULL, '2026-09-13 18:00:00'),
  (1090, 7, 4, NULL, NULL, NULL, '2026-09-13 19:00:00'),
  (1091, 7, 4, NULL, NULL, NULL, '2026-09-13 20:00:00'),
  (1092, 7, 2, NULL, NULL, NULL, '2026-09-13 21:00:00'),
  (1093, 7, 3, NULL, NULL, NULL, '2026-09-13 17:00:00'),
  (1094, 7, 1, NULL, NULL, NULL, '2026-09-13 18:00:00'),
  (1095, 7, 1, NULL, 158, 1, '2026-09-17 18:00:00'),
  (1096, 7, 3, NULL, 158, 2, '2026-09-17 19:00:00'),
  (1097, 7, 3, NULL, 158, 3, '2026-09-17 20:00:00'),
  (1098, 7, 4, NULL, 158, 4, '2026-09-17 21:00:00'),
  (1099, 7, 1, NULL, 158, 5, '2026-09-17 17:00:00'),
  (1100, 7, 1, NULL, 158, 6, '2026-09-17 18:00:00'),
  (1101, 7, 1, NULL, 158, 7, '2026-09-17 19:00:00'),
  (1102, 7, 2, NULL, 159, 1, '2026-09-20 18:00:00'),
  (1103, 7, 4, NULL, 159, 2, '2026-09-20 19:00:00'),
  (1104, 7, 3, NULL, 159, 3, '2026-09-20 20:00:00'),
  (1105, 7, 5, NULL, 159, 4, '2026-09-20 21:00:00'),
  (1106, 7, 1, NULL, 159, 5, '2026-09-20 17:00:00'),
  (1107, 7, 1, NULL, 159, 6, '2026-09-20 18:00:00'),
  (1108, 7, 2, NULL, 159, 7, '2026-09-20 19:00:00'),
  (1109, 7, 1, NULL, 160, 1, '2026-09-24 18:00:00'),
  (1110, 7, 2, NULL, 160, 2, '2026-09-24 19:00:00'),
  (1111, 7, 1, NULL, 160, 3, '2026-09-24 20:00:00'),
  (1112, 7, 1, NULL, 160, 4, '2026-09-24 21:00:00'),
  (1113, 7, 2, NULL, 160, 5, '2026-09-24 17:00:00'),
  (1114, 7, 1, NULL, 160, 6, '2026-09-24 18:00:00'),
  (1115, 7, 3, NULL, 160, 7, '2026-09-24 19:00:00'),
  (1116, 7, 3, NULL, 160, 8, '2026-09-24 20:00:00'),
  (1117, 7, 2, NULL, 161, 1, '2026-09-27 18:00:00'),
  (1118, 7, 3, NULL, 161, 2, '2026-09-27 19:00:00'),
  (1119, 7, 2, NULL, 161, 3, '2026-09-27 20:00:00'),
  (1120, 7, 1, NULL, 161, 4, '2026-09-27 21:00:00'),
  (1121, 7, 1, NULL, 161, 5, '2026-09-27 17:00:00'),
  (1122, 7, 1, NULL, 161, 6, '2026-09-27 18:00:00'),
  (1123, 7, 1, NULL, 161, 7, '2026-09-27 19:00:00'),
  (1124, 7, 1, NULL, 162, 1, '2026-10-01 18:00:00'),
  (1125, 7, 2, NULL, 162, 2, '2026-10-01 19:00:00'),
  (1126, 7, 1, NULL, 162, 3, '2026-10-01 20:00:00'),
  (1127, 7, 2, NULL, 162, 4, '2026-10-01 21:00:00'),
  (1128, 7, 2, NULL, 162, 5, '2026-10-01 17:00:00'),
  (1129, 7, 2, NULL, 162, 6, '2026-10-01 18:00:00'),
  (1130, 7, 2, NULL, 162, 7, '2026-10-01 19:00:00'),
  (1131, 7, 1, NULL, 162, 8, '2026-10-01 20:00:00'),
  (1132, 7, 3, NULL, 163, 1, '2026-10-04 18:00:00'),
  (1133, 7, 4, NULL, 163, 2, '2026-10-04 19:00:00'),
  (1134, 7, 1, NULL, 163, 3, '2026-10-04 20:00:00'),
  (1135, 7, 1, NULL, 163, 4, '2026-10-04 21:00:00'),
  (1136, 7, 2, NULL, 163, 5, '2026-10-04 17:00:00'),
  (1137, 7, 1, NULL, 163, 6, '2026-10-04 18:00:00'),
  (1138, 7, 1, NULL, 163, 7, '2026-10-04 19:00:00'),
  (1139, 7, 3, NULL, NULL, NULL, '2026-10-08 18:00:00'),
  (1140, 7, 2, NULL, NULL, NULL, '2026-10-08 19:00:00'),
  (1141, 7, 1, NULL, NULL, NULL, '2026-10-08 20:00:00'),
  (1142, 7, 2, NULL, NULL, NULL, '2026-10-08 21:00:00'),
  (1143, 7, 3, NULL, NULL, NULL, '2026-10-08 17:00:00'),
  (1144, 7, 3, NULL, NULL, NULL, '2026-10-08 18:00:00'),
  (1145, 7, 3, NULL, NULL, NULL, '2026-10-08 19:00:00'),
  (1146, 7, 3, NULL, NULL, NULL, '2026-10-08 20:00:00'),
  (1147, 7, 1, NULL, 165, 1, '2026-10-11 18:00:00'),
  (1148, 7, 3, NULL, 165, 2, '2026-10-11 19:00:00'),
  (1149, 7, 2, NULL, 165, 3, '2026-10-11 20:00:00'),
  (1150, 7, 2, NULL, 165, 4, '2026-10-11 21:00:00'),
  (1151, 7, 2, NULL, 165, 5, '2026-10-11 17:00:00'),
  (1152, 7, 2, NULL, 165, 6, '2026-10-11 18:00:00'),
  (1153, 7, 2, NULL, 166, 1, '2026-10-15 18:00:00'),
  (1154, 7, 1, NULL, 166, 2, '2026-10-15 19:00:00'),
  (1155, 7, 2, NULL, 166, 3, '2026-10-15 20:00:00'),
  (1156, 7, 4, NULL, 166, 4, '2026-10-15 21:00:00'),
  (1157, 7, 1, NULL, 166, 5, '2026-10-15 17:00:00'),
  (1158, 7, 3, NULL, 166, 6, '2026-10-15 18:00:00'),
  (1159, 7, 1, NULL, 166, 7, '2026-10-15 19:00:00'),
  (1160, 7, 3, NULL, 166, 8, '2026-10-15 20:00:00'),
  (1161, 7, 2, NULL, 167, 1, '2026-10-18 18:00:00'),
  (1162, 7, 1, NULL, 167, 2, '2026-10-18 19:00:00'),
  (1163, 7, 2, NULL, 167, 3, '2026-10-18 20:00:00'),
  (1164, 7, 3, NULL, 167, 4, '2026-10-18 21:00:00'),
  (1165, 7, 2, NULL, 167, 5, '2026-10-18 17:00:00'),
  (1166, 7, 1, NULL, 167, 6, '2026-10-18 18:00:00'),
  (1167, 7, 1, NULL, 168, 1, '2026-10-22 18:00:00'),
  (1168, 7, 1, NULL, 168, 2, '2026-10-22 19:00:00'),
  (1169, 7, 1, NULL, 168, 3, '2026-10-22 20:00:00'),
  (1170, 7, 1, NULL, 168, 4, '2026-10-22 21:00:00'),
  (1171, 7, 1, NULL, 168, 5, '2026-10-22 17:00:00'),
  (1172, 7, 1, NULL, 168, 6, '2026-10-22 18:00:00'),
  (1173, 7, 1, NULL, 169, 1, '2026-10-25 18:00:00'),
  (1174, 7, 4, NULL, 169, 2, '2026-10-25 19:00:00'),
  (1175, 7, 4, NULL, 169, 3, '2026-10-25 20:00:00'),
  (1176, 7, 3, NULL, 169, 4, '2026-10-25 21:00:00'),
  (1177, 7, 1, NULL, 169, 5, '2026-10-25 17:00:00'),
  (1178, 7, 2, NULL, 169, 6, '2026-10-25 18:00:00'),
  (1179, 7, 4, NULL, 169, 7, '2026-10-25 19:00:00'),
  (1180, 7, 4, NULL, 169, 8, '2026-10-25 20:00:00'),
  (1181, 7, 1, NULL, 170, 1, '2026-10-29 18:00:00'),
  (1182, 7, 1, NULL, 170, 2, '2026-10-29 19:00:00'),
  (1183, 7, 1, NULL, 170, 3, '2026-10-29 20:00:00'),
  (1184, 7, 4, NULL, 170, 4, '2026-10-29 21:00:00'),
  (1185, 7, 2, NULL, 170, 5, '2026-10-29 17:00:00'),
  (1186, 7, 2, NULL, 170, 6, '2026-10-29 18:00:00'),
  (1187, 7, 1, NULL, 170, 7, '2026-10-29 19:00:00'),
  (1188, 7, 1, NULL, NULL, NULL, '2026-11-01 18:00:00'),
  (1189, 7, 2, NULL, NULL, NULL, '2026-11-01 19:00:00'),
  (1190, 7, 2, NULL, NULL, NULL, '2026-11-01 20:00:00'),
  (1191, 7, 2, NULL, NULL, NULL, '2026-11-01 21:00:00'),
  (1192, 7, 3, NULL, NULL, NULL, '2026-11-01 17:00:00'),
  (1193, 7, 2, NULL, NULL, NULL, '2026-11-01 18:00:00'),
  (1194, 7, 1, NULL, NULL, NULL, '2026-11-01 19:00:00'),
  (1195, 7, 2, NULL, 172, 1, '2026-11-05 18:00:00'),
  (1196, 7, 3, NULL, 172, 2, '2026-11-05 19:00:00'),
  (1197, 7, 4, NULL, 172, 3, '2026-11-05 20:00:00'),
  (1198, 7, 3, NULL, 172, 4, '2026-11-05 21:00:00'),
  (1199, 7, 3, NULL, 172, 5, '2026-11-05 17:00:00'),
  (1200, 7, 3, NULL, 172, 6, '2026-11-05 18:00:00'),
  (1201, 7, 1, NULL, 172, 7, '2026-11-05 19:00:00'),
  (1202, 7, 1, NULL, 172, 8, '2026-11-05 20:00:00'),
  (1203, 7, 2, NULL, 173, 1, '2026-11-08 18:00:00'),
  (1204, 7, 3, NULL, 173, 2, '2026-11-08 19:00:00'),
  (1205, 7, 5, NULL, 173, 3, '2026-11-08 20:00:00'),
  (1206, 7, 3, NULL, 173, 4, '2026-11-08 21:00:00'),
  (1207, 7, 1, NULL, 173, 5, '2026-11-08 17:00:00'),
  (1208, 7, 5, NULL, 173, 6, '2026-11-08 18:00:00');

-- --- Games ------------------------------------------------------------
INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (20, 9, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (21, 9, 2, FALSE, 'WIN', 8, 0, 'SCORED', 1),
  (22, 10, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (23, 10, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (24, 11, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (25, 11, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (26, 11, 3, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (27, 12, 1, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (28, 12, 2, TRUE, 'LOSS', 3, 3, 'CONCESSION', 1),
  (29, 13, 1, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (30, 13, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (31, 14, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 5),
  (32, 14, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (33, 15, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (34, 15, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (35, 16, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (36, 16, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (37, 16, 3, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (38, 17, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (39, 17, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (40, 17, 3, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (41, 18, 1, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (42, 18, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (43, 19, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (44, 19, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (45, 20, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (46, 20, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (47, 20, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (48, 21, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (49, 21, 2, TRUE, 'LOSS', 7, 6, 'TIME', 4),
  (50, 22, 1, TRUE, 'LOSS', 1, 3, 'CONCESSION', 3),
  (51, 22, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (52, 23, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (53, 23, 2, FALSE, 'WIN', 1, 6, 'TIME', 5),
  (54, 24, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (55, 24, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (56, 24, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 1),
  (57, 25, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (58, 25, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (59, 26, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (60, 26, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (61, 26, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (62, 27, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (63, 27, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (64, 27, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (65, 28, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (66, 28, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (67, 28, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (68, 29, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (69, 29, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (70, 29, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (71, 30, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (72, 30, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (73, 30, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (74, 31, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (75, 31, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (76, 32, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (77, 32, 2, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (78, 32, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (79, 33, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (80, 33, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (81, 33, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (82, 34, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (83, 34, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (84, 34, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (85, 35, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (86, 35, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (87, 36, 1, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (88, 36, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (89, 36, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (90, 37, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (91, 37, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (92, 38, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (93, 38, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (94, 38, 3, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (95, 39, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (96, 39, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (97, 39, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (98, 40, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (99, 40, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (100, 40, 3, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (101, 41, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (102, 41, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (103, 42, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (104, 42, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 5),
  (105, 43, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (106, 43, 2, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (107, 43, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (108, 44, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (109, 44, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (110, 45, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (111, 45, 2, FALSE, 'WIN', 8, 1, 'SCORED', 1),
  (112, 46, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (113, 46, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (114, 46, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (115, 47, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (116, 47, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (117, 48, 1, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (118, 48, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (119, 48, 3, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (120, 49, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (121, 49, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (122, 49, 3, TRUE, 'WIN', 1, 0, 'TIME', 4),
  (123, 50, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (124, 50, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (125, 50, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (126, 51, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (127, 51, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (128, 51, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (129, 52, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (130, 52, 2, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (131, 52, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (132, 53, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 5),
  (133, 53, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (134, 53, 3, TRUE, 'LOSS', 5, 5, 'CONCESSION', 1),
  (135, 54, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (136, 54, 2, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (137, 55, 1, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (138, 55, 2, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (139, 55, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (140, 56, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 5),
  (141, 56, 2, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (142, 56, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (143, 57, 1, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (144, 57, 2, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (145, 57, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (146, 58, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (147, 58, 2, FALSE, 'WIN', 2, 1, 'TIME', 2),
  (148, 59, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (149, 59, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (150, 60, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (151, 60, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (152, 60, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (153, 61, 1, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (154, 61, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (155, 61, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (156, 62, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (157, 62, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (158, 63, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (159, 63, 2, TRUE, 'WIN', 2, 1, 'CONCESSION', 2),
  (160, 63, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (161, 64, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (162, 64, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (163, 64, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (164, 65, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (165, 65, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (166, 65, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (167, 66, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (168, 66, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (169, 67, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (170, 67, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (171, 68, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (172, 68, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (173, 68, 3, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (174, 69, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (175, 69, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (176, 69, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (177, 70, 1, TRUE, 'LOSS', 7, 5, 'TIME', 3),
  (178, 70, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (179, 70, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (180, 71, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (181, 71, 2, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (182, 72, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (183, 72, 2, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (184, 72, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (185, 73, 1, FALSE, 'LOSS', 4, 3, 'TIME', 4),
  (186, 73, 2, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (187, 73, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (188, 74, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (189, 74, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (190, 74, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (191, 75, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (192, 75, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (193, 75, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (194, 76, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (195, 76, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (196, 77, 1, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (197, 77, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (198, 77, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (199, 78, 1, TRUE, 'WIN', 7, 0, 'TIME', 5),
  (200, 78, 2, FALSE, 'WIN', 4, 5, 'CONCESSION', 3),
  (201, 79, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (202, 79, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (203, 79, 3, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (204, 80, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (205, 80, 2, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (206, 81, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (207, 81, 2, FALSE, 'WIN', 2, 3, 'CONCESSION', 3),
  (208, 82, 1, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (209, 82, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (210, 82, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (211, 83, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (212, 83, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (213, 83, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (214, 84, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (215, 84, 2, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (216, 85, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (217, 85, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (218, 85, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (219, 86, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 5),
  (220, 86, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (221, 87, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (222, 87, 2, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (223, 88, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (224, 88, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (225, 88, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (226, 89, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (227, 89, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (228, 90, 1, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (229, 90, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (230, 90, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (231, 91, 1, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (232, 91, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (233, 91, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (234, 92, 1, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (235, 92, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (236, 92, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (237, 93, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (238, 93, 2, FALSE, 'LOSS', 4, 4, 'TIME', NULL),
  (239, 93, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (240, 94, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (241, 94, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (242, 95, 1, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (243, 95, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 5),
  (244, 95, 3, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (245, 96, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (246, 96, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (247, 96, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (248, 97, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (249, 97, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (250, 97, 3, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (251, 98, 1, FALSE, 'LOSS', 0, 5, 'CONCESSION', 2),
  (252, 98, 2, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (253, 99, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (254, 99, 2, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (255, 99, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (256, 100, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (257, 100, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (258, 101, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (259, 101, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (260, 102, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (261, 102, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 5),
  (262, 102, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (263, 103, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (264, 103, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (265, 103, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (266, 104, 1, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (267, 104, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (268, 104, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (269, 105, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (270, 105, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (271, 106, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (272, 106, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (273, 107, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (274, 107, 2, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (275, 107, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (276, 108, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (277, 108, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (278, 109, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (279, 109, 2, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (280, 110, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (281, 110, 2, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (282, 110, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (283, 111, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (284, 111, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (285, 112, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (286, 112, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (287, 112, 3, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (288, 113, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (289, 113, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (290, 113, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (291, 114, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (292, 114, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (293, 115, 1, TRUE, 'WIN', 8, 7, 'SCORED', 1),
  (294, 115, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (295, 116, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 1),
  (296, 116, 2, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (297, 116, 3, TRUE, 'WIN', 8, 4, 'SCORED', 1),
  (298, 117, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (299, 117, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (300, 117, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (301, 118, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (302, 118, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (303, 118, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (304, 119, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (305, 119, 2, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (306, 120, 1, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (307, 120, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (308, 120, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 5),
  (309, 121, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (310, 121, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (311, 121, 3, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (312, 122, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (313, 122, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (314, 122, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (315, 123, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (316, 123, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (317, 123, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (318, 124, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (319, 124, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 5),
  (320, 125, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (321, 125, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (322, 125, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (323, 126, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 1),
  (324, 126, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (325, 126, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (326, 127, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 1),
  (327, 127, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (328, 127, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (329, 128, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (330, 128, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (331, 128, 3, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (332, 129, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (333, 129, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (334, 129, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (335, 130, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (336, 130, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (337, 131, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (338, 131, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (339, 132, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (340, 132, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (341, 133, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (342, 133, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (343, 133, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (344, 134, 1, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (345, 134, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (346, 135, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (347, 135, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (348, 135, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (349, 136, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (350, 136, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (351, 136, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (352, 137, 1, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (353, 137, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (354, 137, 3, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (355, 138, 1, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (356, 138, 2, FALSE, 'LOSS', 0, 6, 'TIME', NULL),
  (357, 138, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (358, 139, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (359, 139, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (360, 139, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (361, 140, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (362, 140, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (363, 141, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (364, 141, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (365, 141, 3, TRUE, 'WIN', 7, 4, 'CONCESSION', 1),
  (366, 142, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (367, 142, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (368, 142, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (369, 143, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (370, 143, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (371, 144, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (372, 144, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (373, 145, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (374, 145, 2, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (375, 145, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (376, 146, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (377, 146, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (378, 147, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (379, 147, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (380, 148, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (381, 148, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (382, 148, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (383, 149, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 1),
  (384, 149, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (385, 149, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (386, 150, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (387, 150, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (388, 151, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (389, 151, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (390, 152, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (391, 152, 2, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (392, 153, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (393, 153, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (394, 154, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (395, 154, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 1),
  (396, 155, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (397, 155, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (398, 155, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (399, 156, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (400, 156, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (401, 157, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (402, 157, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (403, 158, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (404, 158, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (405, 159, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (406, 159, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (407, 160, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (408, 160, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (409, 161, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (410, 161, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (411, 161, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (412, 162, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (413, 162, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (414, 163, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (415, 163, 2, FALSE, 'WIN', 8, 4, 'SCORED', 5),
  (416, 164, 1, FALSE, 'LOSS', 2, 5, 'TIME', NULL),
  (417, 164, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (418, 165, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (419, 165, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 5),
  (420, 165, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (421, 166, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (422, 166, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (423, 167, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (424, 167, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (425, 168, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (426, 168, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (427, 168, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (428, 169, 1, FALSE, 'WIN', 3, 1, 'TIME', 4),
  (429, 169, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (430, 169, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (431, 170, 1, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (432, 170, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (433, 171, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (434, 171, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (435, 171, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (436, 172, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (437, 172, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (438, 172, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (439, 173, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 1),
  (440, 173, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (441, 174, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (442, 174, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (443, 175, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (444, 175, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (445, 175, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (446, 176, 1, TRUE, 'WIN', 8, 7, 'SCORED', 1),
  (447, 176, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (448, 176, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 5),
  (449, 177, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (450, 177, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (451, 177, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (452, 178, 1, FALSE, 'LOSS', 5, 2, 'CONCESSION', NULL),
  (453, 178, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (454, 178, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (455, 179, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (456, 179, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (457, 179, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (458, 180, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (459, 180, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (460, 181, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (461, 181, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (462, 181, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (463, 182, 1, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (464, 182, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (465, 183, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (466, 183, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (467, 183, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (468, 184, 1, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (469, 184, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (470, 184, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (471, 185, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (472, 185, 2, FALSE, 'WIN', 3, 0, 'TIME', 1),
  (473, 186, 1, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (474, 186, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (475, 186, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (476, 187, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (477, 187, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (478, 188, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (479, 188, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (480, 188, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (481, 189, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (482, 189, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (483, 190, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (484, 190, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (485, 190, 3, TRUE, 'LOSS', 2, 5, 'TIME', 1),
  (486, 191, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (487, 191, 2, TRUE, 'LOSS', 7, 7, 'CONCESSION', 1),
  (488, 192, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (489, 192, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (490, 192, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (491, 193, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (492, 193, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (493, 194, 1, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (494, 194, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (495, 194, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (496, 195, 1, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (497, 195, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (498, 196, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (499, 196, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (500, 196, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (501, 197, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (502, 197, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (503, 197, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (504, 198, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (505, 198, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (506, 199, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (507, 199, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (508, 199, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (509, 200, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (510, 200, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (511, 201, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (512, 201, 2, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (513, 202, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (514, 202, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (515, 203, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (516, 203, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (517, 204, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (518, 204, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (519, 205, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (520, 205, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (521, 206, 1, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (522, 206, 2, FALSE, 'LOSS', 4, 6, 'TIME', 1),
  (523, 206, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 5),
  (524, 207, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (525, 207, 2, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (526, 207, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (527, 208, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (528, 208, 2, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (529, 208, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (530, 209, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (531, 209, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (532, 209, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (533, 210, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (534, 210, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (535, 211, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (536, 211, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (537, 212, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (538, 212, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (539, 212, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 5),
  (540, 213, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 5),
  (541, 213, 2, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (542, 213, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (543, 214, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (544, 214, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (545, 214, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (546, 215, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (547, 215, 2, TRUE, 'WIN', 1, 2, 'CONCESSION', 5),
  (548, 215, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (549, 216, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (550, 216, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (551, 216, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (552, 217, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 5),
  (553, 217, 2, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (554, 217, 3, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (555, 218, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (556, 218, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (557, 219, 1, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (558, 219, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (559, 220, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (560, 220, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (561, 221, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (562, 221, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (563, 221, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (564, 222, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (565, 222, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (566, 223, 1, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (567, 223, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (568, 223, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (569, 224, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (570, 224, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (571, 224, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (572, 225, 1, FALSE, 'WIN', 8, 4, 'SCORED', 1),
  (573, 225, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (574, 225, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (575, 226, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (576, 226, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (577, 227, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (578, 227, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (579, 227, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (580, 228, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (581, 228, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (582, 229, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (583, 229, 2, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (584, 229, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (585, 230, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (586, 230, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (587, 231, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 1),
  (588, 231, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (589, 231, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (590, 232, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (591, 232, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (592, 232, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (593, 233, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (594, 233, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (595, 234, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (596, 234, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (597, 235, 1, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (598, 235, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (599, 236, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (600, 236, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (601, 236, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (602, 237, 1, FALSE, 'WIN', 8, 7, 'SCORED', 1),
  (603, 237, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (604, 237, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (605, 238, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (606, 238, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (607, 238, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (608, 239, 1, TRUE, 'WIN', 3, 2, 'TIME', 4),
  (609, 239, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (610, 240, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (611, 240, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (612, 241, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (613, 241, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (614, 242, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 5),
  (615, 242, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (616, 243, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (617, 243, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (618, 243, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (619, 244, 1, FALSE, 'WIN', 4, 3, 'CONCESSION', NULL),
  (620, 244, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (621, 245, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (622, 245, 2, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (623, 246, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (624, 246, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (625, 247, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (626, 247, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (627, 248, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (628, 248, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (629, 249, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (630, 249, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (631, 250, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 5),
  (632, 250, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (633, 251, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (634, 251, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (635, 251, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (636, 252, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (637, 252, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (638, 252, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (639, 253, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (640, 253, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (641, 253, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (642, 254, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (643, 254, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (644, 254, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (645, 255, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (646, 255, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (647, 256, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (648, 256, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (649, 256, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (650, 257, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (651, 257, 2, TRUE, 'WIN', 6, 3, 'CONCESSION', NULL),
  (652, 257, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (653, 258, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (654, 258, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (655, 259, 1, FALSE, 'LOSS', 4, 7, 'TIME', NULL),
  (656, 259, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (657, 260, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (658, 260, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (659, 261, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (660, 261, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (661, 261, 3, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (662, 262, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (663, 262, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (664, 262, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (665, 263, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (666, 263, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 5),
  (667, 263, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (668, 264, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (669, 264, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 5),
  (670, 264, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 5),
  (671, 265, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (672, 265, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (673, 265, 3, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (674, 266, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (675, 266, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (676, 267, 1, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (677, 267, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (678, 268, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (679, 268, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (680, 269, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (681, 269, 2, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (682, 269, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (683, 270, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (684, 270, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (685, 271, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (686, 271, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (687, 272, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (688, 272, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (689, 273, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (690, 273, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (691, 274, 1, FALSE, 'LOSS', 5, 1, 'TIME', 3),
  (692, 274, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (693, 274, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (694, 275, 1, FALSE, 'LOSS', 1, 6, 'TIME', 1),
  (695, 275, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (696, 275, 3, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (697, 276, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (698, 276, 2, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (699, 277, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (700, 277, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (701, 277, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (702, 278, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (703, 278, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 5),
  (704, 278, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (705, 279, 1, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (706, 279, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (707, 279, 3, TRUE, 'LOSS', 0, 5, 'CONCESSION', 5),
  (708, 280, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (709, 280, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (710, 281, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (711, 281, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (712, 282, 1, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (713, 282, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (714, 283, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (715, 283, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (716, 284, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (717, 284, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (718, 285, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (719, 285, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (720, 285, 3, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (721, 286, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (722, 286, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (723, 286, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (724, 287, 1, TRUE, 'WIN', 1, 3, 'CONCESSION', 3),
  (725, 287, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (726, 288, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (727, 288, 2, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (728, 289, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (729, 289, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (730, 290, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (731, 290, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (732, 290, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (733, 291, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (734, 291, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (735, 291, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (736, 292, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (737, 292, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (738, 292, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (739, 293, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (740, 293, 2, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (741, 293, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (742, 294, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (743, 294, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (744, 294, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (745, 295, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (746, 295, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (747, 295, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (748, 296, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (749, 296, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (750, 296, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (751, 297, 1, TRUE, 'LOSS', 3, 7, 'TIME', 4),
  (752, 297, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 5),
  (753, 298, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (754, 298, 2, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (755, 298, 3, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (756, 299, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (757, 299, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (758, 299, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (759, 300, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 5),
  (760, 300, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (761, 301, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (762, 301, 2, FALSE, 'WIN', 8, 6, 'SCORED', 1),
  (763, 302, 1, FALSE, 'LOSS', 5, 0, 'CONCESSION', 5),
  (764, 302, 2, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (765, 302, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (766, 303, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (767, 303, 2, FALSE, 'LOSS', 3, 1, 'TIME', NULL),
  (768, 303, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (769, 304, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (770, 304, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (771, 304, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (772, 305, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (773, 305, 2, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (774, 306, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (775, 306, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (776, 306, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (777, 307, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (778, 307, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (779, 308, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (780, 308, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (781, 309, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (782, 309, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (783, 310, 1, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (784, 310, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (785, 311, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (786, 311, 2, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (787, 312, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (788, 312, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (789, 312, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (790, 313, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (791, 313, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (792, 313, 3, TRUE, 'LOSS', 1, 6, 'TIME', NULL),
  (793, 314, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (794, 314, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (795, 315, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (796, 315, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (797, 316, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (798, 316, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (799, 317, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (800, 317, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (801, 317, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (802, 318, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (803, 318, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (804, 319, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 5),
  (805, 319, 2, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (806, 319, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (807, 320, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (808, 320, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (809, 321, 1, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (810, 321, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (811, 322, 1, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (812, 322, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (813, 322, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (814, 323, 1, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (815, 323, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (816, 323, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (817, 324, 1, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (818, 324, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (819, 324, 3, TRUE, 'LOSS', 3, 7, 'TIME', 3),
  (820, 325, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 5),
  (821, 325, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (822, 325, 3, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (823, 326, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (824, 326, 2, FALSE, 'WIN', 4, 3, 'TIME', 4),
  (825, 327, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (826, 327, 2, TRUE, 'WIN', 2, 5, 'CONCESSION', NULL),
  (827, 327, 3, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (828, 328, 1, FALSE, 'WIN', 8, 0, 'SCORED', 1),
  (829, 328, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (830, 329, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (831, 329, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (832, 329, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (833, 330, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (834, 330, 2, FALSE, 'WIN', 2, 3, 'TIME', NULL),
  (835, 331, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (836, 331, 2, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (837, 331, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (838, 332, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 5),
  (839, 332, 2, TRUE, 'WIN', 4, 0, 'TIME', 3),
  (840, 332, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (841, 333, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (842, 333, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (843, 333, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (844, 334, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (845, 334, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (846, 334, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (847, 335, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (848, 335, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (849, 336, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (850, 336, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (851, 337, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 1),
  (852, 337, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (853, 338, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (854, 338, 2, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (855, 339, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (856, 339, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (857, 339, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (858, 340, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (859, 340, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (860, 340, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (861, 341, 1, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (862, 341, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (863, 341, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (864, 342, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (865, 342, 2, FALSE, 'WIN', 6, 1, 'TIME', 1),
  (866, 343, 1, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (867, 343, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (868, 344, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (869, 344, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (870, 345, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (871, 345, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (872, 345, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (873, 346, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (874, 346, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (875, 347, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (876, 347, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (877, 348, 1, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (878, 348, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (879, 349, 1, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (880, 349, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (881, 349, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (882, 350, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (883, 350, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (884, 351, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (885, 351, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (886, 352, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (887, 352, 2, FALSE, 'WIN', 6, 0, 'TIME', 4),
  (888, 353, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (889, 353, 2, FALSE, 'WIN', 4, 5, 'CONCESSION', 3),
  (890, 354, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (891, 354, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (892, 354, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (893, 355, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (894, 355, 2, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (895, 355, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (896, 356, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (897, 356, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (898, 356, 3, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (899, 357, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (900, 357, 2, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (901, 358, 1, TRUE, 'WIN', 4, 0, 'TIME', NULL),
  (902, 358, 2, FALSE, 'LOSS', 3, 7, 'CONCESSION', 3),
  (903, 358, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (904, 359, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (905, 359, 2, FALSE, 'WIN', 1, 0, 'CONCESSION', 2),
  (906, 360, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (907, 360, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (908, 360, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (909, 361, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (910, 361, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (911, 362, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (912, 362, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (913, 362, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (914, 363, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (915, 363, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (916, 364, 1, TRUE, 'WIN', 5, 3, 'CONCESSION', NULL),
  (917, 364, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (918, 364, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (919, 365, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (920, 365, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (921, 365, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (922, 366, 1, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (923, 366, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (924, 366, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (925, 367, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (926, 367, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (927, 367, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (928, 368, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (929, 368, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (930, 368, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (931, 369, 1, TRUE, 'WIN', 8, 0, 'SCORED', 1),
  (932, 369, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (933, 370, 1, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (934, 370, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (935, 371, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (936, 371, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (937, 371, 3, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (938, 372, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (939, 372, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (940, 373, 1, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (941, 373, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (942, 374, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (943, 374, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (944, 375, 1, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (945, 375, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (946, 375, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (947, 376, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (948, 376, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (949, 376, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (950, 377, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (951, 377, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (952, 378, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (953, 378, 2, FALSE, 'LOSS', 2, 0, 'TIME', 4),
  (954, 378, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (955, 379, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (956, 379, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (957, 379, 3, TRUE, 'WIN', 6, 3, 'TIME', 5),
  (958, 380, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (959, 380, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (960, 380, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (961, 381, 1, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (962, 381, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (963, 382, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (964, 382, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (965, 383, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 5),
  (966, 383, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (967, 383, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (968, 384, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (969, 384, 2, FALSE, 'WIN', 8, 6, 'SCORED', 1),
  (970, 385, 1, FALSE, 'WIN', 6, 1, 'CONCESSION', 2),
  (971, 385, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 5),
  (972, 385, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (973, 386, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (974, 386, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (975, 387, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (976, 387, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (977, 388, 1, TRUE, 'WIN', 8, 1, 'SCORED', 1),
  (978, 388, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (979, 388, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (980, 389, 1, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (981, 389, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (982, 390, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (983, 390, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (984, 391, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (985, 391, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (986, 391, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (987, 392, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 1),
  (988, 392, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (989, 392, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 1),
  (990, 393, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (991, 393, 2, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (992, 393, 3, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (993, 394, 1, FALSE, 'WIN', 0, 4, 'TIME', 4),
  (994, 394, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (995, 395, 1, TRUE, 'WIN', 0, 2, 'CONCESSION', 4),
  (996, 395, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (997, 395, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (998, 396, 1, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (999, 396, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1000, 396, 3, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (1001, 397, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (1002, 397, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1003, 397, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1004, 398, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1005, 398, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1006, 399, 1, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (1007, 399, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1008, 399, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (1009, 400, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (1010, 400, 2, TRUE, 'WIN', 7, 2, 'CONCESSION', 4),
  (1011, 400, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1012, 401, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1013, 401, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1014, 402, 1, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1015, 402, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1016, 403, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (1017, 403, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1018, 404, 1, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1019, 404, 2, TRUE, 'WIN', 8, 7, 'SCORED', NULL);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (1020, 404, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1021, 405, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1022, 405, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1023, 406, 1, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1024, 406, 2, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1025, 406, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1026, 407, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1027, 407, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1028, 408, 1, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1029, 408, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1030, 409, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (1031, 409, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (1032, 409, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1033, 410, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1034, 410, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1035, 410, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1036, 411, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1037, 411, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1038, 412, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1039, 412, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1040, 412, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1041, 413, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 1),
  (1042, 413, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1043, 413, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1044, 414, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1045, 414, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1046, 415, 1, FALSE, 'WIN', 2, 1, 'CONCESSION', 3),
  (1047, 415, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1048, 416, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1049, 416, 2, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1050, 416, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1051, 417, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1052, 417, 2, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (1053, 417, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1054, 418, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1055, 418, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1056, 418, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1057, 419, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (1058, 419, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1059, 419, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1060, 420, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1061, 420, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1062, 420, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (1063, 421, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (1064, 421, 2, FALSE, 'WIN', 0, 4, 'CONCESSION', 1),
  (1065, 422, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1066, 422, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1067, 423, 1, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (1068, 423, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1069, 423, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1070, 424, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1071, 424, 2, FALSE, 'WIN', 2, 7, 'TIME', NULL),
  (1072, 425, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1073, 425, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1074, 426, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (1075, 426, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1076, 426, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1077, 427, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (1078, 427, 2, TRUE, 'LOSS', 0, 3, 'CONCESSION', 2),
  (1079, 428, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1080, 428, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (1081, 428, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1082, 429, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1083, 429, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1084, 430, 1, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1085, 430, 2, FALSE, 'LOSS', 1, 4, 'CONCESSION', 5),
  (1086, 430, 3, TRUE, 'WIN', 1, 3, 'TIME', 3),
  (1087, 431, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1088, 431, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1089, 431, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (1090, 432, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1091, 432, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (1092, 433, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (1093, 433, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1094, 433, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1095, 434, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (1096, 434, 2, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (1097, 435, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1098, 435, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1099, 436, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1100, 436, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1101, 437, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1102, 437, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (1103, 437, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1104, 438, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (1105, 438, 2, FALSE, 'LOSS', 1, 4, 'CONCESSION', 2),
  (1106, 438, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (1107, 439, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1108, 439, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (1109, 439, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1110, 440, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1111, 440, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1112, 440, 3, TRUE, 'LOSS', 1, 7, 'TIME', 1),
  (1113, 441, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1114, 441, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1115, 441, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1116, 442, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (1117, 442, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1118, 443, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1119, 443, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1120, 443, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1121, 444, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1122, 444, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (1123, 444, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (1124, 445, 1, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (1125, 445, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1126, 446, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1127, 446, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (1128, 447, 1, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1129, 447, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (1130, 448, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1131, 448, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1132, 449, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1133, 449, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1134, 450, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (1135, 450, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (1136, 451, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1137, 451, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 1),
  (1138, 451, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1139, 452, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1140, 452, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (1141, 453, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 1),
  (1142, 453, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1143, 454, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1144, 454, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (1145, 455, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1146, 455, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1147, 456, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1148, 456, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1149, 456, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1150, 457, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (1151, 457, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1152, 458, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1153, 458, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (1154, 459, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1155, 459, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (1156, 460, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1157, 460, 2, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1158, 461, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1159, 461, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1160, 462, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1161, 462, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1162, 462, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1163, 463, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1164, 463, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1165, 464, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1166, 464, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1167, 464, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1168, 465, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1169, 465, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (1170, 466, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (1171, 466, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1172, 466, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1173, 467, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1174, 467, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (1175, 468, 1, TRUE, 'LOSS', 0, 4, 'CONCESSION', 2),
  (1176, 468, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1177, 468, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1178, 469, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (1179, 469, 2, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1180, 469, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (1181, 470, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1182, 470, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1183, 470, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1184, 471, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1185, 471, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 5),
  (1186, 471, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1187, 472, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1188, 472, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1189, 472, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1190, 473, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (1191, 473, 2, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (1192, 473, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1193, 474, 1, FALSE, 'WIN', 4, 6, 'TIME', 3),
  (1194, 474, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (1195, 475, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1196, 475, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (1197, 475, 3, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (1198, 476, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1199, 476, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 5),
  (1200, 477, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (1201, 477, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1202, 477, 3, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1203, 478, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (1204, 478, 2, TRUE, 'WIN', 3, 1, 'CONCESSION', 3),
  (1205, 478, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1206, 479, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1207, 479, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (1208, 480, 1, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (1209, 480, 2, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (1210, 480, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1211, 481, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (1212, 481, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (1213, 481, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (1214, 482, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1215, 482, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (1216, 483, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (1217, 483, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1218, 484, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (1219, 484, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (1220, 484, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1221, 485, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1222, 485, 2, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (1223, 486, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1224, 486, 2, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1225, 486, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1226, 487, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (1227, 487, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1228, 488, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1229, 488, 2, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (1230, 488, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1231, 489, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 1),
  (1232, 489, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1233, 489, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1234, 490, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1235, 490, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1236, 490, 3, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1237, 491, 1, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1238, 491, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (1239, 491, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1240, 492, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1241, 492, 2, FALSE, 'WIN', 3, 4, 'TIME', 4),
  (1242, 493, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (1243, 493, 2, FALSE, 'LOSS', 1, 7, 'TIME', 4),
  (1244, 493, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1245, 494, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1246, 494, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1247, 495, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 1),
  (1248, 495, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1249, 495, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (1250, 496, 1, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1251, 496, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1252, 497, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1253, 497, 2, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1254, 497, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1255, 498, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1256, 498, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (1257, 499, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (1258, 499, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1259, 499, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1260, 500, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1261, 500, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (1262, 501, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1263, 501, 2, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1264, 501, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1265, 502, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1266, 502, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1267, 502, 3, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (1268, 503, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1269, 503, 2, FALSE, 'LOSS', 1, 1, 'CONCESSION', 4),
  (1270, 503, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (1271, 504, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1272, 504, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1273, 504, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1274, 505, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1275, 505, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (1276, 505, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1277, 506, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 1),
  (1278, 506, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1279, 506, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1280, 507, 1, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1281, 507, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1282, 508, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1283, 508, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (1284, 508, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1285, 509, 1, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1286, 509, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1287, 510, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (1288, 510, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 1),
  (1289, 511, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1290, 511, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1291, 512, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (1292, 512, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1293, 512, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (1294, 513, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1295, 513, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (1296, 513, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1297, 514, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1298, 514, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (1299, 515, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1300, 515, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1301, 516, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1302, 516, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1303, 516, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1304, 517, 1, FALSE, 'LOSS', 0, 5, 'TIME', 2),
  (1305, 517, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (1306, 517, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1307, 518, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1308, 518, 2, FALSE, 'WIN', 6, 0, 'TIME', 3),
  (1309, 519, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (1310, 519, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1311, 519, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1312, 520, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (1313, 520, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (1314, 521, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (1315, 521, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1316, 521, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1317, 522, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (1318, 522, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1319, 523, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1320, 523, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (1321, 524, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1322, 524, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (1323, 525, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1324, 525, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1325, 526, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1326, 526, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (1327, 526, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1328, 527, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (1329, 527, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1330, 527, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1331, 528, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (1332, 528, 2, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (1333, 528, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (1334, 529, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1335, 529, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (1336, 530, 1, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1337, 530, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1338, 530, 3, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (1339, 531, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1340, 531, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1341, 531, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 1),
  (1342, 532, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (1343, 532, 2, TRUE, 'WIN', 8, 0, 'SCORED', 1),
  (1344, 532, 3, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1345, 533, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (1346, 533, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1347, 533, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1348, 534, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (1349, 534, 2, TRUE, 'WIN', 6, 1, 'TIME', 3),
  (1350, 534, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (1351, 535, 1, TRUE, 'WIN', 8, 4, 'SCORED', 1),
  (1352, 535, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1353, 536, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1354, 536, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (1355, 536, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1356, 537, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1357, 537, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (1358, 537, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1359, 538, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1360, 538, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (1361, 538, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1362, 539, 1, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1363, 539, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (1364, 539, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1365, 540, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (1366, 540, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1367, 540, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1368, 541, 1, TRUE, 'WIN', 2, 6, 'CONCESSION', 2),
  (1369, 541, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1370, 542, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (1371, 542, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1372, 542, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1373, 543, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1374, 543, 2, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1375, 544, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1376, 544, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (1377, 545, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1378, 545, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1379, 545, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1380, 546, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1381, 546, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (1382, 547, 1, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (1383, 547, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1384, 547, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1385, 548, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1386, 548, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1387, 549, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1388, 549, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1389, 550, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1390, 550, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1391, 550, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1392, 551, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (1393, 551, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (1394, 552, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (1395, 552, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (1396, 553, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (1397, 553, 2, TRUE, 'LOSS', 2, 0, 'TIME', 4),
  (1398, 554, 1, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1399, 554, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (1400, 555, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1401, 555, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (1402, 556, 1, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1403, 556, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1404, 556, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1405, 557, 1, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1406, 557, 2, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1407, 557, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (1408, 558, 1, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (1409, 558, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (1410, 559, 1, FALSE, 'WIN', 8, 0, 'SCORED', 1),
  (1411, 559, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (1412, 559, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1413, 560, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (1414, 560, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1415, 560, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1416, 561, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (1417, 561, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (1418, 561, 3, TRUE, 'WIN', 2, 2, 'CONCESSION', 3),
  (1419, 562, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1420, 562, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (1421, 563, 1, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (1422, 563, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1423, 563, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1424, 564, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1425, 564, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1426, 564, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (1427, 565, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1428, 565, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1429, 565, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1430, 566, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1431, 566, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1432, 567, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1433, 567, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (1434, 568, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1435, 568, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1436, 569, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1437, 569, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 5),
  (1438, 570, 1, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (1439, 570, 2, FALSE, 'WIN', 6, 6, 'TIME', 1),
  (1440, 571, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (1441, 571, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (1442, 572, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1443, 572, 2, FALSE, 'WIN', 8, 7, 'SCORED', 1),
  (1444, 573, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1445, 573, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1446, 574, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1447, 574, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (1448, 575, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1449, 575, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1450, 575, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1451, 576, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1452, 576, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1453, 576, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1454, 577, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1455, 577, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (1456, 578, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1457, 578, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1458, 578, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (1459, 579, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1460, 579, 2, FALSE, 'LOSS', 3, 3, 'CONCESSION', 3),
  (1461, 579, 3, TRUE, 'WIN', 5, 0, 'CONCESSION', NULL),
  (1462, 580, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 5),
  (1463, 580, 2, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1464, 580, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (1465, 581, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (1466, 581, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (1467, 581, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1468, 582, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1469, 582, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (1470, 582, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1471, 583, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1472, 583, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1473, 583, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1474, 584, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1475, 584, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (1476, 585, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (1477, 585, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1478, 586, 1, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (1479, 586, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1480, 587, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1481, 587, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1482, 587, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1483, 588, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (1484, 588, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1485, 588, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1486, 589, 1, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1487, 589, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1488, 589, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (1489, 590, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1490, 590, 2, FALSE, 'WIN', 6, 3, 'CONCESSION', 5),
  (1491, 591, 1, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (1492, 591, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1493, 592, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (1494, 592, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1495, 593, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1496, 593, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (1497, 593, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1498, 594, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1499, 594, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1500, 594, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1501, 595, 1, TRUE, 'LOSS', 0, 0, 'CONCESSION', 4),
  (1502, 595, 2, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (1503, 595, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (1504, 596, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (1505, 596, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1506, 597, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (1507, 597, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1508, 598, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (1509, 598, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1510, 598, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1511, 599, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1512, 599, 2, FALSE, 'WIN', 8, 3, 'SCORED', 1),
  (1513, 600, 1, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1514, 600, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1515, 601, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1516, 601, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (1517, 601, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (1518, 602, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1519, 602, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (1520, 603, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1521, 603, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1522, 604, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1523, 604, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1524, 604, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (1525, 605, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (1526, 605, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 5),
  (1527, 605, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1528, 606, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1529, 606, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (1530, 607, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (1531, 607, 2, TRUE, 'LOSS', 0, 5, 'TIME', 3),
  (1532, 608, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1533, 608, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1534, 609, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1535, 609, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (1536, 610, 1, TRUE, 'WIN', 7, 6, 'CONCESSION', NULL),
  (1537, 610, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1538, 611, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1539, 611, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1540, 612, 1, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1541, 612, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1542, 613, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (1543, 613, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1544, 613, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1545, 614, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1546, 614, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1547, 615, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1548, 615, 2, FALSE, 'LOSS', 2, 6, 'TIME', 5),
  (1549, 615, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (1550, 616, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (1551, 616, 2, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (1552, 616, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1553, 617, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (1554, 617, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1555, 618, 1, FALSE, 'LOSS', 1, 7, 'CONCESSION', 3),
  (1556, 618, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1557, 618, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 2),
  (1558, 619, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1559, 619, 2, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (1560, 619, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1561, 620, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (1562, 620, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1563, 620, 3, TRUE, 'LOSS', 1, 4, 'TIME', 4),
  (1564, 621, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1565, 621, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1566, 621, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1567, 622, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1568, 622, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (1569, 623, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1570, 623, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1571, 624, 1, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (1572, 624, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1573, 624, 3, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1574, 625, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1575, 625, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1576, 625, 3, TRUE, 'WIN', 4, 5, 'CONCESSION', 3),
  (1577, 626, 1, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (1578, 626, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1579, 627, 1, FALSE, 'LOSS', 0, 4, 'TIME', NULL),
  (1580, 627, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (1581, 628, 1, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1582, 628, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (1583, 629, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1584, 629, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1585, 630, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1586, 630, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1587, 630, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1588, 631, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (1589, 631, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1590, 632, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1591, 632, 2, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (1592, 633, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1593, 633, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 1),
  (1594, 633, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1595, 634, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1596, 634, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (1597, 635, 1, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (1598, 635, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (1599, 636, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1600, 636, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (1601, 637, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (1602, 637, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1603, 638, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1604, 638, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1605, 638, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1606, 639, 1, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1607, 639, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1608, 640, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1609, 640, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (1610, 641, 1, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (1611, 641, 2, FALSE, 'WIN', 5, 0, 'CONCESSION', 2),
  (1612, 642, 1, TRUE, 'WIN', 0, 6, 'TIME', 4),
  (1613, 642, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (1614, 643, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1615, 643, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1616, 643, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1617, 644, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1618, 644, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1619, 644, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1620, 645, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (1621, 645, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (1622, 645, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1623, 646, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1624, 646, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (1625, 647, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (1626, 647, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1627, 647, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1628, 648, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1629, 648, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (1630, 649, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (1631, 649, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1632, 649, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1633, 650, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1634, 650, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1635, 650, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1636, 651, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (1637, 651, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (1638, 652, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (1639, 652, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1640, 652, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (1641, 653, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1642, 653, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1643, 654, 1, FALSE, 'LOSS', 4, 2, 'TIME', NULL),
  (1644, 654, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1645, 655, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (1646, 655, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1647, 655, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (1648, 656, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1649, 656, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1650, 656, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1651, 657, 1, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (1652, 657, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1653, 657, 3, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1654, 658, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1655, 658, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1656, 658, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (1657, 659, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1658, 659, 2, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (1659, 659, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1660, 660, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1661, 660, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (1662, 660, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1663, 661, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1664, 661, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (1665, 661, 3, TRUE, 'LOSS', 0, 2, 'TIME', 2),
  (1666, 662, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1667, 662, 2, FALSE, 'WIN', 4, 0, 'CONCESSION', NULL),
  (1668, 663, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1669, 663, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1670, 663, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1671, 664, 1, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1672, 664, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1673, 665, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1674, 665, 2, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1675, 665, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1676, 666, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (1677, 666, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1678, 666, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1679, 667, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (1680, 667, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1681, 668, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1682, 668, 2, FALSE, 'WIN', 6, 4, 'TIME', 3),
  (1683, 669, 1, FALSE, 'WIN', 8, 3, 'SCORED', 1),
  (1684, 669, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (1685, 669, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1686, 670, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1687, 670, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (1688, 671, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1689, 671, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (1690, 672, 1, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1691, 672, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1692, 672, 3, TRUE, 'WIN', 0, 1, 'CONCESSION', NULL),
  (1693, 673, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1694, 673, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1695, 673, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1696, 674, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1697, 674, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1698, 675, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (1699, 675, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (1700, 676, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1701, 676, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (1702, 676, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 1),
  (1703, 677, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1704, 677, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1705, 677, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1706, 678, 1, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (1707, 678, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1708, 678, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1709, 679, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1710, 679, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1711, 679, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (1712, 680, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (1713, 680, 2, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1714, 680, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1715, 681, 1, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (1716, 681, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1717, 681, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1718, 682, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1719, 682, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (1720, 682, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1721, 683, 1, TRUE, 'WIN', 6, 3, 'CONCESSION', NULL),
  (1722, 683, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1723, 684, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (1724, 684, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1725, 684, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1726, 685, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (1727, 685, 2, FALSE, 'LOSS', 4, 6, 'CONCESSION', 3),
  (1728, 685, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1729, 686, 1, FALSE, 'WIN', 7, 4, 'TIME', 2),
  (1730, 686, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1731, 686, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1732, 687, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1733, 687, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (1734, 688, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1735, 688, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1736, 689, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1737, 689, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1738, 689, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (1739, 690, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1740, 690, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1741, 691, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1742, 691, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1743, 691, 3, TRUE, 'WIN', 8, 0, 'SCORED', 1),
  (1744, 692, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1745, 692, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1746, 692, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1747, 693, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1748, 693, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1749, 694, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1750, 694, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1751, 694, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1752, 695, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1753, 695, 2, FALSE, 'LOSS', 5, 1, 'TIME', 3),
  (1754, 695, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (1755, 696, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1756, 696, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1757, 696, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (1758, 697, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1759, 697, 2, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1760, 697, 3, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1761, 698, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1762, 698, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1763, 699, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (1764, 699, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (1765, 699, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (1766, 700, 1, TRUE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1767, 700, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1768, 701, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1769, 701, 2, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (1770, 702, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (1771, 702, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1772, 702, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1773, 703, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1774, 703, 2, FALSE, 'WIN', 4, 2, 'CONCESSION', 2),
  (1775, 704, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (1776, 704, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1777, 705, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 5),
  (1778, 705, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (1779, 706, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1780, 706, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1781, 707, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1782, 707, 2, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1783, 708, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1784, 708, 2, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1785, 708, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1786, 709, 1, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1787, 709, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (1788, 709, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1789, 710, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 5),
  (1790, 710, 2, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (1791, 710, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1792, 711, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (1793, 711, 2, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (1794, 712, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1795, 712, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1796, 712, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (1797, 713, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1798, 713, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1799, 714, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (1800, 714, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (1801, 715, 1, TRUE, 'WIN', 6, 4, 'TIME', NULL),
  (1802, 715, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1803, 715, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1804, 716, 1, FALSE, 'WIN', 3, 6, 'CONCESSION', 3),
  (1805, 716, 2, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (1806, 717, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1807, 717, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1808, 718, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (1809, 718, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (1810, 719, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1811, 719, 2, FALSE, 'LOSS', 1, 3, 'CONCESSION', 1),
  (1812, 719, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (1813, 720, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (1814, 720, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 5),
  (1815, 721, 1, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (1816, 721, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (1817, 721, 3, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (1818, 722, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1819, 722, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (1820, 722, 3, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (1821, 723, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1822, 723, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1823, 724, 1, TRUE, 'WIN', 5, 4, 'TIME', 3),
  (1824, 724, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 5),
  (1825, 724, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (1826, 725, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (1827, 725, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (1828, 725, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1829, 726, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1830, 726, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (1831, 726, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (1832, 727, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1833, 727, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (1834, 728, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1835, 728, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (1836, 728, 3, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1837, 729, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 5),
  (1838, 729, 2, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1839, 729, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (1840, 730, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1841, 730, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1842, 730, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (1843, 731, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1844, 731, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1845, 731, 3, TRUE, 'WIN', 1, 0, 'CONCESSION', 4),
  (1846, 732, 1, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1847, 732, 2, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (1848, 732, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (1849, 733, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1850, 733, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1851, 733, 3, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (1852, 734, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (1853, 734, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (1854, 735, 1, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1855, 735, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (1856, 736, 1, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1857, 736, 2, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (1858, 736, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 5),
  (1859, 737, 1, FALSE, 'WIN', 8, 7, 'SCORED', 1),
  (1860, 737, 2, FALSE, 'WIN', 8, 4, 'SCORED', 1),
  (1861, 738, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 5),
  (1862, 738, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 5),
  (1863, 739, 1, FALSE, 'WIN', 4, 5, 'CONCESSION', 3),
  (1864, 739, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1865, 740, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (1866, 740, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1867, 741, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (1868, 741, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (1869, 741, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1870, 742, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1871, 742, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (1872, 743, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (1873, 743, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (1874, 744, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1875, 744, 2, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (1876, 744, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1877, 745, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1878, 745, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (1879, 745, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1880, 746, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1881, 746, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (1882, 746, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (1883, 747, 1, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (1884, 747, 2, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (1885, 747, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1886, 748, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (1887, 748, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (1888, 749, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1889, 749, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (1890, 750, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (1891, 750, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (1892, 751, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (1893, 751, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1894, 751, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1895, 752, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (1896, 752, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (1897, 753, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (1898, 753, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1899, 754, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1900, 754, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1901, 754, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (1902, 755, 1, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (1903, 755, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1904, 756, 1, TRUE, 'WIN', 7, 5, 'CONCESSION', 3),
  (1905, 756, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1906, 757, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (1907, 757, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (1908, 757, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1909, 758, 1, FALSE, 'LOSS', 0, 1, 'CONCESSION', 1),
  (1910, 758, 2, TRUE, 'WIN', 8, 1, 'SCORED', 1),
  (1911, 758, 3, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (1912, 759, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (1913, 759, 2, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1914, 759, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (1915, 760, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (1916, 760, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (1917, 760, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (1918, 761, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (1919, 761, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1920, 762, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 5),
  (1921, 762, 2, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (1922, 762, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1923, 763, 1, FALSE, 'LOSS', 2, 0, 'CONCESSION', 3),
  (1924, 763, 2, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (1925, 763, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1926, 764, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (1927, 764, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (1928, 765, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1929, 765, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1930, 766, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1931, 766, 2, FALSE, 'WIN', 6, 3, 'TIME', 3),
  (1932, 767, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (1933, 767, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (1934, 767, 3, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (1935, 768, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (1936, 768, 2, FALSE, 'WIN', 8, 6, 'SCORED', 1),
  (1937, 769, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (1938, 769, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (1939, 770, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1940, 770, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (1941, 770, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (1942, 771, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (1943, 771, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (1944, 772, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (1945, 772, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (1946, 772, 3, TRUE, 'LOSS', 4, 6, 'CONCESSION', 5),
  (1947, 773, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1948, 773, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (1949, 773, 3, TRUE, 'LOSS', 2, 5, 'TIME', 2),
  (1950, 774, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1951, 774, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (1952, 775, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (1953, 775, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (1954, 775, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (1955, 776, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (1956, 776, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1957, 777, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1958, 777, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (1959, 778, 1, FALSE, 'WIN', 5, 5, 'TIME', 3),
  (1960, 778, 2, FALSE, 'WIN', 5, 1, 'TIME', NULL),
  (1961, 779, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 5),
  (1962, 779, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (1963, 779, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (1964, 780, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (1965, 780, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (1966, 780, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (1967, 781, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (1968, 781, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1969, 782, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (1970, 782, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (1971, 783, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (1972, 783, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (1973, 784, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (1974, 784, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1975, 785, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (1976, 785, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (1977, 786, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (1978, 786, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (1979, 787, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1980, 787, 2, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (1981, 788, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (1982, 788, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (1983, 789, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (1984, 789, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (1985, 790, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (1986, 790, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 1),
  (1987, 790, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (1988, 791, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (1989, 791, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (1990, 791, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (1991, 792, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (1992, 792, 2, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (1993, 793, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 5),
  (1994, 793, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (1995, 793, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (1996, 794, 1, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (1997, 794, 2, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (1998, 795, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (1999, 795, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2000, 795, 3, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (2001, 796, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2002, 796, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2003, 797, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2004, 797, 2, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2005, 798, 1, FALSE, 'WIN', 8, 0, 'SCORED', 1),
  (2006, 798, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2007, 799, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2008, 799, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2009, 799, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (2010, 800, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (2011, 800, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2012, 800, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2013, 801, 1, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (2014, 801, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2015, 802, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2016, 802, 2, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2017, 803, 1, FALSE, 'LOSS', 0, 0, 'TIME', 5),
  (2018, 803, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2019, 803, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (2020, 804, 1, FALSE, 'LOSS', 6, 7, 'TIME', 3),
  (2021, 804, 2, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2022, 804, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2023, 805, 1, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2024, 805, 2, FALSE, 'LOSS', 0, 7, 'TIME', 2),
  (2025, 805, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2026, 806, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2027, 806, 2, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (2028, 807, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2029, 807, 2, FALSE, 'WIN', 8, 4, 'SCORED', 5),
  (2030, 808, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2031, 808, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2032, 809, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (2033, 809, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (2034, 810, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2035, 810, 2, FALSE, 'WIN', 8, 0, 'SCORED', 1),
  (2036, 811, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2037, 811, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2038, 812, 1, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (2039, 812, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (2040, 812, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2041, 813, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (2042, 813, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2043, 814, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2044, 814, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2045, 815, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2046, 815, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2047, 816, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2048, 816, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (2049, 817, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2050, 817, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2051, 817, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (2052, 818, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2053, 818, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2054, 819, 1, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (2055, 819, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (2056, 820, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2057, 820, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2058, 820, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2059, 821, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2060, 821, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (2061, 821, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2062, 822, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2063, 822, 2, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2064, 822, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2065, 823, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (2066, 823, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (2067, 824, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2068, 824, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (2069, 825, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2070, 825, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2071, 826, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2072, 826, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2073, 826, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2074, 827, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2075, 827, 2, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (2076, 828, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 1),
  (2077, 828, 2, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2078, 829, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2079, 829, 2, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2080, 829, 3, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (2081, 830, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2082, 830, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2083, 830, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2084, 831, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (2085, 831, 2, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2086, 831, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2087, 832, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2088, 832, 2, FALSE, 'LOSS', 5, 8, 'SCORED', NULL),
  (2089, 832, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2090, 833, 1, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (2091, 833, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2092, 833, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2093, 834, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (2094, 834, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2095, 834, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2096, 835, 1, TRUE, 'WIN', 0, 5, 'CONCESSION', 3),
  (2097, 835, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (2098, 836, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (2099, 836, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2100, 836, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (2101, 837, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (2102, 837, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2103, 837, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2104, 838, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2105, 838, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2106, 838, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2107, 839, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2108, 839, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2109, 840, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2110, 840, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2111, 840, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (2112, 841, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (2113, 841, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2114, 841, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (2115, 842, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2116, 842, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 2),
  (2117, 842, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (2118, 843, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2119, 843, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2120, 844, 1, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2121, 844, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2122, 844, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2123, 845, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (2124, 845, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (2125, 845, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2126, 846, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (2127, 846, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2128, 846, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2129, 847, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2130, 847, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2131, 848, 1, FALSE, 'WIN', 8, 2, 'SCORED', 5),
  (2132, 848, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2133, 849, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2134, 849, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (2135, 850, 1, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2136, 850, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2137, 851, 1, TRUE, 'WIN', 0, 4, 'TIME', 4),
  (2138, 851, 2, FALSE, 'WIN', 6, 2, 'TIME', 1),
  (2139, 852, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2140, 852, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2141, 852, 3, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2142, 853, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2143, 853, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2144, 853, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2145, 854, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2146, 854, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (2147, 855, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2148, 855, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (2149, 856, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2150, 856, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2151, 857, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2152, 857, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2153, 858, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (2154, 858, 2, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (2155, 858, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2156, 859, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2157, 859, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2158, 860, 1, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (2159, 860, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2160, 861, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2161, 861, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (2162, 861, 3, TRUE, 'WIN', 2, 2, 'TIME', 1),
  (2163, 862, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2164, 862, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2165, 862, 3, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (2166, 863, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (2167, 863, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2168, 863, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (2169, 864, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (2170, 864, 2, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (2171, 865, 1, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (2172, 865, 2, FALSE, 'LOSS', 5, 1, 'CONCESSION', NULL),
  (2173, 865, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2174, 866, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2175, 866, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2176, 866, 3, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (2177, 867, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 4),
  (2178, 867, 2, TRUE, 'WIN', 4, 4, 'TIME', 2),
  (2179, 867, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2180, 868, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2181, 868, 2, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (2182, 869, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2183, 869, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2184, 869, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2185, 870, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2186, 870, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2187, 871, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (2188, 871, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2189, 872, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (2190, 872, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2191, 873, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2192, 873, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2193, 873, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2194, 874, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2195, 874, 2, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2196, 874, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2197, 875, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2198, 875, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2199, 876, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2200, 876, 2, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (2201, 876, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2202, 877, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2203, 877, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2204, 877, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2205, 878, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2206, 878, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (2207, 878, 3, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (2208, 879, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2209, 879, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (2210, 879, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (2211, 880, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2212, 880, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (2213, 881, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2214, 881, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2215, 882, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2216, 882, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2217, 883, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (2218, 883, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2219, 883, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (2220, 884, 1, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2221, 884, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (2222, 885, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2223, 885, 2, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2224, 885, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (2225, 886, 1, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (2226, 886, 2, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2227, 887, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 1),
  (2228, 887, 2, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2229, 887, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2230, 888, 1, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (2231, 888, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2232, 888, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2233, 889, 1, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (2234, 889, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (2235, 889, 3, TRUE, 'WIN', 5, 2, 'TIME', 4),
  (2236, 890, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (2237, 890, 2, TRUE, 'LOSS', 1, 8, 'SCORED', 3),
  (2238, 891, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (2239, 891, 2, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2240, 891, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2241, 892, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2242, 892, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (2243, 893, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2244, 893, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2245, 893, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (2246, 894, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (2247, 894, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (2248, 895, 1, FALSE, 'WIN', 3, 3, 'CONCESSION', 3),
  (2249, 895, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2250, 896, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2251, 896, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (2252, 897, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2253, 897, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2254, 898, 1, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2255, 898, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2256, 899, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2257, 899, 2, FALSE, 'LOSS', 3, 6, 'CONCESSION', 2),
  (2258, 899, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2259, 900, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2260, 900, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2261, 901, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2262, 901, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2263, 901, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2264, 902, 1, TRUE, 'WIN', 8, 0, 'SCORED', 1),
  (2265, 902, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (2266, 903, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2267, 903, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2268, 903, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2269, 904, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2270, 904, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2271, 905, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2272, 905, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (2273, 905, 3, TRUE, 'LOSS', 3, 6, 'TIME', 3),
  (2274, 906, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2275, 906, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2276, 907, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (2277, 907, 2, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (2278, 908, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2279, 908, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2280, 909, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2281, 909, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2282, 909, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2283, 910, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2284, 910, 2, FALSE, 'WIN', 6, 3, 'TIME', NULL),
  (2285, 911, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2286, 911, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2287, 911, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2288, 912, 1, TRUE, 'WIN', 8, 7, 'SCORED', 1),
  (2289, 912, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2290, 913, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2291, 913, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2292, 913, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2293, 914, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (2294, 914, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2295, 915, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2296, 915, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (2297, 916, 1, TRUE, 'LOSS', 3, 1, 'CONCESSION', 4),
  (2298, 916, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (2299, 917, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (2300, 917, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2301, 917, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 1),
  (2302, 918, 1, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (2303, 918, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 2),
  (2304, 918, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2305, 919, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2306, 919, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2307, 919, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (2308, 920, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2309, 920, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2310, 920, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2311, 921, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2312, 921, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2313, 921, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2314, 922, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2315, 922, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2316, 923, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2317, 923, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2318, 924, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2319, 924, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (2320, 925, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2321, 925, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2322, 925, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (2323, 926, 1, TRUE, 'LOSS', 1, 1, 'TIME', 4),
  (2324, 926, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (2325, 927, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (2326, 927, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2327, 927, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2328, 928, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2329, 928, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (2330, 929, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 5),
  (2331, 929, 2, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2332, 930, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (2333, 930, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2334, 930, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2335, 931, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (2336, 931, 2, TRUE, 'WIN', 1, 1, 'CONCESSION', NULL),
  (2337, 931, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (2338, 932, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (2339, 932, 2, TRUE, 'LOSS', 5, 7, 'TIME', 5),
  (2340, 933, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 1),
  (2341, 933, 2, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2342, 933, 3, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2343, 934, 1, TRUE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2344, 934, 2, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2345, 934, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2346, 935, 1, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (2347, 935, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (2348, 935, 3, TRUE, 'WIN', 8, 3, 'SCORED', 1),
  (2349, 936, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2350, 936, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (2351, 936, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2352, 937, 1, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2353, 937, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2354, 938, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2355, 938, 2, TRUE, 'LOSS', 0, 3, 'TIME', 3),
  (2356, 939, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2357, 939, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2358, 939, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2359, 940, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2360, 940, 2, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2361, 941, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 1),
  (2362, 941, 2, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2363, 941, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2364, 942, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2365, 942, 2, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2366, 942, 3, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (2367, 943, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2368, 943, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2369, 943, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (2370, 944, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2371, 944, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2372, 945, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (2373, 945, 2, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2374, 946, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2375, 946, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2376, 947, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2377, 947, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2378, 948, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2379, 948, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2380, 949, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2381, 949, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2382, 950, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2383, 950, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2384, 950, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2385, 951, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (2386, 951, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (2387, 952, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2388, 952, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2389, 952, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2390, 953, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2391, 953, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2392, 954, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2393, 954, 2, TRUE, 'WIN', 6, 2, 'CONCESSION', 4),
  (2394, 954, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2395, 955, 1, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2396, 955, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2397, 955, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2398, 956, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2399, 956, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2400, 957, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2401, 957, 2, FALSE, 'WIN', 8, 3, 'SCORED', 1),
  (2402, 958, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2403, 958, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2404, 959, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2405, 959, 2, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (2406, 959, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (2407, 960, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (2408, 960, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2409, 960, 3, TRUE, 'LOSS', 5, 8, 'SCORED', NULL),
  (2410, 961, 1, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2411, 961, 2, TRUE, 'WIN', 0, 3, 'CONCESSION', 4),
  (2412, 961, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2413, 962, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2414, 962, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2415, 963, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2416, 963, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2417, 964, 1, FALSE, 'WIN', 7, 0, 'CONCESSION', 3),
  (2418, 964, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2419, 965, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2420, 965, 2, FALSE, 'WIN', 3, 2, 'TIME', 3),
  (2421, 966, 1, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2422, 966, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2423, 966, 3, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2424, 967, 1, TRUE, 'WIN', 0, 0, 'CONCESSION', 3),
  (2425, 967, 2, FALSE, 'WIN', 8, 4, 'SCORED', 5),
  (2426, 968, 1, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2427, 968, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2428, 968, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (2429, 969, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (2430, 969, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2431, 969, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 2),
  (2432, 970, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (2433, 970, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2434, 970, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2435, 971, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2436, 971, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (2437, 971, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2438, 972, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2439, 972, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2440, 972, 3, TRUE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2441, 973, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 5),
  (2442, 973, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (2443, 973, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2444, 974, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2445, 974, 2, FALSE, 'WIN', 2, 3, 'TIME', 4),
  (2446, 975, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2447, 975, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2448, 976, 1, FALSE, 'LOSS', 0, 5, 'CONCESSION', NULL),
  (2449, 976, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (2450, 977, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2451, 977, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (2452, 978, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2453, 978, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2454, 979, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2455, 979, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 5),
  (2456, 979, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2457, 980, 1, TRUE, 'LOSS', 3, 7, 'CONCESSION', 4),
  (2458, 980, 2, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2459, 980, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (2460, 981, 1, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2461, 981, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (2462, 982, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2463, 982, 2, TRUE, 'WIN', 3, 0, 'TIME', 4),
  (2464, 982, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2465, 983, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2466, 983, 2, FALSE, 'LOSS', 2, 2, 'CONCESSION', 4),
  (2467, 983, 3, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2468, 984, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2469, 984, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (2470, 984, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2471, 985, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2472, 985, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2473, 986, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2474, 986, 2, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2475, 986, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2476, 987, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2477, 987, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2478, 987, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (2479, 988, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2480, 988, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2481, 988, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2482, 989, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2483, 989, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2484, 989, 3, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2485, 990, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2486, 990, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2487, 991, 1, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (2488, 991, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (2489, 991, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (2490, 992, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2491, 992, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2),
  (2492, 993, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (2493, 993, 2, FALSE, 'WIN', 1, 3, 'CONCESSION', 4),
  (2494, 994, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (2495, 994, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (2496, 995, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2497, 995, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2498, 996, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2499, 996, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2500, 996, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 1),
  (2501, 997, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2502, 997, 2, FALSE, 'WIN', 0, 2, 'CONCESSION', 5),
  (2503, 998, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2504, 998, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2505, 999, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2506, 999, 2, FALSE, 'WIN', 1, 0, 'CONCESSION', 5),
  (2507, 1000, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2508, 1000, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2509, 1000, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2510, 1001, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2511, 1001, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (2512, 1001, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2513, 1002, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2514, 1002, 2, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2515, 1003, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (2516, 1003, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2517, 1003, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2518, 1004, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2519, 1004, 2, FALSE, 'WIN', 8, 3, 'SCORED', 1);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (2520, 1005, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2521, 1005, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2522, 1005, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2523, 1006, 1, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (2524, 1006, 2, FALSE, 'WIN', 8, 7, 'SCORED', 5),
  (2525, 1007, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2526, 1007, 2, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (2527, 1008, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2528, 1008, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2529, 1009, 1, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2530, 1009, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (2531, 1010, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2532, 1010, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2533, 1010, 3, TRUE, 'WIN', 6, 7, 'CONCESSION', 4),
  (2534, 1011, 1, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2535, 1011, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2536, 1011, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2537, 1012, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2538, 1012, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (2539, 1012, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2540, 1013, 1, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2541, 1013, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (2542, 1013, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2543, 1014, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2544, 1014, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (2545, 1014, 3, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2546, 1015, 1, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (2547, 1015, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 3),
  (2548, 1015, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 4),
  (2549, 1016, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (2550, 1016, 2, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2551, 1016, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2552, 1017, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (2553, 1017, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2554, 1017, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2555, 1018, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2556, 1018, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2557, 1018, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2558, 1019, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2559, 1019, 2, FALSE, 'WIN', 8, 1, 'SCORED', 2),
  (2560, 1020, 1, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2561, 1020, 2, FALSE, 'WIN', 8, 2, 'SCORED', NULL),
  (2562, 1021, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2563, 1021, 2, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (2564, 1022, 1, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2565, 1022, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2566, 1023, 1, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (2567, 1023, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2568, 1023, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2569, 1024, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (2570, 1024, 2, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (2571, 1024, 3, TRUE, 'LOSS', 7, 8, 'SCORED', 5),
  (2572, 1025, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2573, 1025, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2574, 1026, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2575, 1026, 2, FALSE, 'WIN', 7, 2, 'TIME', 4),
  (2576, 1027, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2577, 1027, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2578, 1027, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2579, 1028, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2580, 1028, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2581, 1028, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2582, 1029, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2583, 1029, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 1),
  (2584, 1029, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2585, 1030, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2586, 1030, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (2587, 1031, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2588, 1031, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2589, 1031, 3, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2590, 1032, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (2591, 1032, 2, FALSE, 'WIN', 2, 0, 'TIME', 4),
  (2592, 1033, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2593, 1033, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (2594, 1033, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2595, 1034, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2596, 1034, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2597, 1034, 3, TRUE, 'LOSS', 4, 1, 'CONCESSION', 3),
  (2598, 1035, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2599, 1035, 2, FALSE, 'WIN', 7, 2, 'CONCESSION', 5),
  (2600, 1036, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (2601, 1036, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2602, 1036, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2603, 1037, 1, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2604, 1037, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (2605, 1038, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2606, 1038, 2, TRUE, 'WIN', 8, 4, 'SCORED', 5),
  (2607, 1038, 3, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (2608, 1039, 1, TRUE, 'WIN', 0, 1, 'TIME', 3),
  (2609, 1039, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (2610, 1039, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2611, 1040, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2612, 1040, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2613, 1040, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2614, 1041, 1, FALSE, 'WIN', 8, 4, 'SCORED', 5),
  (2615, 1041, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (2616, 1042, 1, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2617, 1042, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 1),
  (2618, 1043, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2619, 1043, 2, FALSE, 'LOSS', 3, 7, 'TIME', 5),
  (2620, 1043, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2621, 1044, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2622, 1044, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (2623, 1045, 1, TRUE, 'LOSS', 3, 2, 'TIME', 3),
  (2624, 1045, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2625, 1045, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (2626, 1046, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2627, 1046, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2628, 1047, 1, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2629, 1047, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2630, 1047, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2631, 1048, 1, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2632, 1048, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2633, 1048, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2634, 1049, 1, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (2635, 1049, 2, FALSE, 'LOSS', 3, 8, 'SCORED', NULL),
  (2636, 1049, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2637, 1050, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2638, 1050, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2639, 1051, 1, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2640, 1051, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (2641, 1052, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (2642, 1052, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2643, 1052, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2644, 1053, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2645, 1053, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (2646, 1054, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2647, 1054, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2648, 1054, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2649, 1055, 1, TRUE, 'WIN', 8, 0, 'SCORED', 2),
  (2650, 1055, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2651, 1056, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2652, 1056, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2653, 1057, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2654, 1057, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2655, 1057, 3, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2656, 1058, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2657, 1058, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2658, 1058, 3, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2659, 1059, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2660, 1059, 2, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (2661, 1059, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2662, 1060, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2663, 1060, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2664, 1061, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2665, 1061, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 1),
  (2666, 1061, 3, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (2667, 1062, 1, TRUE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2668, 1062, 2, TRUE, 'WIN', 6, 1, 'CONCESSION', NULL),
  (2669, 1062, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2670, 1063, 1, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (2671, 1063, 2, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2672, 1064, 1, TRUE, 'LOSS', 2, 8, 'SCORED', 2),
  (2673, 1064, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2674, 1064, 3, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2675, 1065, 1, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (2676, 1065, 2, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2677, 1065, 3, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2678, 1066, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2679, 1066, 2, FALSE, 'WIN', 0, 4, 'TIME', 2),
  (2680, 1067, 1, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2681, 1067, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2682, 1067, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2683, 1068, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2684, 1068, 2, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (2685, 1069, 1, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2686, 1069, 2, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2687, 1069, 3, TRUE, 'WIN', 8, 5, 'SCORED', 5),
  (2688, 1070, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2689, 1070, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2690, 1070, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2691, 1071, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2692, 1071, 2, FALSE, 'WIN', 8, 3, 'SCORED', NULL),
  (2693, 1072, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (2694, 1072, 2, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2695, 1072, 3, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2696, 1073, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2697, 1073, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2698, 1074, 1, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2699, 1074, 2, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2700, 1074, 3, TRUE, 'LOSS', 0, 5, 'CONCESSION', 2),
  (2701, 1075, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2702, 1075, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 5),
  (2703, 1075, 3, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (2704, 1076, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2705, 1076, 2, FALSE, 'LOSS', 2, 8, 'SCORED', 2),
  (2706, 1076, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2707, 1077, 1, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2708, 1077, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (2709, 1077, 3, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2710, 1078, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2711, 1078, 2, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (2712, 1079, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2713, 1079, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2714, 1079, 3, TRUE, 'WIN', 8, 0, 'SCORED', NULL),
  (2715, 1080, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2716, 1080, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2717, 1080, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2718, 1081, 1, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (2719, 1081, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2720, 1082, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 4),
  (2721, 1082, 2, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2722, 1082, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2723, 1083, 1, FALSE, 'LOSS', 1, 4, 'CONCESSION', 4),
  (2724, 1083, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2725, 1084, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2726, 1084, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 4),
  (2727, 1084, 3, TRUE, 'LOSS', 1, 8, 'SCORED', 4),
  (2728, 1085, 1, TRUE, 'WIN', 8, 3, 'SCORED', 2),
  (2729, 1085, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2730, 1086, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2731, 1086, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2732, 1087, 1, TRUE, 'LOSS', 0, 8, 'SCORED', 3),
  (2733, 1087, 2, TRUE, 'WIN', 8, 4, 'SCORED', 1),
  (2734, 1087, 3, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (2735, 1088, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 5),
  (2736, 1088, 2, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (2737, 1088, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2738, 1089, 1, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (2739, 1089, 2, FALSE, 'WIN', 8, 1, 'SCORED', 1),
  (2740, 1090, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2741, 1090, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 3),
  (2742, 1090, 3, TRUE, 'LOSS', 4, 3, 'CONCESSION', 2),
  (2743, 1091, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (2744, 1091, 2, TRUE, 'LOSS', 0, 8, 'SCORED', NULL),
  (2745, 1092, 1, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2746, 1092, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2747, 1093, 1, TRUE, 'WIN', 7, 4, 'CONCESSION', 4),
  (2748, 1093, 2, FALSE, 'LOSS', 1, 8, 'SCORED', NULL),
  (2749, 1093, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2750, 1094, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2751, 1094, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2752, 1095, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2753, 1095, 2, FALSE, 'WIN', 8, 7, 'SCORED', 4),
  (2754, 1096, 1, TRUE, 'LOSS', 1, 8, 'SCORED', 2),
  (2755, 1096, 2, TRUE, 'LOSS', 0, 1, 'TIME', 4),
  (2756, 1097, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (2757, 1097, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2758, 1097, 3, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2759, 1098, 1, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2760, 1098, 2, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2761, 1098, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2762, 1099, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (2763, 1099, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 4),
  (2764, 1100, 1, TRUE, 'WIN', 8, 1, 'SCORED', 2),
  (2765, 1100, 2, FALSE, 'WIN', 5, 4, 'CONCESSION', 4),
  (2766, 1101, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2767, 1101, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2768, 1102, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (2769, 1102, 2, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (2770, 1102, 3, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2771, 1103, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2772, 1103, 2, FALSE, 'WIN', 8, 6, 'SCORED', 2),
  (2773, 1104, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (2774, 1104, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 2),
  (2775, 1104, 3, TRUE, 'WIN', 8, 6, 'SCORED', 2),
  (2776, 1105, 1, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2777, 1105, 2, FALSE, 'WIN', 8, 3, 'SCORED', 4),
  (2778, 1106, 1, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (2779, 1106, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2780, 1107, 1, FALSE, 'WIN', 8, 1, 'SCORED', 1),
  (2781, 1107, 2, FALSE, 'WIN', 1, 1, 'CONCESSION', NULL),
  (2782, 1108, 1, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2783, 1108, 2, FALSE, 'WIN', 8, 4, 'SCORED', 2),
  (2784, 1109, 1, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (2785, 1109, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2786, 1110, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (2787, 1110, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2788, 1111, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2789, 1111, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2790, 1111, 3, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (2791, 1112, 1, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2792, 1112, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2793, 1113, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2794, 1113, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2795, 1114, 1, FALSE, 'LOSS', 0, 7, 'TIME', 2),
  (2796, 1114, 2, TRUE, 'WIN', 8, 6, 'SCORED', 5),
  (2797, 1114, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2798, 1115, 1, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2799, 1115, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 5),
  (2800, 1115, 3, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2801, 1116, 1, TRUE, 'WIN', 2, 5, 'TIME', 4),
  (2802, 1116, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2803, 1116, 3, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2804, 1117, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2805, 1117, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2806, 1118, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 1),
  (2807, 1118, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2808, 1118, 3, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2809, 1119, 1, FALSE, 'LOSS', 7, 8, 'SCORED', 3),
  (2810, 1119, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2811, 1119, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2812, 1120, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2813, 1120, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 3),
  (2814, 1120, 3, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (2815, 1121, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (2816, 1121, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2817, 1121, 3, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (2818, 1122, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2819, 1122, 2, FALSE, 'LOSS', 7, 8, 'SCORED', NULL),
  (2820, 1122, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2821, 1123, 1, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2822, 1123, 2, FALSE, 'WIN', 8, 6, 'SCORED', 5),
  (2823, 1124, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2824, 1124, 2, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (2825, 1125, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2826, 1125, 2, FALSE, 'LOSS', 7, 8, 'SCORED', 5),
  (2827, 1125, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (2828, 1126, 1, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2829, 1126, 2, FALSE, 'WIN', 8, 7, 'SCORED', 1),
  (2830, 1127, 1, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2831, 1127, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2832, 1128, 1, FALSE, 'WIN', 5, 4, 'TIME', 4),
  (2833, 1128, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2834, 1129, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2835, 1129, 2, FALSE, 'WIN', 8, 0, 'SCORED', 3),
  (2836, 1130, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2837, 1130, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2838, 1131, 1, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2839, 1131, 2, FALSE, 'WIN', 8, 2, 'SCORED', 2),
  (2840, 1132, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2841, 1132, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2842, 1133, 1, TRUE, 'WIN', 8, 4, 'SCORED', NULL),
  (2843, 1133, 2, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2844, 1134, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2845, 1134, 2, FALSE, 'WIN', 8, 0, 'SCORED', 4),
  (2846, 1135, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2847, 1135, 2, FALSE, 'WIN', 8, 1, 'SCORED', 5),
  (2848, 1136, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2849, 1136, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2850, 1137, 1, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2851, 1137, 2, FALSE, 'LOSS', 0, 8, 'SCORED', NULL),
  (2852, 1137, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2853, 1138, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (2854, 1138, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2855, 1138, 3, TRUE, 'WIN', 8, 4, 'SCORED', 3),
  (2856, 1139, 1, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (2857, 1139, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2858, 1140, 1, TRUE, 'WIN', 8, 7, 'SCORED', 4),
  (2859, 1140, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 1),
  (2860, 1140, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2861, 1141, 1, FALSE, 'WIN', 8, 4, 'SCORED', NULL),
  (2862, 1141, 2, FALSE, 'WIN', 8, 7, 'SCORED', 3),
  (2863, 1142, 1, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2864, 1142, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (2865, 1143, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2866, 1143, 2, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2867, 1144, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (2868, 1144, 2, FALSE, 'LOSS', 4, 8, 'SCORED', NULL),
  (2869, 1144, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2870, 1145, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 4),
  (2871, 1145, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2872, 1145, 3, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2873, 1146, 1, TRUE, 'WIN', 8, 1, 'SCORED', 4),
  (2874, 1146, 2, FALSE, 'WIN', 8, 5, 'SCORED', NULL),
  (2875, 1147, 1, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2876, 1147, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2877, 1148, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (2878, 1148, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2879, 1148, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2880, 1149, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 2),
  (2881, 1149, 2, TRUE, 'WIN', 8, 6, 'SCORED', 4),
  (2882, 1149, 3, TRUE, 'LOSS', 6, 8, 'SCORED', 4),
  (2883, 1150, 1, TRUE, 'WIN', 8, 4, 'SCORED', 2),
  (2884, 1150, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 2),
  (2885, 1150, 3, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2886, 1151, 1, TRUE, 'LOSS', 4, 8, 'SCORED', 3),
  (2887, 1151, 2, TRUE, 'WIN', 8, 3, 'SCORED', NULL),
  (2888, 1151, 3, TRUE, 'WIN', 4, 0, 'CONCESSION', 3),
  (2889, 1152, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 4),
  (2890, 1152, 2, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2891, 1152, 3, TRUE, 'WIN', 8, 5, 'SCORED', NULL),
  (2892, 1153, 1, FALSE, 'WIN', 8, 6, 'SCORED', NULL),
  (2893, 1153, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2894, 1154, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (2895, 1154, 2, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (2896, 1154, 3, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2897, 1155, 1, TRUE, 'WIN', 8, 5, 'SCORED', 1),
  (2898, 1155, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2899, 1156, 1, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2900, 1156, 2, FALSE, 'WIN', 8, 7, 'SCORED', NULL),
  (2901, 1157, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2902, 1157, 2, FALSE, 'WIN', 8, 0, 'SCORED', NULL),
  (2903, 1158, 1, TRUE, 'LOSS', 7, 8, 'SCORED', 3),
  (2904, 1158, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2905, 1158, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 4),
  (2906, 1159, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2907, 1159, 2, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2908, 1160, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2909, 1160, 2, FALSE, 'LOSS', 1, 8, 'SCORED', 5),
  (2910, 1160, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2911, 1161, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (2912, 1161, 2, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2913, 1161, 3, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2914, 1162, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2915, 1162, 2, FALSE, 'WIN', 3, 0, 'CONCESSION', 5),
  (2916, 1163, 1, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2917, 1163, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2918, 1163, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (2919, 1164, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (2920, 1164, 2, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (2921, 1164, 3, TRUE, 'WIN', 8, 2, 'SCORED', 2),
  (2922, 1165, 1, TRUE, 'WIN', 8, 4, 'SCORED', 4),
  (2923, 1165, 2, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (2924, 1166, 1, FALSE, 'WIN', 8, 4, 'SCORED', 5),
  (2925, 1166, 2, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (2926, 1167, 1, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2927, 1167, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (2928, 1168, 1, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2929, 1168, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (2930, 1168, 3, TRUE, 'WIN', 8, 5, 'SCORED', 4),
  (2931, 1169, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (2932, 1169, 2, FALSE, 'WIN', 8, 1, 'SCORED', NULL),
  (2933, 1170, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (2934, 1170, 2, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (2935, 1170, 3, TRUE, 'WIN', 8, 5, 'SCORED', 2),
  (2936, 1171, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (2937, 1171, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2938, 1172, 1, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (2939, 1172, 2, FALSE, 'WIN', 8, 5, 'SCORED', 5),
  (2940, 1173, 1, TRUE, 'WIN', 4, 2, 'TIME', 2),
  (2941, 1173, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2942, 1174, 1, TRUE, 'LOSS', 0, 2, 'TIME', 4),
  (2943, 1174, 2, TRUE, 'LOSS', 3, 8, 'SCORED', 2),
  (2944, 1175, 1, FALSE, 'WIN', 4, 0, 'CONCESSION', 4),
  (2945, 1175, 2, FALSE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2946, 1175, 3, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2947, 1176, 1, FALSE, 'WIN', 8, 4, 'SCORED', 4),
  (2948, 1176, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 2),
  (2949, 1176, 3, TRUE, 'LOSS', 5, 8, 'SCORED', 4),
  (2950, 1177, 1, TRUE, 'LOSS', 3, 8, 'SCORED', 3),
  (2951, 1177, 2, TRUE, 'WIN', 8, 6, 'SCORED', 3),
  (2952, 1177, 3, TRUE, 'WIN', 8, 3, 'SCORED', 5),
  (2953, 1178, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 2),
  (2954, 1178, 2, TRUE, 'WIN', 8, 3, 'SCORED', 3),
  (2955, 1178, 3, TRUE, 'WIN', 8, 7, 'SCORED', 3),
  (2956, 1179, 1, TRUE, 'WIN', 8, 2, 'SCORED', 1),
  (2957, 1179, 2, FALSE, 'WIN', 8, 7, 'SCORED', 2),
  (2958, 1180, 1, FALSE, 'WIN', 8, 2, 'SCORED', 3),
  (2959, 1180, 2, FALSE, 'WIN', 8, 5, 'SCORED', 1),
  (2960, 1181, 1, TRUE, 'WIN', 8, 7, 'SCORED', NULL),
  (2961, 1181, 2, FALSE, 'LOSS', 4, 8, 'SCORED', 4),
  (2962, 1181, 3, TRUE, 'WIN', 8, 1, 'SCORED', 5),
  (2963, 1182, 1, TRUE, 'WIN', 8, 2, 'SCORED', 5),
  (2964, 1182, 2, FALSE, 'WIN', 8, 5, 'SCORED', 3),
  (2965, 1183, 1, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2966, 1183, 2, FALSE, 'WIN', 8, 5, 'SCORED', 2),
  (2967, 1184, 1, FALSE, 'LOSS', 6, 8, 'SCORED', NULL),
  (2968, 1184, 2, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2969, 1184, 3, TRUE, 'WIN', 3, 2, 'CONCESSION', 3),
  (2970, 1185, 1, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2971, 1185, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 4),
  (2972, 1185, 3, TRUE, 'WIN', 8, 6, 'SCORED', NULL),
  (2973, 1186, 1, TRUE, 'LOSS', 2, 8, 'SCORED', NULL),
  (2974, 1186, 2, TRUE, 'WIN', 8, 3, 'SCORED', 4),
  (2975, 1186, 3, TRUE, 'WIN', 8, 1, 'SCORED', NULL),
  (2976, 1187, 1, FALSE, 'WIN', 4, 1, 'TIME', NULL),
  (2977, 1187, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (2978, 1188, 1, TRUE, 'WIN', 8, 0, 'SCORED', 3),
  (2979, 1188, 2, FALSE, 'WIN', 8, 2, 'SCORED', 1),
  (2980, 1189, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 4),
  (2981, 1189, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (2982, 1189, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2983, 1190, 1, FALSE, 'WIN', 8, 0, 'SCORED', 2),
  (2984, 1190, 2, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2985, 1191, 1, FALSE, 'WIN', 6, 0, 'TIME', 4),
  (2986, 1191, 2, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (2987, 1191, 3, TRUE, 'WIN', 8, 7, 'SCORED', 5),
  (2988, 1192, 1, TRUE, 'WIN', 8, 0, 'SCORED', 5),
  (2989, 1192, 2, FALSE, 'LOSS', 3, 8, 'SCORED', 4),
  (2990, 1192, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2991, 1193, 1, FALSE, 'LOSS', 2, 8, 'SCORED', 3),
  (2992, 1193, 2, TRUE, 'LOSS', 7, 8, 'SCORED', 2),
  (2993, 1194, 1, TRUE, 'WIN', 8, 2, 'SCORED', 3),
  (2994, 1194, 2, FALSE, 'WIN', 8, 2, 'SCORED', 4),
  (2995, 1195, 1, FALSE, 'LOSS', 6, 8, 'SCORED', 3),
  (2996, 1195, 2, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (2997, 1195, 3, TRUE, 'WIN', 2, 1, 'CONCESSION', 4),
  (2998, 1196, 1, FALSE, 'WIN', 8, 4, 'SCORED', 3),
  (2999, 1196, 2, FALSE, 'WIN', 8, 3, 'SCORED', 5),
  (3000, 1197, 1, FALSE, 'LOSS', 3, 8, 'SCORED', 3),
  (3001, 1197, 2, TRUE, 'WIN', 8, 6, 'SCORED', 1),
  (3002, 1197, 3, TRUE, 'WIN', 8, 1, 'SCORED', 3),
  (3003, 1198, 1, TRUE, 'WIN', 8, 7, 'SCORED', 2),
  (3004, 1198, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (3005, 1199, 1, FALSE, 'LOSS', 5, 8, 'SCORED', 2),
  (3006, 1199, 2, TRUE, 'LOSS', 6, 8, 'SCORED', NULL),
  (3007, 1200, 1, TRUE, 'LOSS', 5, 8, 'SCORED', 3),
  (3008, 1200, 2, TRUE, 'WIN', 8, 0, 'SCORED', 4),
  (3009, 1200, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3),
  (3010, 1201, 1, FALSE, 'WIN', 8, 1, 'SCORED', 3),
  (3011, 1201, 2, FALSE, 'WIN', 8, 0, 'SCORED', 5),
  (3012, 1202, 1, TRUE, 'WIN', 8, 2, 'SCORED', 4),
  (3013, 1202, 2, FALSE, 'WIN', 8, 6, 'SCORED', 3),
  (3014, 1203, 1, TRUE, 'LOSS', 6, 8, 'SCORED', 3),
  (3015, 1203, 2, TRUE, 'LOSS', 0, 8, 'SCORED', 4),
  (3016, 1204, 1, FALSE, 'WIN', 8, 6, 'SCORED', 4),
  (3017, 1204, 2, FALSE, 'WIN', 8, 1, 'SCORED', 4),
  (3018, 1205, 1, FALSE, 'WIN', 8, 5, 'SCORED', 4),
  (3019, 1205, 2, FALSE, 'WIN', 8, 3, 'SCORED', 2);

INSERT INTO games
  (id, match_id, game_no, on_play, result, player_score,
   opponent_score, end_reason, starting_hand_quality)
VALUES
  (3020, 1206, 1, FALSE, 'LOSS', 0, 8, 'SCORED', 3),
  (3021, 1206, 2, TRUE, 'WIN', 0, 0, 'TIME', 4),
  (3022, 1206, 3, TRUE, 'LOSS', 2, 8, 'SCORED', 3),
  (3023, 1207, 1, FALSE, 'WIN', 8, 3, 'SCORED', 3),
  (3024, 1207, 2, FALSE, 'WIN', 2, 6, 'CONCESSION', NULL),
  (3025, 1208, 1, TRUE, 'WIN', 8, 2, 'SCORED', NULL),
  (3026, 1208, 2, FALSE, 'LOSS', 6, 8, 'SCORED', 2),
  (3027, 1208, 3, TRUE, 'WIN', 8, 5, 'SCORED', 3);

-- --- Sideboarding ------------------------------------------------------
INSERT INTO game_card_changes (game_id, card_id, direction, quantity)
SELECT v.a, c.id, v.b, v.c FROM (
  SELECT 370 AS a, 'Decree of Unity' AS nm, 'IN' AS b, 1 AS c
  UNION ALL SELECT 370, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 372, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 372, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 372, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 372, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 374, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 374, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 374, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 374, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 374, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 374, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 375, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 375, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 377, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 377, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 377, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 377, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 379, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 379, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 381, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 381, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 382, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 382, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 382, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 382, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 384, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 384, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 384, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 384, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 385, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 385, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 387, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 387, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 389, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 389, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 389, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 389, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 391, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 391, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 391, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 391, 'Cleave', 'OUT', 1
  UNION ALL SELECT 393, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 393, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 395, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 395, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 395, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 395, 'Cleave', 'OUT', 1
  UNION ALL SELECT 397, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 397, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 400, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 400, 'Cleave', 'OUT', 2
  UNION ALL SELECT 402, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 402, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 406, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 406, 'Inferna', 'OUT', 2
  UNION ALL SELECT 406, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 406, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 410, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 410, 'Inferna', 'OUT', 2
  UNION ALL SELECT 411, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 411, 'Cleave', 'OUT', 1
  UNION ALL SELECT 411, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 411, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 415, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 415, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 415, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 415, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 417, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 417, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 419, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 419, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 420, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 420, 'Cleave', 'OUT', 1
  UNION ALL SELECT 420, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 420, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 420, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 420, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 424, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 424, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 424, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 424, 'Inferna', 'OUT', 1
  UNION ALL SELECT 426, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 426, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 426, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 426, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 427, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 427, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 427, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 427, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 429, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 429, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 430, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 430, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 430, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 430, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 432, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 432, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 432, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 432, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 434, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 434, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 434, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 434, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 435, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 435, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 437, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 437, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 438, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 438, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 440, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 440, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 440, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 440, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 442, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 442, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 442, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 442, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 444, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 444, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 444, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 444, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 444, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 444, 'Inferna', 'OUT', 1
  UNION ALL SELECT 445, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 445, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 445, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 445, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 445, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 445, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 447, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 447, 'Inferna', 'OUT', 1
  UNION ALL SELECT 447, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 447, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 447, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 447, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 450, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 450, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 451, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 451, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 453, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 453, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 454, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 454, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 454, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 454, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 456, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 456, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 456, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 456, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 459, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 459, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 459, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 459, 'Inferna', 'OUT', 2
  UNION ALL SELECT 462, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 462, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 464, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 464, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 464, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 464, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 466, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 466, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 467, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 467, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 467, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 467, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 469, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 469, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 470, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 470, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 470, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 470, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 470, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 470, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 472, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 472, 'Inferna', 'OUT', 1
  UNION ALL SELECT 474, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 474, 'Inferna', 'OUT', 2
  UNION ALL SELECT 477, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 477, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 477, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 477, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 480, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 480, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 480, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 480, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 480, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 480, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 482, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 482, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 482, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 482, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 484, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 484, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 484, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 484, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 485, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 485, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 485, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 485, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 487, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 487, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 487, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 487, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 489, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 489, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 490, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 490, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 490, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 490, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 494, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 494, 'Cleave', 'OUT', 1
  UNION ALL SELECT 494, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 494, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 499, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 499, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 502, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 502, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 503, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 503, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 505, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 505, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 507, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 507, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 510, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 510, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 512, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 512, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 514, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 514, 'Cleave', 'OUT', 2
  UNION ALL SELECT 514, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 514, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 516, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 516, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 520, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 520, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 522, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 522, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 523, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 523, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 523, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 523, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 523, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 523, 'Inferna', 'OUT', 2
  UNION ALL SELECT 525, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 525, 'Inferna', 'OUT', 1
  UNION ALL SELECT 525, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 525, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 525, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 525, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 526, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 526, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 526, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 526, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 528, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 528, 'Cleave', 'OUT', 2
  UNION ALL SELECT 528, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 528, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 529, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 529, 'Cleave', 'OUT', 1
  UNION ALL SELECT 529, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 529, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 529, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 529, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 531, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 531, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 531, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 531, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 532, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 532, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 534, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 534, 'Cleave', 'OUT', 1
  UNION ALL SELECT 536, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 536, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 538, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 538, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 539, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 539, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 539, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 539, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 541, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 541, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 542, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 542, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 542, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 542, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 542, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 542, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 544, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 544, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 544, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 544, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 545, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 545, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 547, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 547, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 548, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 548, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 548, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 548, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 550, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 550, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 550, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 550, 'Cleave', 'OUT', 2
  UNION ALL SELECT 550, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 550, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 551, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 551, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 553, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 553, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 554, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 554, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 554, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 554, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 560, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 560, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 562, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 562, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 563, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 563, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 563, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 563, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 563, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 563, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 565, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 565, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 565, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 565, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 567, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 567, 'Inferna', 'OUT', 1
  UNION ALL SELECT 567, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 567, 'Cleave', 'OUT', 2
  UNION ALL SELECT 568, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 568, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 570, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 570, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 571, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 571, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 573, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 573, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 573, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 573, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 576, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 576, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 578, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 578, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 581, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 581, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 584, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 584, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 586, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 586, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 589, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 589, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 589, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 589, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 592, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 592, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 592, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 592, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 596, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 596, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 598, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 598, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 598, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 598, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 601, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 601, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 603, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 603, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 604, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 604, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 604, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 604, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 604, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 604, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 606, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 606, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 606, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 606, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 606, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 606, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 607, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 607, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 609, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 609, 'Inferna', 'OUT', 2
  UNION ALL SELECT 609, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 609, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 611, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 611, 'Cleave', 'OUT', 1
  UNION ALL SELECT 611, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 611, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 613, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 613, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 615, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 615, 'Cleave', 'OUT', 1
  UNION ALL SELECT 617, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 617, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 617, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 617, 'Cleave', 'OUT', 2
) v JOIN cards c ON c.name = v.nm;

INSERT INTO game_card_changes (game_id, card_id, direction, quantity)
SELECT v.a, c.id, v.b, v.c FROM (
  SELECT 618 AS a, 'Forge of the Future' AS nm, 'IN' AS b, 1 AS c
  UNION ALL SELECT 618, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 618, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 618, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 620, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 620, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 620, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 620, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 622, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 622, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 622, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 622, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 624, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 624, 'Cleave', 'OUT', 1
  UNION ALL SELECT 624, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 624, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 628, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 628, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 630, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 630, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 630, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 630, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 632, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 632, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 632, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 632, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 632, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 632, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 634, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 634, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 635, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 635, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 635, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 635, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 637, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 637, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 637, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 637, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 637, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 637, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 638, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 638, 'Cleave', 'OUT', 2
  UNION ALL SELECT 640, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 640, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 643, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 643, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 646, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 646, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 646, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 646, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 648, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 648, 'Inferna', 'OUT', 2
  UNION ALL SELECT 648, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 648, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 651, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 651, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 651, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 651, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 654, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 654, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 656, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 656, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 658, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 658, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 658, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 658, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 660, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 660, 'Cleave', 'OUT', 1
  UNION ALL SELECT 660, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 660, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 664, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 664, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 666, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 666, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 666, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 666, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 666, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 666, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 669, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 669, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 669, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 669, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 670, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 670, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 672, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 672, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 673, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 673, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 675, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 675, 'Inferna', 'OUT', 1
  UNION ALL SELECT 675, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 675, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 675, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 675, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 679, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 679, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 681, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 681, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 681, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 681, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 681, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 681, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 686, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 686, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 688, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 688, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 688, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 688, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 690, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 690, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 692, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 692, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 692, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 692, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 693, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 693, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 695, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 695, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1031, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1031, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1031, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1031, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1032, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1032, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1035, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1035, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1035, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1035, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1037, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1037, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1042, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1042, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1042, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1042, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1042, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1042, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1043, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1043, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1043, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1043, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1045, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1045, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1045, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1045, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1047, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1047, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1049, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1049, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1050, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1050, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1053, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1053, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 1
  UNION ALL SELECT 1053, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1053, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1055, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1055, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1055, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1055, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1056, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1056, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1058, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1058, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1058, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1058, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1061, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1061, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1061, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1061, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1064, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1064, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1064, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1064, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1068, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1068, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1068, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1068, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1071, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1071, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1071, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1071, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1073, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1073, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1075, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1075, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1076, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1076, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1076, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1076, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1080, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1080, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1081, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1081, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1083, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1083, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1088, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1088, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1088, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1088, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1089, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1089, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1089, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1089, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1089, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1089, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1091, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1091, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1091, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1091, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1093, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1093, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1094, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1094, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1094, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1094, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1100, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1100, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1102, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1102, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1102, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1102, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1103, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1103, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1103, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1103, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1106, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1106, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1106, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1106, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1108, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1108, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1108, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1108, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1109, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1109, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1109, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1109, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1111, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1111, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1111, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1111, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1112, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1112, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1112, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1112, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1114, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1114, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1114, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1114, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1115, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1115, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1117, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1117, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1119, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1119, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1120, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1120, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1122, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1122, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1123, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1123, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 1
  UNION ALL SELECT 1127, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1127, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1129, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1129, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1133, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1133, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1135, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1135, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1135, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1135, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1137, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1137, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1137, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1137, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1138, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1138, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1138, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1138, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1140, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1140, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1142, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1142, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1142, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1142, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1142, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1142, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1146, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1146, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1149, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1149, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1149, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1149, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1151, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1151, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1153, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1153, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1153, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1153, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1155, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1155, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1157, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1157, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1157, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1157, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1159, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1159, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1159, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1159, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1161, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1161, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1161, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1161, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1162, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1162, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1162, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1162, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1164, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1164, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1164, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1164, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1166, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1166, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1166, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1166, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1167, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1167, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1171, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1171, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1172, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1172, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1174, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1174, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1174, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1174, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1176, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1176, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1179, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1179, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1180, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1180, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1183, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1183, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1185, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1185, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1188, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1188, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1189, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1189, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1189, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1189, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1191, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1191, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1191, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1191, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1196, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1196, 'Sandstone Chimera', 'OUT', 2
  UNION ALL SELECT 1197, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1197, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1197, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1197, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1199, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1199, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1199, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1199, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1199, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1199, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1201, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1201, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1202, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1202, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1204, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1204, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1205, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1205, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1205, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1205, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1205, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1205, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1207, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1207, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1209, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1209, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1212, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1212, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1213, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1213, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1217, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1217, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1219, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1219, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1219, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1219, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1220, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1220, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1220, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1220, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1222, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1222, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1224, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1224, 'Sandstone Chimera', 'OUT', 2
) v JOIN cards c ON c.name = v.nm;

INSERT INTO game_card_changes (game_id, card_id, direction, quantity)
SELECT v.a, c.id, v.b, v.c FROM (
  SELECT 1227 AS a, 'Brittle Steel' AS nm, 'IN' AS b, 2 AS c
  UNION ALL SELECT 1227, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1230, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1230, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1230, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1230, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1232, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1232, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1232, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1232, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1233, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1233, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1233, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1233, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1235, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1235, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1235, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1235, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1236, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1236, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1241, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1241, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1243, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1243, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1244, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1244, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1246, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1246, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1248, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1248, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1249, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1249, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1249, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1249, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1253, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1253, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1254, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1254, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1254, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1254, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1256, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1256, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1258, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1258, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1258, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1258, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1259, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1259, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1259, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1259, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1263, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1263, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1263, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1263, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1264, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1264, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1264, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1264, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1266, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1266, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1267, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1267, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1269, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1269, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1270, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1270, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1270, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1270, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1270, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1270, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1272, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1272, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1272, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1272, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1273, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1273, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1273, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1273, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1273, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1273, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1275, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1275, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1275, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1275, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1275, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1275, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1276, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1276, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1276, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1276, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1278, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1278, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1278, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1278, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1279, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1279, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1281, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1281, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1281, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1281, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1283, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1283, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1283, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1283, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1288, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1288, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1293, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1293, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1293, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1293, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1295, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1295, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1295, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1295, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1296, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1296, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1296, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1296, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1298, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1298, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1302, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1302, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1302, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1302, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1302, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1302, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1305, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1305, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1305, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1305, 'Noxus Hopeful', 'OUT', 2
  UNION ALL SELECT 1306, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1306, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1308, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1308, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1310, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1310, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1310, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1310, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1315, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1315, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1316, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1316, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1320, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1320, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1322, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1322, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1322, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1322, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1322, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1322, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1324, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1324, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1326, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1326, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1327, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1327, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1327, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1327, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1329, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1329, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1330, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1330, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1330, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1330, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1332, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1332, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1333, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1333, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1337, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1337, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1338, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1338, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1340, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1340, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1341, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1341, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1343, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1343, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1343, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1343, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1346, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1346, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1346, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1346, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1346, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1346, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1347, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1347, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1347, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1347, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1349, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1349, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 1
  UNION ALL SELECT 1349, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1349, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1350, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1350, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1350, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1350, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1352, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1352, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1352, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1352, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 1
  UNION ALL SELECT 1354, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1354, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1354, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1354, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1355, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1355, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1357, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1357, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1357, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1357, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1358, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1358, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1361, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1361, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1361, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1361, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1361, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1361, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1363, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1363, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1363, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1363, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1364, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1364, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1367, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1367, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1367, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1367, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1371, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1371, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1371, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1371, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1371, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1371, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1372, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1372, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1372, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1372, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1374, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1374, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1374, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1374, 'Sandstone Chimera', 'OUT', 1
  UNION ALL SELECT 1376, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1376, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1376, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1376, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 2
  UNION ALL SELECT 1378, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1378, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1378, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1378, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1379, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1379, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1381, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1381, 'Ahri - Alluring (Launch Exclusive)', 'OUT', 1
  UNION ALL SELECT 1381, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1381, 'Noxus Hopeful', 'OUT', 1
  UNION ALL SELECT 1383, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1383, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1384, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1384, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1384, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1384, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1386, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1386, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1386, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1386, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1386, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1386, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1704, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1704, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1704, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1704, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1705, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1705, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1707, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1707, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1707, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1707, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1708, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1708, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1708, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1708, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1710, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1710, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1710, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1710, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1711, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1711, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1713, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1713, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1714, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1714, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1716, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1716, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1716, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1716, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1717, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1717, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1719, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1719, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1719, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1719, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1719, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1719, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1720, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1720, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1722, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1722, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1722, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1722, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 1724, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1724, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1724, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1724, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1725, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1725, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1728, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1728, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1728, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1728, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1730, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1730, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1731, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1731, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1731, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1731, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1733, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1733, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1733, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1733, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1735, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1735, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1737, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1737, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1737, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1737, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1737, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1737, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1738, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1738, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1738, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1738, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1740, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1740, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1742, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1742, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1743, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1743, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1745, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1745, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1746, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1746, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1750, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1750, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1750, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1750, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1751, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1751, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1753, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1753, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1753, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1753, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1753, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1753, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1756, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1756, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1757, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1757, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1759, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1759, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1760, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1760, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1760, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1760, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1764, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1764, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1767, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1767, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1769, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1769, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1769, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1769, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1769, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1769, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1771, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1771, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1771, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1771, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1774, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1774, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1774, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1774, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1774, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1774, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1778, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1778, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1778, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1778, 'Escaped Grayback', 'OUT', 1
) v JOIN cards c ON c.name = v.nm;

INSERT INTO game_card_changes (game_id, card_id, direction, quantity)
SELECT v.a, c.id, v.b, v.c FROM (
  SELECT 1780 AS a, 'Imperial Decree' AS nm, 'IN' AS b, 2 AS c
  UNION ALL SELECT 1780, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1784, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1784, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1785, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1785, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1787, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1787, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1787, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1787, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1788, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1788, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1790, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1790, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1790, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1790, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1791, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1791, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1793, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1793, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1793, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1793, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1800, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1800, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1802, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1802, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1802, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1802, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1803, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1803, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1803, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1803, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1807, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1807, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1811, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1811, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 1811, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1811, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1814, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1814, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1816, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1816, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1816, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1816, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1817, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1817, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1819, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1819, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1820, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1820, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1820, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1820, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1822, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1822, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1824, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1824, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1824, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1824, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1824, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1824, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1827, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1827, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1827, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1827, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1828, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1828, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1828, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1828, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1830, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1830, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1830, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1830, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1833, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1833, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1838, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1838, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1838, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1838, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1839, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1839, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1839, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1839, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1839, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1839, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1841, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1841, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1842, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1842, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1842, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1842, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1842, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1842, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1844, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1844, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1845, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1845, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1847, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1847, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 1847, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1847, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1848, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1848, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1850, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1850, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1850, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1850, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 1851, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1851, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1851, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1851, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1853, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1853, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1857, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1857, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1858, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1858, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1860, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1860, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1864, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1864, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1864, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1864, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1866, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1866, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1868, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1868, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1869, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1869, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1871, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1871, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 1871, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1871, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1873, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1873, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1873, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1873, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1875, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1875, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1878, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1878, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1879, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1879, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1881, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1881, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 1881, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1881, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1884, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1884, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1885, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1885, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1885, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1885, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1887, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1887, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1887, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1887, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1889, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1889, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1889, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 1889, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1889, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1889, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1891, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1891, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1891, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1891, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1896, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1896, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1896, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1896, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1900, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1900, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1900, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1900, 'Cleave', 'OUT', 1
  UNION ALL SELECT 1901, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1901, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 1901, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1901, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1901, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1901, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1903, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1903, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1905, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1905, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1905, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1905, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1905, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1905, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1908, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1908, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1910, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1910, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1910, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1910, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1911, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1911, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1911, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1911, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1913, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1913, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1913, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1913, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1913, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1913, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1914, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1914, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 1916, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1916, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1917, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1917, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1917, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1917, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1919, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1919, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1921, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1921, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1922, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1922, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1922, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1922, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1924, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1924, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1924, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1924, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1927, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1927, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1929, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1929, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1929, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1929, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 1936, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1936, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1938, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1938, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1938, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1938, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1940, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1940, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 1940, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1940, 'Blood Rush', 'OUT', 2
  UNION ALL SELECT 1941, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1941, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1941, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1941, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1943, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1943, 'Noxian Emissary', 'OUT', 1
  UNION ALL SELECT 1945, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1945, 'Daring Poro', 'OUT', 1
  UNION ALL SELECT 1946, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1946, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1946, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1946, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1948, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1948, 'Undertitan', 'OUT', 2
  UNION ALL SELECT 1948, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1948, 'Inferna', 'OUT', 1
  UNION ALL SELECT 1949, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1949, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1951, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1951, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 1953, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1953, 'Vi - Peacekeeper', 'OUT', 1
  UNION ALL SELECT 1953, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1953, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1956, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1956, 'Carrion Dredger', 'OUT', 1
  UNION ALL SELECT 1958, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 1958, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1960, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1960, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 1963, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 1963, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1963, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1963, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1965, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1965, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1966, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1966, 'Inferna', 'OUT', 2
  UNION ALL SELECT 1972, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1972, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1972, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1972, 'Ashe - Focused', 'OUT', 1
  UNION ALL SELECT 1976, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1976, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 1976, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1976, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 1978, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 1978, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1980, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 1980, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1982, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1982, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 1984, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 1984, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 1986, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 1986, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 1987, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1987, 'Cleave', 'OUT', 2
  UNION ALL SELECT 1989, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 1989, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1989, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 1989, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 1989, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1989, 'Blood Rush', 'OUT', 1
  UNION ALL SELECT 1990, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 1990, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 1992, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1992, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 1994, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1994, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 1995, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1995, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 1995, 'Ferrous Forerunner', 'IN', 2
  UNION ALL SELECT 1995, 'Escaped Grayback', 'OUT', 2
  UNION ALL SELECT 1997, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 1997, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 1997, 'Ferrous Forerunner', 'IN', 1
  UNION ALL SELECT 1997, 'Falling Star', 'OUT', 1
  UNION ALL SELECT 1999, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 1999, 'Cleave', 'OUT', 2
  UNION ALL SELECT 2000, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 2000, 'Void Rush', 'OUT', 1
  UNION ALL SELECT 2000, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 2000, 'Cleave', 'OUT', 2
  UNION ALL SELECT 2002, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 2002, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 2002, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 2002, 'Vi - Peacekeeper', 'OUT', 2
  UNION ALL SELECT 2004, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 2004, 'Faithful Manufactor', 'OUT', 1
  UNION ALL SELECT 2006, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 2006, 'Undertitan', 'OUT', 1
  UNION ALL SELECT 2011, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 2011, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 2012, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 2012, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 2014, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 2014, 'Divining Shells', 'OUT', 1
  UNION ALL SELECT 2016, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 2016, 'Void Rush', 'OUT', 2
  UNION ALL SELECT 2016, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 2016, 'Pyke - Dockside Butcher', 'OUT', 2
  UNION ALL SELECT 2018, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 2018, 'Carrion Dredger', 'OUT', 2
  UNION ALL SELECT 2019, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 2019, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 2019, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 2019, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 2021, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 2021, 'Noxian Emissary', 'OUT', 2
  UNION ALL SELECT 2022, 'Thermo Beam', 'IN', 2
  UNION ALL SELECT 2022, 'Hidden Blade', 'OUT', 2
  UNION ALL SELECT 2022, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 2022, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 2022, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 2022, 'Falling Star', 'OUT', 2
  UNION ALL SELECT 2024, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 2024, 'Ashe - Focused', 'OUT', 2
  UNION ALL SELECT 2025, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 2025, 'Inferna', 'OUT', 1
  UNION ALL SELECT 2025, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 2025, 'Daring Poro', 'OUT', 2
  UNION ALL SELECT 2027, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 2027, 'Cull the Weak', 'OUT', 2
  UNION ALL SELECT 2029, 'Forge of the Future', 'IN', 2
  UNION ALL SELECT 2029, 'Divining Shells', 'OUT', 2
  UNION ALL SELECT 2029, 'Imperial Decree', 'IN', 1
  UNION ALL SELECT 2029, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 2029, 'Hextech Ray', 'IN', 2
  UNION ALL SELECT 2029, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 2031, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 2031, 'Pyke - Dockside Butcher', 'OUT', 1
  UNION ALL SELECT 2031, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 2031, 'Hidden Blade', 'OUT', 1
  UNION ALL SELECT 2035, 'Decree of Unity', 'IN', 1
  UNION ALL SELECT 2035, 'Inferna', 'OUT', 1
  UNION ALL SELECT 2037, 'Thermo Beam', 'IN', 1
  UNION ALL SELECT 2037, 'Cull the Weak', 'OUT', 1
  UNION ALL SELECT 2037, 'Decree of Unity', 'IN', 2
  UNION ALL SELECT 2037, 'Cleave', 'OUT', 2
  UNION ALL SELECT 2040, 'Forge of the Future', 'IN', 1
  UNION ALL SELECT 2040, 'Escaped Grayback', 'OUT', 1
  UNION ALL SELECT 2042, 'Brittle Steel', 'IN', 2
  UNION ALL SELECT 2042, 'Inferna', 'OUT', 2
  UNION ALL SELECT 2042, 'Imperial Decree', 'IN', 2
  UNION ALL SELECT 2042, 'Faithful Manufactor', 'OUT', 2
  UNION ALL SELECT 2044, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 2044, 'Inferna', 'OUT', 1
) v JOIN cards c ON c.name = v.nm;
