-- =====================================================================
-- 04_sample.sql -- development sample data
--
-- Purpose: enough rows to make every join and every stats query return
-- something. NOT the demo dataset -- Phase 6 generates a few thousand
-- realistic matches. Keep this file small and hand-editable.
--
-- Two real decklists from Piltover Archive:
--   Deck 1  Azir - Emperor of the Sands   (Calm / Order)   no sideboard
--   Deck 2  Rek''Sai - Void Burrower       (Fury / Order)   10-card sideboard
--
-- They share three cards (Hidden Blade, Trifarian War Camp, Order Rune),
-- which is the point of a single normalised `cards` table.
--
-- CARDS ARE REFERENCED BY NAME, NOT BY ID. The catalogue in 03_cards.sql
-- is generated, so its ids move whenever a new set is imported; names are
-- the stable identity (uq_cards_name). Every lookup below is an inner
-- join, so a card that is missing or renamed loses the row rather than
-- inserting a wrong one -- run the verification queries at the bottom.
--
-- Load (after 03_cards.sql):
--   mysql -u root -p < project/schemas/04_sample.sql
-- =====================================================================

USE riftbound;

-- =====================================================================
-- Deck 1 -- Azir Calm/Order, two versions (Decision 1b)
-- =====================================================================
INSERT INTO decks (id, name) VALUES (1, 'Azir Calm/Order');

INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 1, 1, 1, ch.id, lg.id, cp.id, 'Piltover Archive list, as pulled.', '2026-09-01 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';

INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 2, 1, 2, ch.id, lg.id, cp.id, '-1 Hand Hammer, +1 En Garde after week 1.', '2026-09-15 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Azir - Emperor of the Sands'
JOIN cards cp ON cp.name = 'Azir - Sovereign'
WHERE ch.name = 'Azir';

-- v1 -- the list exactly as given. 39 main, no sideboard.
INSERT INTO deck_version_cards (deck_version_id, card_id, zone_id, quantity)
SELECT v.dv, c.id, v.zone, v.qty FROM (
  SELECT 1 AS dv, 'Defy' AS nm, 1 AS zone, 3 AS qty
  UNION ALL SELECT 1, 'Discipline', 1, 3
  UNION ALL SELECT 1, 'Hidden Blade', 1, 3
  UNION ALL SELECT 1, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 1, 'Brutalizer', 1, 3
  UNION ALL SELECT 1, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 1, 'Guards!', 1, 3
  UNION ALL SELECT 1, 'B.F. Sword', 1, 3
  UNION ALL SELECT 1, 'Arise!', 1, 3
  UNION ALL SELECT 1, 'Soul Sword', 1, 3
  UNION ALL SELECT 1, 'Back Off', 1, 3
  UNION ALL SELECT 1, 'En Garde', 1, 2
  UNION ALL SELECT 1, 'Deathgrip', 1, 2
  UNION ALL SELECT 1, 'Hand Hammer', 1, 1
  UNION ALL SELECT 1, 'Kennen, Keeper of Balance', 1, 1   -- Kennen is a Champion card sitting in MAIN, not the chosen champion
  UNION ALL SELECT 1, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 1, 'Hall of Legends', 2, 1
  UNION ALL SELECT 1, 'Seat of Power', 2, 1
  UNION ALL SELECT 1, 'Calm Rune', 3, 7
  UNION ALL SELECT 1, 'Order Rune', 3, 5
) v JOIN cards c ON c.name = v.nm;

-- v2 -- Hand Hammer out, third En Garde in
INSERT INTO deck_version_cards (deck_version_id, card_id, zone_id, quantity)
SELECT v.dv, c.id, v.zone, v.qty FROM (
  SELECT 2 AS dv, 'Defy' AS nm, 1 AS zone, 3 AS qty
  UNION ALL SELECT 2, 'Discipline', 1, 3
  UNION ALL SELECT 2, 'Hidden Blade', 1, 3
  UNION ALL SELECT 2, 'Doran''s Shield', 1, 3
  UNION ALL SELECT 2, 'Brutalizer', 1, 3
  UNION ALL SELECT 2, 'Eye of the Herald', 1, 3
  UNION ALL SELECT 2, 'Guards!', 1, 3
  UNION ALL SELECT 2, 'B.F. Sword', 1, 3
  UNION ALL SELECT 2, 'Arise!', 1, 3
  UNION ALL SELECT 2, 'Soul Sword', 1, 3
  UNION ALL SELECT 2, 'Back Off', 1, 3
  UNION ALL SELECT 2, 'En Garde', 1, 3
  UNION ALL SELECT 2, 'Deathgrip', 1, 2
  UNION ALL SELECT 2, 'Kennen, Keeper of Balance', 1, 1
  UNION ALL SELECT 2, 'Trifarian War Camp', 2, 1
  UNION ALL SELECT 2, 'Hall of Legends', 2, 1
  UNION ALL SELECT 2, 'Seat of Power', 2, 1
  UNION ALL SELECT 2, 'Calm Rune', 3, 7
  UNION ALL SELECT 2, 'Order Rune', 3, 5
) v JOIN cards c ON c.name = v.nm;

