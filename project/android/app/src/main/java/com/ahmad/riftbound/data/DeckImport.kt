package com.ahmad.riftbound.data

import com.ahmad.riftbound.data.dao.CardLookup

/**
 * Parses a pasted decklist, the way the online deck sites accept them.
 *
 * FORMAT -- only three markers are required:
 *
 *     Legend: Rek'sai - Void Burrower
 *     Champion: Rek'Sai - Breacher
 *
 *     3 Carrion Dredger
 *     1 Forbidding Waste
 *     6 Fury Rune
 *
 *     Sideboard:
 *     2 Thermo Beam
 *
 * Everything else is inferred from the catalogue. A Battlefield card goes
 * to the BATTLEFIELD zone and a Rune to RUNE because their card type says
 * so -- the person pasting does not have to label them.
 *
 * The three markers are needed because they are the things the catalogue
 * CANNOT tell us:
 *   - MAIN vs SIDEBOARD: both hold Units, Spells and Gear, so the card
 *     type does not distinguish them.
 *   - The legend and the chosen champion are COLUMNS on deck_versions, not
 *     rows in the card list, so they are not in the 39 cards at all. And
 *     49 of 95 characters have more than one Champion card, so "the
 *     champion" cannot be guessed either.
 */
object DeckImport {

    data class Line(
        val zone: String,
        val cardId: Int,
        val cardName: String,
        val qty: Int,
        val domains: Set<Int> = emptySet(),
    )

    private fun domainsOf(c: CardLookup): Set<Int> =
        c.domains?.split(',')?.mapNotNull { it.trim().toIntOrNull() }?.toSet().orEmpty()

    data class Result(
        val deckName: String,
        val legend: CardLookup?,
        val champion: CardLookup?,
        val lines: List<Line>,
        val errors: List<String>,
        val warnings: List<String>,
    ) {
        val ok: Boolean get() = errors.isEmpty() && legend != null && champion != null
    }

    private val QTY = Regex("""^\s*(?:(\d+)\s*[xX]?\s+)?(.+?)\s*$""")
    private val ZONE_FOR_TYPE = mapOf("Battlefield" to "BATTLEFIELD", "Rune" to "RUNE")

    /**
     * Catalogue names are not typed consistently -- the same character is
     * "Rek'sai" on one card and "Rek'Sai" on another Matching on a normalised key makes the import tolerant of all 
     */
    fun norm(s: String): String =
        s.lowercase().replace(",", " -").replace(Regex("[^a-z0-9]"), "")

