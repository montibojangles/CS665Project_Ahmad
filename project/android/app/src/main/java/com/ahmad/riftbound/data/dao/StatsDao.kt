package com.ahmad.riftbound.data.dao

import androidx.room.ColumnInfo
import androidx.room.DatabaseView
import androidx.room.Dao
import androidx.room.Query
import kotlinx.coroutines.flow.Flow

/**
 * A match result is a function of its games, so it is derived rather than
 * stored -- storing it would put one fact in two places that can disagree.
 * This is the Room form of the `match_results` view in 01_schema.sql.
 */
@DatabaseView(
    viewName = "match_results",
    value = """
        SELECT m.id AS match_id,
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
        GROUP BY m.id
    """,
)
data class MatchResultView(
    @ColumnInfo(name = "match_id") val matchId: Int,
    @ColumnInfo(name = "games_won") val gamesWon: Int,
    @ColumnInfo(name = "games_lost") val gamesLost: Int,
    @ColumnInfo(name = "games_played") val gamesPlayed: Int,
    @ColumnInfo(name = "match_result") val matchResult: String,
)

data class ArchetypeRow(
    val archetype: String,
    val matches: Int,
    @ColumnInfo(name = "match_wins") val matchWins: Int,
    @ColumnInfo(name = "match_win_pct") val matchWinPct: Double,
    val games: Int,
    @ColumnInfo(name = "game_win_pct") val gameWinPct: Double,
)

data class PlayDrawRow(
    val starting: String,
    val games: Int,
    val wins: Int,
    val losses: Int,
    @ColumnInfo(name = "win_pct") val winPct: Double,
)

data class VersionRow(
    val deck: String,
    val ver: Int,
    val matches: Int,
    @ColumnInfo(name = "match_wins") val matchWins: Int,
    val games: Int,
    @ColumnInfo(name = "game_win_pct") val gameWinPct: Double,
)

data class SideboardRow(
    val card: String,
    @ColumnInfo(name = "games_in") val gamesIn: Int,
    @ColumnInfo(name = "raw_win_pct") val rawWinPct: Double,
    @ColumnInfo(name = "lift_vs_same_matchup") val lift: Double,
)

data class HandQualityRow(
    @ColumnInfo(name = "hand_rating") val handRating: Int,
    val games: Int,
    val wins: Int,
    @ColumnInfo(name = "win_pct") val winPct: Double,
)

data class CoverageRow(
    val matches: Int,
    val games: Int,
    @ColumnInfo(name = "matches_no_archetype") val matchesNoArchetype: Int,
    @ColumnInfo(name = "games_no_hand_rating") val gamesNoHandRating: Int,
)

@Dao
interface StatsDao {

    /**
     * Win rate by opponent archetype, at both levels.
     */
    @Query(
        """
        SELECT IFNULL(a.name, '(unknown)') AS archetype,
               COUNT(DISTINCT m.id) AS matches,
               COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END) AS match_wins,
               ROUND(100.0 * COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END)
                     / COUNT(DISTINCT m.id), 1) AS match_win_pct,
               COUNT(g.id) AS games,
               ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
                     / COUNT(g.id), 1) AS game_win_pct
        FROM matches m
        JOIN match_results mr ON mr.match_id = m.id
        JOIN games g          ON g.match_id  = m.id
        LEFT JOIN archetypes a ON a.id = m.archetype_id
        WHERE (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId)
        GROUP BY a.name
        ORDER BY game_win_pct DESC
        """,
    )
    fun winRateByArchetype(deckVersionId: Int?): Flow<List<ArchetypeRow>>

    /** On the play vs on the draw*/
    @Query(
        """
        SELECT CASE WHEN g.on_play THEN 'On the play' ELSE 'On the draw' END AS starting,
               COUNT(*) AS games,
               SUM(CASE WHEN g.result = 'WIN'  THEN 1 ELSE 0 END) AS wins,
               SUM(CASE WHEN g.result = 'LOSS' THEN 1 ELSE 0 END) AS losses,
               ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
                     / COUNT(*), 1) AS win_pct
        FROM games g
        JOIN matches m ON m.id = g.match_id
        WHERE (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId)
        GROUP BY g.on_play
        ORDER BY g.on_play DESC
        """,
    )
    fun playVsDraw(deckVersionId: Int?): Flow<List<PlayDrawRow>>

