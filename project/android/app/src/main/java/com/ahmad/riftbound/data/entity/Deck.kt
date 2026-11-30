package com.ahmad.riftbound.data.entity

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey

/** A deck is a mutable IDENTITY. The card list lives in DeckVersionEntity. */
@Entity(
    tableName = "decks",
    indices = [Index(value = ["name"], unique = true)],
)
data class DeckEntity(
    @PrimaryKey(autoGenerate = true) val id: Int = 0,
    val name: String,
    @ColumnInfo(name = "created_at") val createdAt: Long = System.currentTimeMillis(),
    @ColumnInfo(name = "is_archived") val isArchived: Boolean = false,
)

@Entity(
    tableName = "deck_versions",
    indices = [
        Index(value = ["deck_id", "version_no"], unique = true),
        Index(value = ["character_id"]),
        Index(value = ["legend_card_id", "legend_flag"]),
        Index(value = ["champion_card_id", "champion_flag"]),
        Index(value = ["legend_card_id", "character_id"]),
        Index(value = ["champion_card_id", "character_id"]),
    ],
    foreignKeys = [
        ForeignKey(
            entity = DeckEntity::class,
            parentColumns = ["id"], childColumns = ["deck_id"],
            onDelete = ForeignKey.CASCADE,
        ),
        ForeignKey(
            entity = CharacterEntity::class,
            parentColumns = ["id"], childColumns = ["character_id"],
        ),
        // the chosen legend really is a Legend
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id", "is_legend"],
            childColumns = ["legend_card_id", "legend_flag"],
        ),
        // the chosen champion really is a Champion
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id", "is_champion"],
            childColumns = ["champion_card_id", "champion_flag"],
        ),
        // both depict THIS version's character
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id", "character_id"],
            childColumns = ["legend_card_id", "character_id"],
        ),
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id", "character_id"],
            childColumns = ["champion_card_id", "character_id"],
        ),
    ],
)
data class DeckVersionEntity(
    @PrimaryKey(autoGenerate = true) val id: Int = 0,
    @ColumnInfo(name = "deck_id") val deckId: Int,
    @ColumnInfo(name = "version_no") val versionNo: Int,
    @ColumnInfo(name = "character_id") val characterId: Int,
    @ColumnInfo(name = "legend_card_id") val legendCardId: Int,
    @ColumnInfo(name = "champion_card_id") val championCardId: Int,
    val notes: String? = null,
    @ColumnInfo(name = "created_at") val createdAt: Long = System.currentTimeMillis(),
    @ColumnInfo(name = "legend_flag") val legendFlag: Boolean = true,
    @ColumnInfo(name = "champion_flag") val championFlag: Boolean = true,
)

/**
 * The card list of one version. The zone is part of the key, not an
 * attribute beside it: the same card can sit in MAIN and SIDEBOARD of one
 * version at different counts, so quantity depends on all three columns.
 */
@Entity(
    tableName = "deck_version_cards",
    primaryKeys = ["deck_version_id", "card_id", "zone_id"],
    indices = [Index(value = ["card_id"]), Index(value = ["zone_id"])],
    foreignKeys = [
        ForeignKey(
            entity = DeckVersionEntity::class,
            parentColumns = ["id"], childColumns = ["deck_version_id"],
            onDelete = ForeignKey.CASCADE,
        ),
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id"], childColumns = ["card_id"],
        ),
        ForeignKey(
            entity = ZoneEntity::class,
            parentColumns = ["id"], childColumns = ["zone_id"],
        ),
    ],
)
data class DeckVersionCardEntity(
    @ColumnInfo(name = "deck_version_id") val deckVersionId: Int,
    @ColumnInfo(name = "card_id") val cardId: Int,
    @ColumnInfo(name = "zone_id") val zoneId: Int,
    val quantity: Int,
)
