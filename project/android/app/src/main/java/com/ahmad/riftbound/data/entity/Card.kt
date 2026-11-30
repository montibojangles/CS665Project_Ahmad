package com.ahmad.riftbound.data.entity

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey

/**
 * A gameplay card, not a printing. Alternate art, signature, overnumbered
 * and metal versions collapse into one row: 1451 printings become 961 cards.
 * They never differ in type, supertype, domain, energy or might, so nothing
 * gameplay-relevant is lost and `name` can carry identity.
 *
 * The three unique indices on (id, X) are not redundant. Room, like MySQL,
 * requires a unique index on the parent columns of a composite foreign key,
 * and DeckVersionEntity points at all three of them to enforce the legend/champion rule.
 */
@Entity(
    tableName = "cards",
    indices = [
        Index(value = ["name"], unique = true),
        Index(value = ["id", "is_legend"], unique = true),
        Index(value = ["id", "is_champion"], unique = true),
        Index(value = ["id", "character_id"], unique = true),
        Index(value = ["character_id"]),
        // Foreign key child columns
        Index(value = ["card_type_id"], name = "ix_cards_type"),
        Index(value = ["supertype_id"], name = "ix_cards_supertype"),
    ],
    foreignKeys = [
        ForeignKey(
            entity = CardTypeEntity::class,
            parentColumns = ["id"], childColumns = ["card_type_id"],
        ),
        ForeignKey(
            entity = CardSupertypeEntity::class,
            parentColumns = ["id"], childColumns = ["supertype_id"],
        ),
        ForeignKey(
            entity = CharacterEntity::class,
            parentColumns = ["id"], childColumns = ["character_id"],
        ),
    ],
)
data class CardEntity(
    @PrimaryKey val id: Int,
    val name: String,
    @ColumnInfo(name = "card_type_id") val cardTypeId: Int,
    @ColumnInfo(name = "supertype_id") val supertypeId: Int?,
    @ColumnInfo(name = "character_id") val characterId: Int?,
    @ColumnInfo(name = "set_code") val setCode: String?,
    @ColumnInfo(name = "collector_number") val collectorNumber: String?,
    @ColumnInfo(name = "energy_cost") val energyCost: Int?,
    val might: Int?,
    @ColumnInfo(name = "rules_text") val rulesText: String?,
    @ColumnInfo(name = "is_legend") val isLegend: Boolean = false,
    @ColumnInfo(name = "is_champion") val isChampion: Boolean = false,
    @ColumnInfo(name = "is_user_created") val isUserCreated: Boolean = false,
)

/** M:N. A card may have one or two domains, so a nullable second column
 *  would be wrong; Legends always have exactly two. */
@Entity(
    tableName = "card_domains",
    primaryKeys = ["card_id", "domain_id"],
    indices = [Index(value = ["domain_id"])],
    foreignKeys = [
        ForeignKey(
            entity = CardEntity::class,
            parentColumns = ["id"], childColumns = ["card_id"],
            onDelete = ForeignKey.CASCADE,
        ),
        ForeignKey(
            entity = DomainEntity::class,
            parentColumns = ["id"], childColumns = ["domain_id"],
        ),
    ],
)
data class CardDomainEntity(
    @ColumnInfo(name = "card_id") val cardId: Int,
    @ColumnInfo(name = "domain_id") val domainId: Int,
)
