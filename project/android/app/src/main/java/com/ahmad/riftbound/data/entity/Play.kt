package com.ahmad.riftbound.data.entity

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey

/*
 * Play history: Event > Match > Game.
 */

enum class GameResult { WIN, LOSS, DRAW }
enum class EndReason { SCORED, CONCESSION, TIME, OTHER }
enum class SideboardDirection { IN, OUT }

@Entity(tableName = "events")
data class EventEntity(
    @PrimaryKey(autoGenerate = true) val id: Int = 0,
    val name: String,
    @ColumnInfo(name = "event_date") val eventDate: Long,
    val location: String? = null,
    val format: String = "1v1",
)

/**
 * NOTE there is no `result` column. A match result is a function of its
 * games, so storing it would put one fact in two places that can disagree.
 * It is computed in the match_results view -- see MatchResultView.
 */
@Entity(
    tableName = "matches",
    indices = [
        Index(value = ["deck_version_id"]),
        Index(value = ["archetype_id"]),
        Index(value = ["played_at"]),
        // one match per round of an event; NULLs repeat freely, so every
        // casual match carries (NULL, NULL) and none of them collide
        Index(value = ["event_id", "round_no"], unique = true),
    ],
    foreignKeys = [
        ForeignKey(
            entity = DeckVersionEntity::class,
            parentColumns = ["id"], childColumns = ["deck_version_id"],
        ),
        ForeignKey(
            entity = ArchetypeEntity::class,
            parentColumns = ["id"], childColumns = ["archetype_id"],
        ),
        ForeignKey(
            entity = EventEntity::class,
            parentColumns = ["id"], childColumns = ["event_id"],
            onDelete = ForeignKey.SET_NULL,
        ),
    ],
)
data class MatchEntity(
    @PrimaryKey(autoGenerate = true) val id: Int = 0,
    @ColumnInfo(name = "deck_version_id") val deckVersionId: Int,
    /** NULL means genuinely unknown, which is different from a misspelling.
     *  That distinction is why this is a lookup plus a free-text note. */
    @ColumnInfo(name = "archetype_id") val archetypeId: Int? = null,
    @ColumnInfo(name = "opponent_note") val opponentNote: String? = null,
    /** NULL = casual. Deleting an event must not delete the games played
     *  at it, hence SET NULL rather than CASCADE. */
    @ColumnInfo(name = "event_id") val eventId: Int? = null,
    @ColumnInfo(name = "round_no") val roundNo: Int? = null,
    @ColumnInfo(name = "played_at") val playedAt: Long,
)

@Entity(
    tableName = "games",
    indices = [
        Index(value = ["match_id"]),
        Index(value = ["match_id", "game_no"], unique = true),
        // Covering index added by the Phase 5 index pass. Every stats query
        // joins games by match_id then aggregates `result`, so both columns
        // come from the index and the table is never read. The only one of
        // five candidates that paid for itself; see 01_schema.sql.
        Index(value = ["match_id", "result"], name = "ix_games_match_result"),
    ],
    foreignKeys = [
        ForeignKey(
            entity = MatchEntity::class,
            parentColumns = ["id"], childColumns = ["match_id"],
            onDelete = ForeignKey.CASCADE,
        ),
    ],
)
data class GameEntity(
    @PrimaryKey(autoGenerate = true) val id: Int = 0,
    @ColumnInfo(name = "match_id") val matchId: Int,
    /** 1..3. The canonical DDL enforces the range with a CHECK; Room
     *  cannot, so Validate.game() does it before insert. */
    @ColumnInfo(name = "game_no") val gameNo: Int,
    @ColumnInfo(name = "on_play") val onPlay: Boolean,
    val result: GameResult,
    /** Race to 8. Both reaching 8 is impossible. */
    @ColumnInfo(name = "player_score") val playerScore: Int = 0,
    @ColumnInfo(name = "opponent_score") val opponentScore: Int = 0,
    @ColumnInfo(name = "end_reason") val endReason: EndReason = EndReason.SCORED,
    /** 1..5, nullable on purpose: it depends on what you remember after a
     *  game, so it cannot be required. */
    @ColumnInfo(name = "starting_hand_quality") val startingHandQuality: Int? = null,
)

/** Per-game sideboarding. This is the table that makes "is this card
 *  earning its slot?" answerable. Direction is part of the key. */
@Entity(
    tableName = "game_card_changes",
    primaryKeys = ["game_id", "card_id", "direction"],
    indices = [Index(value = ["card_id"])],
    foreignKeys = [
        ForeignKey(
            entity = GameEntity::class,
            parentColumns = ["id"], childColumns = ["game_id"],
            onDelete = ForeignKey.CASCADE,
        ),
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id"], childColumns = ["card_id"],
        ),
    ],
)
data class GameCardChangeEntity(
    @ColumnInfo(name = "game_id") val gameId: Int,
    @ColumnInfo(name = "card_id") val cardId: Int,
    val direction: SideboardDirection,
    val quantity: Int = 1,
)
