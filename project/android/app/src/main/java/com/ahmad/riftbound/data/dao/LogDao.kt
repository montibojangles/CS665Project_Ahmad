package com.ahmad.riftbound.data.dao

import androidx.room.ColumnInfo
import androidx.room.Dao
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import androidx.room.Transaction
import com.ahmad.riftbound.data.entity.*
import kotlinx.coroutines.flow.Flow

/** What the deck importer needs to know about a card. */
data class CardLookup(
    val id: Int,
    val name: String,
    val type: String,
    @ColumnInfo(name = "is_legend") val isLegend: Boolean,
    @ColumnInfo(name = "is_champion") val isChampion: Boolean,
    @ColumnInfo(name = "character_id") val characterId: Int?,
    /** Comma-joined domain ids, e.g. "2,6". A card has one or two. */
    val domains: String?,
)

/** One line of a decklist, for rendering a version back out as text. */
data class DeckLine(
    val zone: String,
    @ColumnInfo(name = "zone_order") val zoneOrder: Int,
    val name: String,
    val quantity: Int,
)

data class EventSummary(
    val id: Int,
    val name: String,
    @ColumnInfo(name = "event_date") val eventDate: Long,
    @ColumnInfo(name = "rounds_used") val roundsUsed: Int,
)

data class DeckVersionSummary(
    val deckVersionId: Int,
    val deckName: String,
    val versionNo: Int,
    val legendName: String,
    val championName: String,
)

/** Writes, plus the reads the logging screens need. */
@Dao
interface LogDao {

