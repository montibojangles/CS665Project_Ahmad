-- =====================================================================
-- 02_lookups.sql -- reference data
--
--   01_schema.sql   DDL
--   02_lookups.sql  this file
--   03_cards.sql    GENERATED catalogue (characters + cards + domains)
--   04_sample.sql   decks, events, matches, games
--
-- Load (after 01_schema.sql):
--   mysql -u root -p < project/schemas/02_lookups.sql
-- =====================================================================

USE riftbound;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE game_card_changes;
TRUNCATE TABLE games;
TRUNCATE TABLE matches;
TRUNCATE TABLE events;
TRUNCATE TABLE deck_version_cards;
TRUNCATE TABLE deck_versions;
TRUNCATE TABLE decks;
TRUNCATE TABLE card_domains;
TRUNCATE TABLE cards;
TRUNCATE TABLE characters;
TRUNCATE TABLE card_types;
TRUNCATE TABLE card_supertypes;
TRUNCATE TABLE zones;
TRUNCATE TABLE domains;
TRUNCATE TABLE archetypes;
SET FOREIGN_KEY_CHECKS = 1;


-- --- Domains ---------------------------------------------------------
-- Six real domains plus Colorless. CONFIRMED against the catalogue: 76
-- cards are Colorless (all 71 Battlefields, 1 Gear, 4 Units) and it never
-- co-occurs with a real domain. Without this row the card import FK-fails.
INSERT INTO domains (id, name) VALUES
  (1,'Fury'), (2,'Calm'), (3,'Mind'), (4,'Body'), (5,'Chaos'), (6,'Order'),
  (7,'Colorless');

-- --- Card types ------------------------------------------------------
-- SIX types. Champion is NOT among them -- it is a supertype (see below).
-- Order matters: ck_cards_legend hardcodes Legend = 1.
INSERT INTO card_types (id, name) VALUES
  (1,'Legend'), (2,'Unit'), (3,'Spell'),
  (4,'Gear'), (5,'Battlefield'), (6,'Rune');

-- --- Card supertypes -------------------------------------------------
-- Orthogonal to type. 403 printings carry Champion: 376 of them are Units
-- and 27 are Legends, which is precisely why Champion cannot be a type.
-- Order matters: ck_cards_champion hardcodes Champion = 1.
INSERT INTO card_supertypes (id, name) VALUES
  (1,'Champion'), (2,'Signature'), (3,'Token'), (4,'Basic');

-- --- Zones -----------------------------------------------------------
-- Zones are the VARIABLE-LENGTH deck sections only. The legend and the
-- chosen champion are single mandatory cards that constrain each other, so
-- they live as columns on deck_versions, not as rows here.
--
-- Confirmed rules:
--   MAIN         exactly 39, max 3 of any one card
--   BATTLEFIELD  exactly 3, 1 of each
--   RUNE         exactly 12, no per-card cap
--   SIDEBOARD    up to 10, max 3 of any one card
-- A legal deck is therefore 39 main + 1 chosen champion = 40.
INSERT INTO zones (id, code, name, max_copies, min_total, max_total) VALUES
  (1,'MAIN',        'Main deck',    3,    39, 39),
  (2,'BATTLEFIELD', 'Battlefields', 1,     3,  3),
  (3,'RUNE',        'Runes',        NULL, 12, 12),
  (4,'SIDEBOARD',   'Sideboard',    3,     0, 10);

INSERT INTO archetypes (id, name) VALUES
  (1,'Aggro'), (2,'Midrange'), (3,'Control'), (4,'Combo'), (5,'Unknown');