-- =====================================================================
-- Deck 2 -- Rek'Sai Fury/Order, with its real 10-card sideboard
-- =====================================================================
INSERT INTO decks (id, name) VALUES (2, 'Rek''Sai Fury/Order');

INSERT INTO deck_versions
  (id, deck_id, version_no, character_id, legend_card_id,
   champion_card_id, notes, created_at)
SELECT 3, 2, 1, ch.id, lg.id, cp.id, 'Piltover Archive list, as pulled.', '2026-09-10 18:00:00'
FROM characters ch
JOIN cards lg ON lg.name = 'Rek''sai - Void Burrower'
JOIN cards cp ON cp.name = 'Rek''Sai - Breacher'
WHERE ch.name = 'Rek''Sai';

-- main 39 / battlefields 3 / runes 12 / sideboard 10
INSERT INTO deck_version_cards (deck_version_id, card_id, zone_id, quantity)
SELECT v.dv, c.id, v.zone, v.qty FROM (
  SELECT 3 AS dv, 'Noxus Hopeful' AS nm, 1 AS zone, 3 AS qty
  UNION ALL SELECT 3, 'Falling Star', 1, 3
  UNION ALL SELECT 3, 'Faithful Manufactor', 1, 3
  UNION ALL SELECT 3, 'Undertitan', 1, 3
  UNION ALL SELECT 3, 'Void Rush', 1, 3
  UNION ALL SELECT 3, 'Inferna', 1, 3
  UNION ALL SELECT 3, 'Carrion Dredger', 1, 3
  UNION ALL SELECT 3, 'Escaped Grayback', 1, 3
  UNION ALL SELECT 3, 'Cleave', 1, 2
  UNION ALL SELECT 3, 'Cull the Weak', 1, 2
  UNION ALL SELECT 3, 'Daring Poro', 1, 2
  UNION ALL SELECT 3, 'Hidden Blade', 1, 2   
  UNION ALL SELECT 3, 'Blood Rush', 1, 2
  UNION ALL SELECT 3, 'Noxian Emissary', 1, 2
  UNION ALL SELECT 3, 'Ashe - Focused', 1, 1   
  UNION ALL SELECT 3, 'Vi - Peacekeeper', 1, 1
  UNION ALL SELECT 3, 'Pyke - Dockside Butcher', 1, 1
  UNION ALL SELECT 3, 'The Candlelit Sanctum', 2, 1
  UNION ALL SELECT 3, 'Trifarian War Camp', 2, 1   
  UNION ALL SELECT 3, 'Forbidding Waste', 2, 1
  UNION ALL SELECT 3, 'Order Rune', 3, 6   
  UNION ALL SELECT 3, 'Fury Rune', 3, 6
  UNION ALL SELECT 3, 'Thermo Beam', 4, 2
  UNION ALL SELECT 3, 'Forge of the Future', 4, 2
  UNION ALL SELECT 3, 'Ferrous Forerunner', 4, 2
  UNION ALL SELECT 3, 'Hextech Ray', 4, 1
  UNION ALL SELECT 3, 'Imperial Decree', 4, 1
  UNION ALL SELECT 3, 'Brittle Steel', 4, 1
  UNION ALL SELECT 3, 'Decree of Unity', 4, 1
) v JOIN cards c ON c.name = v.nm;

-- --- Events ----------------------------------------------------------
INSERT INTO events (id, name, event_date, location, format) VALUES
  (1, 'Locals Week 1', '2026-09-05', 'Game Haven', '1v1'),
  (2, 'Locals Week 3', '2026-09-19', 'Game Haven', '1v1'),
  (3, 'Locals Week 4', '2026-09-26', 'Game Haven', '1v1');


-- --- Matches ---------------------------------------------------------
-- Spread across all three deck versions so "win rate by version" and
-- "win rate by deck" both return multiple rows.
INSERT INTO matches (id, deck_version_id, archetype_id, opponent_note, event_id, round_no, played_at) VALUES
  (1, 1, 1, 'fast starts, no removal',  1, 1,    '2026-09-05 18:30:00'),
  (2, 1, 3, NULL,                       1, 2,    '2026-09-05 19:30:00'),
  (3, 1, 2, 'splashing Order',          1, 3,    '2026-09-05 20:30:00'),
  (4, 2, 1, NULL,                       2, 1,    '2026-09-19 18:30:00'),
  (5, 2, 3, 'heavy late game',          2, 2,    '2026-09-19 19:30:00'),
  (6, 3, 1, NULL,                       3, 1,    '2026-09-26 18:30:00'),
  (7, 3, 3, 'board wipes on 4',         3, 2,    '2026-09-26 19:30:00'),
  (8, 3, 4, 'never saw the combo',   NULL, NULL, '2026-09-28 21:00:00');  -- casual


