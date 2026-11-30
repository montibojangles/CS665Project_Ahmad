-- =====================================================================
-- Riftbound Stat Tracker — logical schema
-- Target: MySQL 8.4 (the class dialect). 
--
-- Load:
--   mysql -u root -p < project/schemas/01_schema.sql
-- =====================================================================

CREATE DATABASE IF NOT EXISTS riftbound
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE riftbound;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS game_card_changes, games, matches, events, archetypes,
                     deck_version_cards, deck_versions, decks,
                     card_domains, cards, characters, card_types, card_supertypes,
                     zones, domains;
DROP VIEW IF EXISTS match_results;
SET FOREIGN_KEY_CHECKS = 1;


-- ---------------------------------------------------------------------
-- Reference tables
-- Small, slow-changing lookups. Each exists so that the things that
-- reference it can be GROUPed BY reliably 
-- ---------------------------------------------------------------------

-- Six real domains plus 'Colorless'. Colorless is how the source data models
-- a card belonging to no domain (every Battlefield, and a few Units/Gear); it
-- never co-occurs with a real domain. Modelled as a row rather than as "no
-- rows in card_domains", so that domainless is distinguishable from unknown.
CREATE TABLE domains (
  id    TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(20)      NOT NULL,
  UNIQUE KEY uq_domains_name (name)
) ENGINE=InnoDB;


--  Champion is a *supertype* that sits on top of
-- a type — 376 Champions are Units and 27 are Legends. Modelling it as a type
-- made `is_champion` underivable, because a card is both at once.
CREATE TABLE card_types (
  id    TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(30)      NOT NULL,
  UNIQUE KEY uq_card_types_name (name)
) ENGINE=InnoDB;

-- Supertype is orthogonal to type: Champion, Signature, Token, Basic.
-- Most cards have none, hence the NULL on cards.supertype_id.
CREATE TABLE card_supertypes (
  id    TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(30)      NOT NULL,
  UNIQUE KEY uq_card_supertypes_name (name)
) ENGINE=InnoDB;