    // ---- bulk seed ------------------------------------------------------
    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertDomains(rows: List<DomainEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertCardTypes(rows: List<CardTypeEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertCardSupertypes(rows: List<CardSupertypeEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertZones(rows: List<ZoneEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertArchetypes(rows: List<ArchetypeEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertCharacters(rows: List<CharacterEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertCards(rows: List<CardEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertCardDomains(rows: List<CardDomainEntity>)

    // ---- bulk demo history ----------------------------------------------
    // Separate from the single-row logging inserts below: these take whole
    // lists so the demo seed is a handful of statements rather than 6,000.
    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertDecks(rows: List<DeckEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertDeckVersions(rows: List<DeckVersionEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertEvents(rows: List<EventEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertMatches(rows: List<MatchEntity>)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertGames(rows: List<GameEntity>)

    @Query("SELECT COUNT(*) FROM matches")
    suspend fun matchCount(): Int

    // ---- logging --------------------------------------------------------
    @Insert suspend fun insertEvent(row: EventEntity): Long
    @Insert suspend fun insertMatch(row: MatchEntity): Long
    @Insert suspend fun insertGame(row: GameEntity): Long
    @Insert suspend fun insertChanges(rows: List<GameCardChangeEntity>)
    @Insert suspend fun insertDeck(row: DeckEntity): Long
    @Insert suspend fun insertDeckVersion(row: DeckVersionEntity): Long
    @Insert suspend fun insertDeckVersionCards(rows: List<DeckVersionCardEntity>)

    /**
     * One match and its games in a single transaction. Without @Transaction
     * a crash between the two inserts would leave a match with no games
     * and match_results INNER JOINs games, so that match would silently
     * vanish from every statistic rather than showing up as a problem.
     */
    @Transaction
    suspend fun logMatch(
        match: MatchEntity,
        games: List<GameEntity>,
        cardsIn: List<Map<Int, Int>> = emptyList(),   // index-aligned with games
        cardsOut: List<Map<Int, Int>> = emptyList(),
    ) {
        val matchId = insertMatch(match).toInt()
        val changes = mutableListOf<GameCardChangeEntity>()
        games.forEachIndexed { i, g ->
            val gameId = insertGame(g.copy(matchId = matchId)).toInt()
            cardsIn.getOrNull(i)?.forEach { (cardId, qty) ->
                changes += GameCardChangeEntity(
                    gameId, cardId, SideboardDirection.IN, qty,
                )
            }
            cardsOut.getOrNull(i)?.forEach { (cardId, qty) ->
                changes += GameCardChangeEntity(
                    gameId, cardId, SideboardDirection.OUT, qty,
                )
            }
        }
        if (changes.isNotEmpty()) insertChanges(changes)
    }

    // ---- reads for the UI -----------------------------------------------
    @Query(
        """
        SELECT ver.id AS deckVersionId, d.name AS deckName,
               ver.version_no AS versionNo,
               lg.name AS legendName, cp.name AS championName
        FROM deck_versions ver
        JOIN decks d   ON d.id = ver.deck_id
        JOIN cards lg  ON lg.id = ver.legend_card_id
        JOIN cards cp  ON cp.id = ver.champion_card_id
        WHERE d.is_archived = 0
        ORDER BY d.name, ver.version_no DESC
        """,
    )
    fun deckVersions(): Flow<List<DeckVersionSummary>>

    @Query("SELECT * FROM archetypes WHERE is_active = 1 ORDER BY name")
    fun archetypes(): Flow<List<ArchetypeEntity>>

    @Query("SELECT COUNT(*) FROM cards")
    suspend fun cardCount(): Int

    /** The whole catalogue, for the importer to match pasted names against. */
    @Query(
        """
        SELECT c.id, c.name, ct.name AS type, c.is_legend, c.is_champion,
               c.character_id,
               (SELECT GROUP_CONCAT(cd.domain_id)
                  FROM card_domains cd WHERE cd.card_id = c.id) AS domains
        FROM cards c JOIN card_types ct ON ct.id = c.card_type_id
        """,
    )
    suspend fun cardLookup(): List<CardLookup>

    /**
     * A deck version rendered back out as decklist lines, so it can be
     * loaded into the import box, edited, and saved as the NEXT version.
     */
    @Query(
        """
        SELECT z.code AS zone, z.id AS zone_order, c.name AS name, d.quantity AS quantity
        FROM deck_version_cards d
        JOIN cards c ON c.id = d.card_id
        JOIN zones z ON z.id = d.zone_id
        WHERE d.deck_version_id = :versionId
        ORDER BY z.id, c.name
        """,
    )
    suspend fun deckLines(versionId: Int): List<DeckLine>

    @Query(
        """
        SELECT e.id, e.name, e.event_date,
               (SELECT COUNT(*) FROM matches m WHERE m.event_id = e.id) AS rounds_used
        FROM events e ORDER BY e.event_date DESC, e.id DESC LIMIT 50
        """,
    )
    fun recentEvents(): Flow<List<EventSummary>>

    /** uq_matches_event_round allows one match per round of an event.
     *  Checked before insert so the user sees a sentence, not a crash. */
    @Query(
        "SELECT COUNT(*) FROM matches WHERE event_id = :eventId AND round_no = :roundNo",
    )
    suspend fun roundTaken(eventId: Int, roundNo: Int): Int

    @Query(
        """
        SELECT c.id, c.name, ct.name AS type, c.is_legend, c.is_champion,
               c.character_id,
               (SELECT GROUP_CONCAT(cd.domain_id)
                  FROM card_domains cd WHERE cd.card_id = c.id) AS domains
        FROM deck_version_cards d
        JOIN cards c ON c.id = d.card_id
        JOIN card_types ct ON ct.id = c.card_type_id
        WHERE d.deck_version_id = :versionId AND d.zone_id = :zoneId
        ORDER BY c.name
        """,
    )
    suspend fun cardsInZone(versionId: Int, zoneId: Int): List<CardLookup>

    @Query("SELECT COUNT(*) FROM matches WHERE event_id = :eventId")
    suspend fun matchesAtEvent(eventId: Int): Int

    @Query("UPDATE matches SET round_no = NULL WHERE event_id = :eventId")
    suspend fun clearRounds(eventId: Int)

    @Query("DELETE FROM events WHERE id = :eventId")
    suspend fun deleteEventRow(eventId: Int)

    @Transaction
    suspend fun deleteEvent(eventId: Int): Int {
        val affected = matchesAtEvent(eventId)
        clearRounds(eventId)      // must precede the delete or data will be orphaned
        deleteEventRow(eventId)   // ON DELETE SET NULL clears event_id
        return affected
    }

    @Query("SELECT id FROM zones WHERE code = :code")
    suspend fun zoneId(code: String): Int?

    @Query("SELECT IFNULL(MAX(version_no), 0) FROM deck_versions WHERE deck_id = :deckId")
    suspend fun maxVersionNo(deckId: Int): Int

    @Query("SELECT id FROM decks WHERE name = :name")
    suspend fun deckIdByName(name: String): Int?

    /**
     * Saves an imported list as a new deck, or as a new VERSION of a deck
     * that already has that name.
     */
    @Transaction
    suspend fun importDeck(
        deckName: String,
        characterId: Int,
        legendCardId: Int,
        championCardId: Int,
        notes: String?,
        cards: List<Triple<Int, Int, Int>>,   // cardId, zoneId, quantity
    ): Int {
        val deckId = deckIdByName(deckName)
            ?: insertDeck(DeckEntity(name = deckName)).toInt()
        val versionNo = maxVersionNo(deckId) + 1
        val versionId = insertDeckVersion(
            DeckVersionEntity(
                deckId = deckId,
                versionNo = versionNo,
                characterId = characterId,
                legendCardId = legendCardId,
                championCardId = championCardId,
                notes = notes,
            ),
        ).toInt()
        insertDeckVersionCards(
            cards.map { (cardId, zoneId, qty) ->
                DeckVersionCardEntity(versionId, cardId, zoneId, qty)
            },
        )
        return versionId
    }

    /**
     * The CHECK constraints the canonical DDL enforces but Room cannot.
     * Counts rows that violate either flag rule; Seeder refuses to proceed
     * if this is not zero.
     *      CHECK (is_legend   = (card_type_id = 1))
     *      CHECK (is_champion = (COALESCE(supertype_id, 0) = 1))
     */
    @Query(
        """
        SELECT COUNT(*) FROM cards
        WHERE is_legend   <> (CASE WHEN card_type_id = 1 THEN 1 ELSE 0 END)
           OR is_champion <> (CASE WHEN IFNULL(supertype_id, 0) = 1 THEN 1 ELSE 0 END)
        """,
    )
    suspend fun flagViolations(): Int

    // Every card that needs a character must have one, or decks using it cannot be built
    @Query(
        """
        SELECT COUNT(*) FROM cards
        WHERE (is_legend = 1 OR is_champion = 1) AND character_id IS NULL
        """,
    )
    suspend fun charactersMissing(): Int
}