-- --- Games -----------------------------------------------------------
-- Scores are the race to 8. Match 2 game 2 is a concession at 3-5: nobody
-- reached 8, which is why `result` is stored and not derived from scores.
-- starting_hand_quality is 1-5 and deliberately NULL on games 9, 17 and 19,
-- so any query over it has to cope with missing ratings.
INSERT INTO games (id, match_id, game_no, on_play, result, player_score, opponent_score, end_reason, starting_hand_quality) VALUES
  ( 1, 1, 1, TRUE,  'WIN',  8, 4, 'SCORED',     4),
  ( 2, 1, 2, FALSE, 'WIN',  8, 6, 'SCORED',     3),

  ( 3, 2, 1, FALSE, 'LOSS', 5, 8, 'SCORED',     2),
  ( 4, 2, 2, TRUE,  'LOSS', 3, 5, 'CONCESSION', 1),

  ( 5, 3, 1, TRUE,  'WIN',  8, 2, 'SCORED',     5),
  ( 6, 3, 2, FALSE, 'LOSS', 6, 8, 'SCORED',     3),
  ( 7, 3, 3, TRUE,  'WIN',  8, 7, 'SCORED',     4),

  ( 8, 4, 1, TRUE,  'WIN',  8, 3, 'SCORED',     4),
  ( 9, 4, 2, FALSE, 'WIN',  8, 5, 'SCORED',     NULL),

  (10, 5, 1, FALSE, 'LOSS', 4, 8, 'SCORED',     2),
  (11, 5, 2, TRUE,  'WIN',  8, 6, 'SCORED',     4),
  (12, 5, 3, FALSE, 'LOSS', 7, 8, 'TIME',       3),

  (13, 6, 1, TRUE,  'WIN',  8, 1, 'SCORED',     5),
  (14, 6, 2, FALSE, 'WIN',  8, 4, 'SCORED',     4),

  (15, 7, 1, FALSE, 'WIN',  8, 5, 'SCORED',     3),
  (16, 7, 2, TRUE,  'LOSS', 6, 8, 'SCORED',     2),
  (17, 7, 3, FALSE, 'WIN',  8, 7, 'SCORED',     NULL),

  (18, 8, 1, TRUE,  'LOSS', 2, 8, 'SCORED',     1),
  (19, 8, 2, FALSE, 'LOSS', 5, 8, 'SCORED',     NULL);


-- --- Sideboarding ----------------------------------------------------
-- Deck 2 only — deck 1's source list has no sideboard. Games 2 and 3 of a
-- match only; game 1 is pre-board. Every card brought IN is genuinely in
-- that deck version's SIDEBOARD zone, and every card taken OUT is in MAIN.

-- --- Sideboarding ----------------------------------------------------
-- Deck 2 only -- deck 1's source list has no sideboard. Games 2 and 3 of
-- a match only; game 1 is pre-board. Every card brought IN is genuinely
-- in that deck version's SIDEBOARD zone, and every card taken OUT is in
-- MAIN.
INSERT INTO game_card_changes (game_id, card_id, direction, quantity)
SELECT v.g, c.id, v.dir, v.qty FROM (
  SELECT 14 AS g, 'Thermo Beam' AS nm, 'IN' AS dir, 2 AS qty   -- Thermo Beam in
  UNION ALL SELECT 14, 'Daring Poro', 'OUT', 2   -- Daring Poro out
  UNION ALL SELECT 16, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 16, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 16, 'Cleave', 'OUT', 2   -- Cleave out vs Control
  UNION ALL SELECT 17, 'Brittle Steel', 'IN', 1
  UNION ALL SELECT 17, 'Hextech Ray', 'IN', 1
  UNION ALL SELECT 17, 'Cleave', 'OUT', 2
  UNION ALL SELECT 19, 'Ferrous Forerunner', 'IN', 2   -- Ferrous Forerunner in
  UNION ALL SELECT 19, 'Noxian Emissary', 'OUT', 2
) v JOIN cards c ON c.name = v.nm;


-- =====================================================================
-- VERIFICATION -- every name above must have resolved. Expected counts:
--   deck_versions       3
--   deck_version_cards  68  (20 + 19 + 29)
--   game_card_changes   10
-- Any shortfall means a card name no longer matches the catalogue.
-- =====================================================================
-- SELECT
--   (SELECT COUNT(*) FROM deck_versions)      AS deck_versions,
--   (SELECT COUNT(*) FROM deck_version_cards) AS deck_version_cards,
--   (SELECT COUNT(*) FROM game_card_changes)  AS game_card_changes;

