-- =====================================================================
-- Phase 5 -- the stats layer
--
-- The queries the database exists to answer. Each one is written to run
-- unchanged on MySQL 8 and SQLite: CASE/SUM instead of SUM(boolean),
-- 100.0 to force float division, no engine-specific functions.
--
-- Run against the local SQLite build:
--   python scripts/build_sqlite.py
--   sqlite3 -header -column build/riftbound.db ".read project/queries/01_stats.sql"
--
-- Or against MySQL:
--   mysql -u root -p riftbound < project/queries/01_stats.sql
--
-- NOTE ON SAMPLE SIZE: against 04_sample.sql these run on 8 matches and
-- 19 games, which is enough to prove each query is CORRECT but not enough
-- to mean anything. Phase 6 generates realistic volume; the numbers only
-- become interpretable then.
-- =====================================================================


-- --- 1. Win rate by opponent archetype -------------------------------
-- The headline matchup table. Reported at BOTH levels because they
-- answer different questions: match win rate is what a tournament
-- record looks like, game win rate is the better estimate of how the
-- deck actually performs (a 2-1 and a 2-0 are both one match win).
-- Demonstrates: LEFT JOIN to a lookup, GROUP BY, conditional aggregation.
SELECT
  IFNULL(a.name, '(unknown)')                                  AS archetype,
  COUNT(DISTINCT m.id)                                         AS matches,
  -- COUNT(DISTINCT ... CASE), not SUM(CASE): this query joins games as
  -- well, so every match row is repeated once per game and a plain SUM
  -- counts a 3-game win three times.
  COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END)
                                                               AS match_wins,
  ROUND(100.0 * COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END)
        / COUNT(DISTINCT m.id), 1)                             AS match_win_pct,
  COUNT(g.id)                                                  AS games,
  SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)            AS game_wins,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(g.id), 1)                                      AS game_win_pct
FROM matches m
JOIN match_results mr ON mr.match_id = m.id
JOIN games g          ON g.match_id  = m.id
LEFT JOIN archetypes a ON a.id = m.archetype_id
GROUP BY a.name
ORDER BY game_win_pct DESC, archetype;


-- --- 2. On the play vs on the draw ------------------------------------
-- Asked at the GAME level, because that is the level the property lives
-- at -- a match has no single play/draw value. This is the question that
-- justified the Event > Match > Game split in the first place.
SELECT
  CASE WHEN g.on_play THEN 'On the play' ELSE 'On the draw' END AS starting,
  COUNT(*)                                                      AS games,
  SUM(CASE WHEN g.result = 'WIN'  THEN 1 ELSE 0 END)            AS wins,
  SUM(CASE WHEN g.result = 'LOSS' THEN 1 ELSE 0 END)            AS losses,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(*), 1)                                          AS win_pct
FROM games g
GROUP BY g.on_play
ORDER BY g.on_play DESC;


-- --- 3. Deck version comparison ---------------------------------------
-- Did the change actually help? This is what deck VERSIONING buys: the
-- matches played with v1 still point at v1, so the comparison is real
-- rather than a guess about when the list changed.
SELECT
  d.name                                                       AS deck,
  ver.version_no                                               AS ver,
  COUNT(DISTINCT m.id)                                         AS matches,
  COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END)
                                                               AS match_wins,
  COUNT(g.id)                                                  AS games,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(g.id), 1)                                      AS game_win_pct,
  MIN(DATE(m.played_at))                                       AS first_played,
  MAX(DATE(m.played_at))                                       AS last_played
FROM deck_versions ver
JOIN decks d          ON d.id = ver.deck_id
JOIN matches m        ON m.deck_version_id = ver.id
JOIN match_results mr ON mr.match_id = m.id
JOIN games g          ON g.match_id  = m.id
GROUP BY d.name, ver.version_no
ORDER BY d.name, ver.version_no;