    fun parse(
        text: String,
        deckName: String,
        catalogue: Map<String, CardLookup>,   // keyed by norm(name)
    ): Result {
        val errors = mutableListOf<String>()
        val warnings = mutableListOf<String>()
        val lines = mutableListOf<Line>()
        var legend: CardLookup? = null
        var champion: CardLookup? = null
        var section = "MAIN"

        text.lineSequence().forEachIndexed { i, raw ->
            val s = raw.trim()
            if (s.isEmpty() || s.startsWith("//") || s.startsWith("#")) return@forEachIndexed
            val low = s.lowercase()
            val where = "line ${i + 1}"

            when {
                low.startsWith("legend:") -> {
                    val name = s.substringAfter(':').trim()
                    val card = catalogue[norm(name)]
                    when {
                        card == null -> errors += "$where: unknown card \"$name\"."
                        !card.isLegend -> errors += "$where: \"${card.name}\" is not a Legend."
                        legend != null -> errors += "$where: a deck has exactly one legend."
                        else -> legend = card
                    }
                }
                low.startsWith("champion:") -> {
                    val name = s.substringAfter(':').trim()
                    val card = catalogue[norm(name)]
                    when {
                        card == null -> errors += "$where: unknown card \"$name\"."
                        !card.isChampion ->
                            errors += "$where: \"${card.name}\" is not a Champion card."
                        champion != null -> errors += "$where: only one chosen champion."
                        else -> champion = card
                    }
                }
                low.trimEnd(':') in setOf("sideboard", "side", "sb") -> section = "SIDEBOARD"
                low.trimEnd(':') in setOf("main", "maindeck", "main deck", "deck",
                    "battlefields", "battlefield", "runes", "rune") -> section = "MAIN"
                else -> {
                    val m = QTY.find(s)
                    if (m == null) {
                        errors += "$where: could not read \"$s\"."
                        return@forEachIndexed
                    }
                    val qty = m.groupValues[1].toIntOrNull() ?: 1
                    val name = m.groupValues[2]
                    val card = catalogue[norm(name)]
                    if (card == null) {
                        errors += "$where: unknown card \"$name\"."
                        return@forEachIndexed
                    }
                    if (qty < 1) {
                        errors += "$where: quantity must be at least 1."
                        return@forEachIndexed
                    }
                    val zone =
                        if (section == "SIDEBOARD") "SIDEBOARD"
                        else ZONE_FOR_TYPE[card.type] ?: "MAIN"
                    lines += Line(zone, card.id, card.name, qty, domainsOf(card))
                }
            }
        }

        if (legend == null) errors += "No legend. Add a line like \"Legend: <card>\"."
        if (champion == null) {
            errors += "No chosen champion. Add a line like \"Champion: <card>\"."
        }

        // The rule the composite foreign keys enforce in the database. It is
        // checked here too so the person sees a sentence rather than a
        // FOREIGN KEY failure.
        val lg = legend
        val cp = champion
        if (lg != null && cp != null && lg.characterId != cp.characterId) {
            errors += "The chosen champion must be the same character as the legend: " +
                "\"${lg.name}\" and \"${cp.name}\" are different characters."
        }

        errors += zoneErrors(lines)
        if (lg != null) errors += runeErrors(lines, lg)
        if (lines.none { it.zone == "SIDEBOARD" }) {
            warnings += "No sideboard. That is legal — the Azir list has none."
        }
        return Result(deckName, legend, champion, lines, errors, warnings)
    }

    private fun runeErrors(lines: List<Line>, legend: CardLookup): List<String> = buildList {
        val allowed = domainsOf(legend)
        if (allowed.isEmpty()) return@buildList          // unknown, do not guess
        lines.filter { it.zone == "RUNE" }.forEach { rune ->
            val stray = rune.domains - allowed
            if (stray.isNotEmpty()) {
                add(
                    "${rune.cardName} does not match the legend's domains. " +
                        "A deck's runes may only use the two domains of its legend.",
                )
            }
        }
    }

    private fun zoneErrors(lines: List<Line>): List<String> = buildList {
        data class Rule(val total: IntRange, val maxCopies: Int?, val label: String)
        val rules = mapOf(
            "MAIN" to Rule(39..39, 3, "main deck"),
            "BATTLEFIELD" to Rule(3..3, 1, "battlefields"),
            "RUNE" to Rule(12..12, null, "runes"),
            "SIDEBOARD" to Rule(0..10, 3, "sideboard"),
        )
        for ((zone, rule) in rules) {
            val inZone = lines.filter { it.zone == zone }
            val total = inZone.sumOf { it.qty }
            if (total !in rule.total) {
                val want = if (rule.total.first == rule.total.last) "${rule.total.first}"
                else "${rule.total.first}-${rule.total.last}"
                add("The ${rule.label} must be $want cards; this list has $total.")
            }
            rule.maxCopies?.let { cap ->
                inZone.filter { it.qty > cap }.forEach {
                    add("${it.cardName}: ${it.qty} copies in the ${rule.label}, max $cap.")
                }
            }
            inZone.groupBy { it.cardName }.filter { it.value.size > 1 }.keys.forEach {
                add("$it appears more than once in the ${rule.label}; combine the lines.")
            }
        }
    }
}