-- The character a card depicts (Azir, Rek'Sai, Kennen...). NULL for cards
-- that aren't a character.
--
-- This table exists for one reason: a deck's chosen champion must be the
-- same character as its legend. Without a character entity, that rule can
-- only be checked by string-matching card names
CREATE TABLE characters (
  id    SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(50)       NOT NULL,
  UNIQUE KEY uq_characters_name (name)
) ENGINE=InnoDB;

-- cards live outside the main deck and they matter.
-- Rather than a table per section we will use one lookup + a zone_id on the junction.
--
-- Only the variable-length sections are zones. The legend and the chosen
-- champion are exactly one card each AND constrain one another, so they
-- are columns on deck_versions instead 
--
-- max_copies / min_total / max_total record the deckbuilding rules per
-- zone. Two shapes of rule exist and both must be expressible:
--   exactly N  -> min_total = max_total  (12 runes, 3 battlefields)
--   up to N    -> min_total = 0          (sideboard, 0-10)
CREATE TABLE zones (
  id              TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code            VARCHAR(20)      NOT NULL,
  name            VARCHAR(40)      NOT NULL,
  max_copies      TINYINT UNSIGNED NULL,   -- NULL = no per-card cap
  min_total       TINYINT UNSIGNED NULL,   -- NULL = no lower bound
  max_total       TINYINT UNSIGNED NULL,   -- NULL = no upper bound
  UNIQUE KEY uq_zones_code (code),
  CONSTRAINT ck_zones_totals CHECK (min_total IS NULL OR max_total IS NULL
                                    OR min_total <= max_total)
) ENGINE=InnoDB;

-- archetype lookup, plus a free-text note on `matches`.
CREATE TABLE archetypes (
  id         SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(60)       NOT NULL,
  is_active  BOOLEAN           NOT NULL DEFAULT TRUE,  -- retire, don't delete
  UNIQUE KEY uq_archetypes_name (name)
) ENGINE=InnoDB;


-- ---------------------------------------------------------------------
-- Card catalogue
-- bundled card data plus user-entered cards.
-- `is_user_created` is what lets a later bundled import leave your
-- hand-typed cards alone.
--
-- DELIBERATE DENORMALISATION: is_legend and is_champion duplicate
-- information already held in card_type_id. They exist so that
-- deck_versions can enforce "the legend must be a Legend card" and "the
-- champion must be a Champion card" with foreign keys rather than
-- triggers. The two CHECKs below tie each flag to card_type_id 
--
-- Cost: two columns and three extra indexes.
-- Benefit: three domain rules the application cannot violate by accident.
-- ---------------------------------------------------------------------

CREATE TABLE cards (
  id                INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name              VARCHAR(100)      NOT NULL,
  card_type_id      TINYINT UNSIGNED  NOT NULL,
  supertype_id      TINYINT UNSIGNED  NULL,   -- NULL = no supertype (most cards)
  character_id      SMALLINT UNSIGNED NULL,   -- NULL = not a character card
  -- Representative printing only, NOT identity. A card is one gameplay
  -- entity; alternate art / signature / overnumbered / metal versions are
  -- the same card and are collapsed on import. See uq_cards_name.
  set_code          VARCHAR(10)       NULL,
  collector_number  VARCHAR(10)       NULL,
  energy_cost       TINYINT UNSIGNED  NULL,
  might             TINYINT UNSIGNED  NULL,
  rules_text        TEXT              NULL,
  is_legend         BOOLEAN           NOT NULL DEFAULT FALSE,
  is_champion       BOOLEAN           NOT NULL DEFAULT FALSE,
  is_user_created   BOOLEAN           NOT NULL DEFAULT FALSE,
  created_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,

  -- Identity is the GAMEPLAY card, not the printing. (set_code,
  -- collector_number) was the key here until real data showed it collides
  -- 264 times: variant printings reuse a collector number. The card's name
  -- is the one field that is unique per gameplay entity across all 1451
  -- printings, so it carries identity now.
  UNIQUE KEY uq_cards_name (name),

  -- Targets for the composite foreign keys on deck_versions.
  UNIQUE KEY uq_cards_id_is_legend   (id, is_legend),
  UNIQUE KEY uq_cards_id_is_champion (id, is_champion),
  UNIQUE KEY uq_cards_id_character   (id, character_id),

  CONSTRAINT fk_cards_type      FOREIGN KEY (card_type_id) REFERENCES card_types (id),
  CONSTRAINT fk_cards_supertype FOREIGN KEY (supertype_id) REFERENCES card_supertypes (id),
  CONSTRAINT fk_cards_character FOREIGN KEY (character_id) REFERENCES characters (id),

  CONSTRAINT ck_cards_energy   CHECK (energy_cost IS NULL OR energy_cost <= 20),
  -- Keep the denormalised flags honest.
  --   card_type 1      = Legend  (a TYPE)
  --   card_supertype 1 = Champion (a SUPERTYPE, orthogonal to type)
  -- is_champion used to read (card_type_id = 2), which no real card could
  -- satisfy once Champion moved to supertype. Both flags exist only as FK
  -- targets for deck_versions; these CHECKs stop them drifting.
  CONSTRAINT ck_cards_legend   CHECK (is_legend   = (card_type_id = 1)),
  -- COALESCE, not a bare (supertype_id = 1): supertype_id is NULL on most
  -- cards, (NULL = 1) is NULL, and a NULL CHECK PASSES — which would leave
  -- is_champion completely unconstrained for exactly those cards.
  CONSTRAINT ck_cards_champion CHECK (is_champion = (COALESCE(supertype_id, 0) = 1))
) ENGINE=InnoDB;

-- a legend has two domains; other cards may have one or two.
-- M:N handles every case without a nullable second-domain column.
CREATE TABLE card_domains (
  card_id    INT UNSIGNED     NOT NULL,
  domain_id  TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (card_id, domain_id),
  CONSTRAINT fk_cd_card   FOREIGN KEY (card_id)   REFERENCES cards (id) ON DELETE CASCADE,
  CONSTRAINT fk_cd_domain FOREIGN KEY (domain_id) REFERENCES domains (id)
) ENGINE=InnoDB;


-- ---------------------------------------------------------------------
-- Decks and versions
-- Decision 1(b): decks are mutable *identities*; the card list is immutable
-- per version. A match points at the version, so editing a deck can never
-- rewrite what you played
-- ---------------------------------------------------------------------

CREATE TABLE decks (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name         VARCHAR(80)  NOT NULL,
  created_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_archived  BOOLEAN      NOT NULL DEFAULT FALSE,
  UNIQUE KEY uq_decks_name (name)
) ENGINE=InnoDB;

-- The legend and the chosen champion are columns, not deck_version_cards
-- rows, because each is exactly one card and because they constrain each
-- other. Three rules are enforced here with no trigger and no application
-- code:
--
--   legend must be a Legend card      -> (legend_card_id,   legend_flag)
--   champion must be a Champion card  -> (champion_card_id, champion_flag)
--   both must be the SAME character   -> both pair with character_id
--
-- legend_card_id and champion_card_id
-- each pair with the *same* character_id column, so the row is only
-- accepted if both cards carry that character. Azir's legend with
-- Rek'Sai's champion fails at insert time.
--
-- legend_flag and champion_flag are constant TRUE columns that exist only
-- to supply the second half of their composite keys.
CREATE TABLE deck_versions (
  id                INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  deck_id           INT UNSIGNED      NOT NULL,
  version_no        INT UNSIGNED      NOT NULL,
  character_id      SMALLINT UNSIGNED NOT NULL,
  legend_card_id    INT UNSIGNED      NOT NULL,
  champion_card_id  INT UNSIGNED      NOT NULL,
  notes             TEXT              NULL,
  created_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,

  legend_flag       BOOLEAN AS (TRUE) STORED,
  champion_flag     BOOLEAN AS (TRUE) STORED,

  UNIQUE KEY uq_deck_versions (deck_id, version_no),

  CONSTRAINT fk_dv_deck      FOREIGN KEY (deck_id)      REFERENCES decks (id) ON DELETE CASCADE,
  CONSTRAINT fk_dv_character FOREIGN KEY (character_id) REFERENCES characters (id),

  CONSTRAINT fk_dv_legend_is_legend
    FOREIGN KEY (legend_card_id, legend_flag)     REFERENCES cards (id, is_legend),
  CONSTRAINT fk_dv_champion_is_champion
    FOREIGN KEY (champion_card_id, champion_flag) REFERENCES cards (id, is_champion),
  CONSTRAINT fk_dv_legend_character
    FOREIGN KEY (legend_card_id, character_id)    REFERENCES cards (id, character_id),
  CONSTRAINT fk_dv_champion_character
    FOREIGN KEY (champion_card_id, character_id)  REFERENCES cards (id, character_id)
) ENGINE=InnoDB;

CREATE TABLE deck_version_cards (
  deck_version_id  INT UNSIGNED     NOT NULL,
  card_id          INT UNSIGNED     NOT NULL,
  zone_id          TINYINT UNSIGNED NOT NULL,
  quantity         TINYINT UNSIGNED NOT NULL,

  -- zone is part of the key: the same card can sit in main and sideboard
  -- at different counts.
  PRIMARY KEY (deck_version_id, card_id, zone_id),

  CONSTRAINT fk_dvc_version FOREIGN KEY (deck_version_id) REFERENCES deck_versions (id) ON DELETE CASCADE,
  CONSTRAINT fk_dvc_card    FOREIGN KEY (card_id)         REFERENCES cards (id),
  CONSTRAINT fk_dvc_zone    FOREIGN KEY (zone_id)         REFERENCES zones (id),
  CONSTRAINT ck_dvc_qty     CHECK (quantity BETWEEN 1 AND 99)
) ENGINE=InnoDB;


-- ---------------------------------------------------------------------
-- Play history: Event -> Match -> Game
-- best-of-three. Play/draw and sideboarding are properties of
-- a *game*
-- ---------------------------------------------------------------------

CREATE TABLE events (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  event_date  DATE         NOT NULL,
  location    VARCHAR(100) NULL,
  format      VARCHAR(30)  NOT NULL DEFAULT '1v1'   -- Decision 5: 1v1 only
) ENGINE=InnoDB;

CREATE TABLE matches (
  id               INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  deck_version_id  INT UNSIGNED      NOT NULL,
  archetype_id     SMALLINT UNSIGNED NULL,          -- NULL = genuinely unknown
  opponent_note    VARCHAR(200)      NULL,          -- Decision 2, free-text half
  event_id         INT UNSIGNED      NULL,          -- NULL = casual / testing
  round_no         TINYINT UNSIGNED  NULL,
  played_at        DATETIME          NOT NULL,

  CONSTRAINT fk_m_version   FOREIGN KEY (deck_version_id) REFERENCES deck_versions (id),
  CONSTRAINT fk_m_archetype FOREIGN KEY (archetype_id)    REFERENCES archetypes (id),
  CONSTRAINT fk_m_event     FOREIGN KEY (event_id)        REFERENCES events (id) ON DELETE SET NULL,

  -- You play one match per round of an event, so the pair is unique.
  -- NULLs repeat freely in a UNIQUE index, which is exactly right here:
  -- every casual match carries (NULL, NULL) and none of them collide.
  UNIQUE KEY uq_matches_event_round (event_id, round_no),

  -- A round number is meaningless without an event.
  CONSTRAINT ck_m_round CHECK (round_no IS NULL OR event_id IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE games (
  id              INT UNSIGNED     NOT NULL AUTO_INCREMENT PRIMARY KEY,
  match_id        INT UNSIGNED     NOT NULL,
  game_no         TINYINT UNSIGNED NOT NULL,
  on_play         BOOLEAN          NOT NULL,   -- going first
  result          ENUM('WIN','LOSS','DRAW') NOT NULL,
  player_score    TINYINT UNSIGNED NOT NULL DEFAULT 0,   -- first to 8
  opponent_score  TINYINT UNSIGNED NOT NULL DEFAULT 0,
  end_reason      ENUM('SCORED','CONCESSION','TIME','OTHER') NOT NULL DEFAULT 'SCORED',
  -- Subjective opener rating, 1 (unplayable) to 5 (ideal). NULL = not
  -- recorded; it depends on memory, so it cannot be required. Turns "I lose
  -- to this matchup" into "I mulligan badly against this matchup".
  starting_hand_quality TINYINT UNSIGNED NULL,

  UNIQUE KEY uq_games_match_no (match_id, game_no),
  CONSTRAINT fk_g_match FOREIGN KEY (match_id) REFERENCES matches (id) ON DELETE CASCADE,

  CONSTRAINT ck_g_no        CHECK (game_no BETWEEN 1 AND 3),
  CONSTRAINT ck_g_pscore    CHECK (player_score   BETWEEN 0 AND 8),
  CONSTRAINT ck_g_oscore    CHECK (opponent_score BETWEEN 0 AND 8),
  CONSTRAINT ck_g_one_eight CHECK (NOT (player_score = 8 AND opponent_score = 8)),
  -- NULL passes a CHECK, so this bounds the scale without forcing a value.
  CONSTRAINT ck_g_hand      CHECK (starting_hand_quality BETWEEN 1 AND 5)
) ENGINE=InnoDB;

-- Per-game sideboarding. This is the table that makes "is this card
-- actually earning its slot?" answerable.
CREATE TABLE game_card_changes (
  game_id    INT UNSIGNED     NOT NULL,
  card_id    INT UNSIGNED     NOT NULL,
  direction  ENUM('IN','OUT') NOT NULL,
  quantity   TINYINT UNSIGNED NOT NULL DEFAULT 1,

  PRIMARY KEY (game_id, card_id, direction),
  CONSTRAINT fk_gcc_game FOREIGN KEY (game_id) REFERENCES games (id) ON DELETE CASCADE,
  CONSTRAINT fk_gcc_card FOREIGN KEY (card_id) REFERENCES cards (id),
  CONSTRAINT ck_gcc_qty  CHECK (quantity BETWEEN 1 AND 99)
) ENGINE=InnoDB;


-- ---------------------------------------------------------------------
-- Indexes
-- Each backs a filter or join the stats screen actually runs. 
-- ---------------------------------------------------------------------

CREATE INDEX ix_matches_version   ON matches (deck_version_id);
CREATE INDEX ix_matches_archetype ON matches (archetype_id);
CREATE INDEX ix_matches_played_at ON matches (played_at);
CREATE INDEX ix_games_match       ON games (match_id);
-- Covering: every stats query joins games by match_id and then
-- aggregates `result`, so both columns are read from the index and the
-- table is never touched. 
CREATE INDEX ix_games_match_result ON games (match_id, result);
CREATE INDEX ix_dvc_card          ON deck_version_cards (card_id);
CREATE INDEX ix_gcc_card          ON game_card_changes (card_id);
CREATE INDEX ix_cards_character   ON cards (character_id);
-- The remaining two foreign key child columns. Modifying card_types or
-- card_supertypes would otherwise scan all 961 cards to look for
-- references.
CREATE INDEX ix_cards_type       ON cards (card_type_id);
CREATE INDEX ix_cards_supertype  ON cards (supertype_id);


-- ---------------------------------------------------------------------
-- Derived data
-- A match result is a function of its games, so storing it on `matches`
-- would be a transitive dependency — 3NF violation, and a chance for the
-- two to disagree. Computed in a view instead.
-- CASE/SUM rather than MySQL's SUM(bool) so this ports to SQLite unchanged.
-- ---------------------------------------------------------------------

CREATE VIEW match_results AS
SELECT
  m.id AS match_id,
  SUM(CASE WHEN g.result = 'WIN'  THEN 1 ELSE 0 END) AS games_won,
  SUM(CASE WHEN g.result = 'LOSS' THEN 1 ELSE 0 END) AS games_lost,
  COUNT(*) AS games_played,
  CASE
    WHEN SUM(CASE WHEN g.result = 'WIN'  THEN 1 ELSE 0 END)
       > SUM(CASE WHEN g.result = 'LOSS' THEN 1 ELSE 0 END) THEN 'WIN'
    WHEN SUM(CASE WHEN g.result = 'WIN'  THEN 1 ELSE 0 END)
       < SUM(CASE WHEN g.result = 'LOSS' THEN 1 ELSE 0 END) THEN 'LOSS'
    ELSE 'DRAW'
  END AS match_result
FROM matches m
JOIN games g ON g.match_id = m.id
GROUP BY m.id;