-- --- 4. Matchup x play/draw -------------------------------------------
-- The actionable crosstab: a matchup that is fine on the play and awful
-- on the draw is a mulligan or sideboard problem, not a bad matchup.
-- Demonstrates: conditional aggregation used to pivot rows into columns.
SELECT
  IFNULL(a.name, '(unknown)') AS archetype,
  SUM(CASE WHEN g.on_play THEN 1 ELSE 0 END)                       AS play_n,
  SUM(CASE WHEN g.on_play AND g.result = 'WIN' THEN 1 ELSE 0 END)  AS play_w,
  SUM(CASE WHEN NOT g.on_play THEN 1 ELSE 0 END)                   AS draw_n,
  SUM(CASE WHEN NOT g.on_play AND g.result = 'WIN' THEN 1 ELSE 0 END) AS draw_w
FROM matches m
JOIN games g ON g.match_id = m.id
LEFT JOIN archetypes a ON a.id = m.archetype_id
GROUP BY a.name
ORDER BY archetype;


-- --- 5. Sideboard card effectiveness -----------------------------------
-- "Is this card earning its slot?" -- the question game_card_changes
-- exists for. Results in the games a card was actually brought IN.
-- Demonstrates: joining through a junction table that carries its own
-- attribute (direction).
SELECT
  c.name                                                    AS card,
  COUNT(*)                                                  AS games_brought_in,
  SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)         AS wins,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(*), 1)                                      AS win_pct
FROM game_card_changes gcc
JOIN games g ON g.id = gcc.game_id
JOIN cards c ON c.id = gcc.card_id
WHERE gcc.direction = 'IN'
GROUP BY c.name
ORDER BY games_brought_in DESC, win_pct DESC, card;


-- --- 5a. Sideboard effectiveness, BY MATCHUP ---------------------------
-- Query 5 is confounded: a card's raw win rate mixes its own effect with
-- which matchups it gets brought in against. Bring a card in mostly
-- against your worst matchup and it looks terrible however good it is.
-- Splitting by archetype shows where each card is actually being used.
SELECT
  c.name                                              AS card,
  IFNULL(a.name, '(unknown)')                         AS vs_archetype,
  COUNT(*)                                            AS games_in,
  SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)   AS wins,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(*), 1)                                AS win_pct
FROM game_card_changes gcc
JOIN games g   ON g.id = gcc.game_id
JOIN matches m ON m.id = g.match_id
JOIN cards c   ON c.id = gcc.card_id
LEFT JOIN archetypes a ON a.id = m.archetype_id
WHERE gcc.direction = 'IN'
GROUP BY c.name, a.name
HAVING COUNT(*) >= 10          -- a cell below this is noise, not a result
ORDER BY card, vs_archetype;


-- --- 5b. Sideboard lift, controlled for matchup ------------------------
-- The question 5a cannot answer on its own: splitting by archetype also
-- splits the sample, so each cell is too small to trust. This compares a
-- card against the SAME matchup without it, then averages those
-- differences weighted by how often the card was actually used -- so the
-- matchup mix cancels out and the full sample is kept.
--
-- Demonstrates: CTEs, an anti-join via NOT EXISTS, and a weighted average
-- computed in SQL rather than in the application.
WITH game_arch AS (
  SELECT g.id AS game_id, g.result,
         IFNULL(m.archetype_id, -1) AS arch        -- -1 so NULLs still join
  FROM games g
  JOIN matches m ON m.id = g.match_id
),
-- Totals per matchup, computed ONCE. "Games in this matchup without the
-- card" is then just this total minus the games with it -- no need to
-- enumerate them. The first version of this query built that set with
-- CROSS JOIN games x sideboard_cards plus a NOT EXISTS, which at 63,043
-- games materialised ~441,000 rows and ran in 209 ms. Subtracting instead
-- returns identical numbers in 24 ms. No index fixes the cross join; only
-- removing it does.
arch_total AS (
  SELECT arch, COUNT(*) AS n,
         SUM(CASE WHEN result = 'WIN' THEN 1 ELSE 0 END) AS w
  FROM game_arch GROUP BY arch
),
with_card AS (
  SELECT gcc.card_id, ga.arch,
         COUNT(*)                                          AS n,
         SUM(CASE WHEN ga.result = 'WIN' THEN 1 ELSE 0 END) AS w
  FROM game_card_changes gcc
  JOIN game_arch ga ON ga.game_id = gcc.game_id
  WHERE gcc.direction = 'IN'
  GROUP BY gcc.card_id, ga.arch
)
SELECT
  c.name                                              AS card,
  SUM(wc.n)                                           AS games_in,
  ROUND(100.0 * SUM(wc.w) / SUM(wc.n), 1)             AS raw_win_pct,
  ROUND(SUM(wc.n * (100.0 * wc.w / wc.n
                  - 100.0 * (at.w - wc.w) / (at.n - wc.n)))
        / SUM(wc.n), 1)                               AS lift_vs_same_matchup
