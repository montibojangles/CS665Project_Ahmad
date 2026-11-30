-- =====================================================================
-- 06_triggers.sqlite.sql -- SQLite form of 06_triggers.sql
--
-- Trigger bodies are the one part of this schema that does not survive
-- the mechanical MySQL -> SQLite conversion in scripts/to_sqlite.py:
--   MySQL  BEGIN IF ... THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT
--   SQLite WHEN ... BEGIN SELECT RAISE(ABORT, '...'); END
-- The condition is identical; only the wrapper differs. The two files are
-- maintained together -- change one, change the other.
-- =====================================================================

DROP TRIGGER IF EXISTS trg_dvc_rune_domain_ins;
DROP TRIGGER IF EXISTS trg_dvc_rune_domain_upd;

-- A deck's runes may only use the two domains of its legend. Not
-- expressible as a CHECK: it compares rows of deck_version_cards against
-- a column on deck_versions, and a CHECK sees one row of one table.
-- zone_id 3 = RUNE.
CREATE TRIGGER trg_dvc_rune_domain_ins
BEFORE INSERT ON deck_version_cards
FOR EACH ROW
WHEN NEW.zone_id = 3 AND EXISTS (
  SELECT 1 FROM card_domains cd
  WHERE cd.card_id = NEW.card_id
    AND cd.domain_id NOT IN (
      SELECT lcd.domain_id
      FROM deck_versions v
      JOIN card_domains lcd ON lcd.card_id = v.legend_card_id
      WHERE v.id = NEW.deck_version_id))
BEGIN
  SELECT RAISE(ABORT, 'Rune domain must be one of the legend''s two domains');
END;

CREATE TRIGGER trg_dvc_rune_domain_upd
BEFORE UPDATE ON deck_version_cards
FOR EACH ROW
WHEN NEW.zone_id = 3 AND EXISTS (
  SELECT 1 FROM card_domains cd
  WHERE cd.card_id = NEW.card_id
    AND cd.domain_id NOT IN (
      SELECT lcd.domain_id
      FROM deck_versions v
      JOIN card_domains lcd ON lcd.card_id = v.legend_card_id
      WHERE v.id = NEW.deck_version_id))
BEGIN
  SELECT RAISE(ABORT, 'Rune domain must be one of the legend''s two domains');
END;
