-- =====================================================================
-- 06_triggers.sql -- rules that no declarative constraint can carry
--
-- Load after 01_schema.sql (and before any data, so the rule applies to
-- the seed as well as to later inserts).
-- =====================================================================

USE riftbound;

DROP TRIGGER IF EXISTS trg_dvc_rune_domain_ins;
DROP TRIGGER IF EXISTS trg_dvc_rune_domain_upd;

-- ---------------------------------------------------------------------
-- A deck's runes may only use the two domains of its legend.
--
-- This is a confirmed deckbuilding rule, and it is the one rule in the
-- schema that a CHECK constraint cannot express: it compares rows of
-- deck_version_cards (the runes) against a column on deck_versions (the
-- legend), and a CHECK sees a single row of a single table.
--
-- The same rule is applied in the application when a decklist is
-- imported, so a person gets a sentence instead of a trigger error. This
-- trigger is what makes it true regardless of how the row arrives.
--
-- zone_id 3 = RUNE. See 02_lookups.sql.
-- ---------------------------------------------------------------------
DELIMITER $$

CREATE TRIGGER trg_dvc_rune_domain_ins
BEFORE INSERT ON deck_version_cards
FOR EACH ROW
BEGIN
  IF NEW.zone_id = 3 AND EXISTS (
       SELECT 1
       FROM card_domains cd
       WHERE cd.card_id = NEW.card_id
         AND cd.domain_id NOT IN (
           SELECT lcd.domain_id
           FROM deck_versions v
           JOIN card_domains lcd ON lcd.card_id = v.legend_card_id
           WHERE v.id = NEW.deck_version_id))
  THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT =
        'Rune domain must be one of the legend''s two domains';
  END IF;
END$$

-- An UPDATE can break the rule just as easily as an INSERT.
CREATE TRIGGER trg_dvc_rune_domain_upd
BEFORE UPDATE ON deck_version_cards
FOR EACH ROW
BEGIN
  IF NEW.zone_id = 3 AND EXISTS (
       SELECT 1
       FROM card_domains cd
       WHERE cd.card_id = NEW.card_id
         AND cd.domain_id NOT IN (
           SELECT lcd.domain_id
           FROM deck_versions v
           JOIN card_domains lcd ON lcd.card_id = v.legend_card_id
           WHERE v.id = NEW.deck_version_id))
  THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT =
        'Rune domain must be one of the legend''s two domains';
  END IF;
END$$

DELIMITER ;