FROM with_card wc
JOIN arch_total at ON at.arch = wc.arch
JOIN cards c       ON c.id = wc.card_id
WHERE at.n > wc.n              -- a matchup where the card was ALWAYS in has
                               -- nothing to compare against; skip it
GROUP BY c.name
ORDER BY lift_vs_same_matchup DESC;


-- --- 6. Cards most often taken OUT -------------------------------------
-- The mirror of 5, and arguably more useful: a maindeck card you cut in
-- most matchups is a maindeck slot you are wrong about.
SELECT
  c.name                                   AS card,
  COUNT(DISTINCT gcc.game_id)              AS games_cut,
  SUM(gcc.quantity)                        AS copies_cut
FROM game_card_changes gcc
JOIN cards c ON c.id = gcc.card_id
WHERE gcc.direction = 'OUT'
GROUP BY c.name
ORDER BY copies_cut DESC, card;


-- --- 7. Results over time ----------------------------------------------
-- Per event, in order. A casual match has no event, so COALESCE gives
-- those rows a label rather than dropping them -- an INNER JOIN here
-- would silently hide every game played outside a tournament.
SELECT
  IFNULL(e.name, '(casual)')                                   AS event,
  IFNULL(DATE(e.event_date), DATE(MIN(m.played_at)))           AS event_date,
  COUNT(DISTINCT m.id)                                         AS matches,
  COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END)
                                                               AS match_wins,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(g.id), 1)                                      AS game_win_pct
FROM matches m
LEFT JOIN events e    ON e.id = m.event_id
JOIN match_results mr ON mr.match_id = m.id
JOIN games g          ON g.match_id  = m.id
GROUP BY e.name, e.event_date
ORDER BY event_date;


-- --- 8. Opening hand quality vs result ---------------------------------
-- Does a bad opener actually lose games, or does it just feel that way?
-- Only rated games count: the WHERE clause drops NULLs explicitly rather
-- than letting them skew an average, since a missing rating is "not
-- recorded", not "average".
SELECT
  g.starting_hand_quality                                 AS hand_rating,
  COUNT(*)                                                AS games,
  SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)       AS wins,
  ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
        / COUNT(*), 1)                                    AS win_pct
FROM games g
WHERE g.starting_hand_quality IS NOT NULL
GROUP BY g.starting_hand_quality
ORDER BY g.starting_hand_quality DESC;


-- --- 9. Coverage check --------------------------------------------------
-- Not a stat -- a guard. Tells you how much of the history is actually
-- usable, so a query above is never read as authoritative over data that
-- was never entered.
SELECT
  (SELECT COUNT(*) FROM matches)                                        AS matches,
  (SELECT COUNT(*) FROM games)                                          AS games,
  (SELECT COUNT(*) FROM matches WHERE archetype_id IS NULL)             AS matches_no_archetype,
  (SELECT COUNT(*) FROM games WHERE starting_hand_quality IS NULL)      AS games_no_hand_rating,
  (SELECT COUNT(*) FROM matches WHERE event_id IS NULL)                 AS casual_matches;
