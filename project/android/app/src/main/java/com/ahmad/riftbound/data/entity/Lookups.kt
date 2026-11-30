package com.ahmad.riftbound.data.entity

import androidx.room.Entity
import androidx.room.PrimaryKey

/*
 * The reference tables. Each exists so the things that point at it can be grouped reliably 
 *  Ids are fixed, not auto-generated, because 02_lookups.sql assigns
 * them and two CHECK constraints in the canonical DDL hardcode them:
 * card_type 1 = Legend and supertype 1 = Champion.
 */

@Entity(tableName = "domains")
data class DomainEntity(
    @PrimaryKey val id: Int,
    val name: String,
)

@Entity(tableName = "card_types")
data class CardTypeEntity(
    @PrimaryKey val id: Int,
    val name: String,
)

@Entity(tableName = "card_supertypes")
data class CardSupertypeEntity(
    @PrimaryKey val id: Int,
    val name: String,
)

/**
 * The character a card depicts. This table is the reason the legend/champion
 * rule is a database constraint rather than string-matching card names 
 * the source data spells one character "Rek'sai" on one card and "Rek'Sai"
 * on another.
 */
@Entity(tableName = "characters")
data class CharacterEntity(
    @PrimaryKey val id: Int,
    val name: String,
)

/** The variable-length deck sections only. Legend and champion are columns
 *  on deck_versions, not rows here, because they are single and mandatory. */
@Entity(tableName = "zones")
data class ZoneEntity(
    @PrimaryKey val id: Int,
    val code: String,
    val name: String,
    @androidx.room.ColumnInfo(name = "max_copies") val maxCopies: Int?,
    @androidx.room.ColumnInfo(name = "min_total") val minTotal: Int?,
    @androidx.room.ColumnInfo(name = "max_total") val maxTotal: Int?,
)

@Entity(tableName = "archetypes")
data class ArchetypeEntity(
    @PrimaryKey val id: Int,
    val name: String,
    @androidx.room.ColumnInfo(name = "is_active") val isActive: Boolean = true,
)
