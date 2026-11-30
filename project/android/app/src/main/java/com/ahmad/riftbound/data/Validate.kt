package com.ahmad.riftbound.data

import com.ahmad.riftbound.data.entity.GameEntity
import com.ahmad.riftbound.data.entity.GameResult
import com.ahmad.riftbound.data.entity.MatchEntity

/**
 * The CHECK constraints from 01_schema.sql, re-stated in Kotlin.
 *
 * Room cannot declare CHECK, so without this the app would happily insert
 * a 9-0 game or a fourth game in a best-of-three -- rows the canonical
 * MySQL schema rejects outright. This is the weakest point of the port and
 * it is deliberate: the database remains the source of truth for the rules,
 * and every constraint it enforces is mirrored here with the same wording.
 *
 * Each function returns the problems found, empty meaning valid, rather
 * than throwing, the UI shows all of them at once instead of making the
 * user fix one error per attempt.
 */
object Validate {

    /** ck_g_no, ck_g_pscore, ck_g_oscore, ck_g_one_eight, ck_g_hand */
    fun game(g: GameEntity): List<String> = buildList {
        if (g.gameNo !in 1..3) {
            add("Game number must be 1-3 (best-of-three); got ${g.gameNo}.")
        }
        if (g.playerScore !in 0..8) {
            add("Your score must be 0-8 (race to 8); got ${g.playerScore}.")
        }
        if (g.opponentScore !in 0..8) {
            add("Opponent score must be 0-8; got ${g.opponentScore}.")
        }
        if (g.playerScore == 8 && g.opponentScore == 8) {
            add("Both players cannot reach 8 — the first to 8 ends the game.")
        }
        g.startingHandQuality?.let {
            if (it !in 1..5) add("Opening hand rating must be 1-5; got $it.")
        }
    }

    /** ck_m_round: a round number is meaningless without an event. */
    fun match(m: MatchEntity): List<String> = buildList {
        if (m.roundNo != null && m.eventId == null) {
            add("A round number needs an event — casual matches have neither.")
        }
        if (m.roundNo != null && m.roundNo < 1) {
            add("Round number must be 1 or greater.")
        }
    }

    /**
     * Rules the database cannot express at all, because a CHECK constraint
     * cannot see other rows. These span the set of games in one match.
     */
    fun matchShape(games: List<GameEntity>): List<String> = buildList {
        if (games.isEmpty()) {
            add("A match needs at least one game.")
            return@buildList
        }
        if (games.size > 3) add("A best-of-three cannot have ${games.size} games.")

        val numbers = games.map { it.gameNo }
        if (numbers.distinct().size != numbers.size) {
            add("Two games share a number — game_no is unique within a match.")
        }
        if (numbers.sorted() != (1..games.size).toList()) {
            add("Games must be numbered 1, 2, 3 in order with no gaps.")
        }

        val wins = games.count { it.result == GameResult.WIN }
        val losses = games.count { it.result == GameResult.LOSS }
        if (wins > 2 || losses > 2) {
            add("A best-of-three ends at two wins — this has $wins wins and $losses losses.")
        }
        // a third game only exists when the first two were split
        if (games.size == 3 && (wins == 0 || losses == 0)) {
            add("A third game only happens at 1-1; this is $wins-$losses.")
        }
    }

    /**
     * Sideboarding preserves deck size: a 39-card main deck is still 39
     * afterwards, so the copies coming in must equal the copies going out.
     */
    fun sideboard(gameNo: Int, cardsIn: Map<Int, Int>, cardsOut: Map<Int, Int>): List<String> =
        buildList {
            val ins = cardsIn.values.sum()
            val outs = cardsOut.values.sum()
            if (gameNo == 1 && (ins > 0 || outs > 0)) {
                add("Game 1 is played pre-board — nothing can be swapped yet.")
            }
            if (ins != outs) {
                add(
                    "Game $gameNo: $ins in and $outs out. Sideboarding has to keep " +
                        "the deck the same size.",
                )
            }
        }

    fun all(match: MatchEntity, games: List<GameEntity>): List<String> =
        match(match) + matchShape(games) + games.flatMap { game(it) }
}