    /**
     * Did the change help? Only answerable because matches point at a deck
     * VERSION rather than at the deck.
     *
     * Deliberately NOT filtered by deck version
     */
    @Query(
        """
        SELECT d.name AS deck,
               ver.version_no AS ver,
               COUNT(DISTINCT m.id) AS matches,
               COUNT(DISTINCT CASE WHEN mr.match_result = 'WIN' THEN m.id END) AS match_wins,
               COUNT(g.id) AS games,
               ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
                     / COUNT(g.id), 1) AS game_win_pct
        FROM deck_versions ver
        JOIN decks d          ON d.id = ver.deck_id
        JOIN matches m        ON m.deck_version_id = ver.id
        JOIN match_results mr ON mr.match_id = m.id
        JOIN games g          ON g.match_id  = m.id
        GROUP BY d.name, ver.version_no
        ORDER BY d.name, ver.version_no
        """,
    )
    fun byDeckVersion(): Flow<List<VersionRow>>

    /**
     * Sideboard lift, controlled for matchup.
     */
    @Query(
        """
        WITH game_arch AS (
          SELECT g.id AS game_id, g.result, IFNULL(m.archetype_id, -1) AS arch
          FROM games g JOIN matches m ON m.id = g.match_id
          WHERE (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId)
        ),
        arch_total AS (
          SELECT arch, COUNT(*) AS n,
                 SUM(CASE WHEN result = 'WIN' THEN 1 ELSE 0 END) AS w
          FROM game_arch GROUP BY arch
        ),
        with_card AS (
          SELECT gcc.card_id, ga.arch, COUNT(*) AS n,
                 SUM(CASE WHEN ga.result = 'WIN' THEN 1 ELSE 0 END) AS w
          FROM game_card_changes gcc
          JOIN game_arch ga ON ga.game_id = gcc.game_id
          WHERE gcc.direction = 'IN'
          GROUP BY gcc.card_id, ga.arch
        )
        SELECT c.name AS card,
               SUM(wc.n) AS games_in,
               ROUND(100.0 * SUM(wc.w) / SUM(wc.n), 1) AS raw_win_pct,
               ROUND(SUM(wc.n * (100.0 * wc.w / wc.n
                               - 100.0 * (at.w - wc.w) / (at.n - wc.n)))
                     / SUM(wc.n), 1) AS lift_vs_same_matchup
        FROM with_card wc
        JOIN arch_total at ON at.arch = wc.arch
        JOIN cards c ON c.id = wc.card_id
        WHERE at.n > wc.n
        GROUP BY c.name
        ORDER BY lift_vs_same_matchup DESC
        """,
    )
    fun sideboardLift(deckVersionId: Int?): Flow<List<SideboardRow>>

    /** Only rated games count: a missing rating means "not recorded", not
     *  "average", so it is excluded rather than allowed to skew the mean. */
    @Query(
        """
        SELECT g.starting_hand_quality AS hand_rating,
               COUNT(*) AS games,
               SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END) AS wins,
               ROUND(100.0 * SUM(CASE WHEN g.result = 'WIN' THEN 1 ELSE 0 END)
                     / COUNT(*), 1) AS win_pct
        FROM games g
        JOIN matches m ON m.id = g.match_id
        WHERE g.starting_hand_quality IS NOT NULL
          AND (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId)
        GROUP BY g.starting_hand_quality
        ORDER BY g.starting_hand_quality DESC
        """,
    )
    fun byHandQuality(deckVersionId: Int?): Flow<List<HandQualityRow>>

    /** A guard, not a stat: how much of the history is actually usable,
     *  so nothing above is read as authoritative over data never entered. */
    @Query(
        """
        SELECT
          (SELECT COUNT(*) FROM matches m
            WHERE (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId))
            AS matches,
          (SELECT COUNT(*) FROM games g JOIN matches m ON m.id = g.match_id
            WHERE (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId))
            AS games,
          (SELECT COUNT(*) FROM matches m WHERE m.archetype_id IS NULL
            AND (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId))
            AS matches_no_archetype,
          (SELECT COUNT(*) FROM games g JOIN matches m ON m.id = g.match_id
            WHERE g.starting_hand_quality IS NULL
            AND (:deckVersionId IS NULL OR m.deck_version_id = :deckVersionId))
            AS games_no_hand_rating
        """,
    )
    fun coverage(deckVersionId: Int?): Flow<CoverageRow>
}
