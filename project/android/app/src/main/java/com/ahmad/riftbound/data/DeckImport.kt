package com.ahmad.riftbound.data

import com.ahmad.riftbound.data.dao.CardLookup

/**
 * Parses a pasted decklist in the format the online deck sites emit.
 *
 * FORMAT a header on its own line, then quantity + name:
 *
 *     Legend:
 *     1 Ambessa, Matriarch of War
 *
 *     Champion:
 *     1 Ambessa, Respected and Feared
 *
 *     MainDeck:
 *     3 First Mate
 *     3 Punch First
 *
 *     Battlefields:
 *     1 Sunken Temple
 *
 *     Runes:
 *     6 Body Rune
 *     6 Order Rune
 *
 *     Sideboard:
 *     3 Ruin Runner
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

    private val SECTION = mapOf(
        "legend" to "LEGEND",
        "legends" to "LEGEND",
        "champion" to "CHAMPION",
        "champions" to "CHAMPION",
        "main" to "MAIN",
        "maindeck" to "MAIN",
        "main deck" to "MAIN",
        "deck" to "MAIN",
        "battlefield" to "BATTLEFIELD",
        "battlefields" to "BATTLEFIELD",
        "rune" to "RUNE",
        "runes" to "RUNE",
        "sideboard" to "SIDEBOARD",
        "side" to "SIDEBOARD",
        "sb" to "SIDEBOARD",
    )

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

        fun takeLegend(name: String, where: String) {
            val card = catalogue[norm(name)]
            when {
                card == null -> errors += "$where: unknown card \"$name\"."
                !card.isLegend -> errors += "$where: \"${card.name}\" is not a Legend."
                legend != null -> errors += "$where: a deck has exactly one legend."
                else -> legend = card
            }
        }

        fun takeChampion(name: String, where: String) {
            val card = catalogue[norm(name)]
            when {
                card == null -> errors += "$where: unknown card \"$name\"."
                !card.isChampion ->
                    errors += "$where: \"${card.name}\" is not a Champion card."
                champion != null -> errors += "$where: only one chosen champion."
                else -> champion = card
            }
        }

        text.lineSequence().forEachIndexed { i, raw ->
            val s = raw.trim()
            if (s.isEmpty() || s.startsWith("//") || s.startsWith("#")) return@forEachIndexed
            val where = "line ${i + 1}"
            val low = s.lowercase()

            // ---- a section header? ----------------------------------------
            val colon = s.indexOf(':')
            if (colon >= 0) {
                val sec = SECTION[low.substring(0, colon).trim()]
                if (sec != null) {
                    val inline = s.substring(colon + 1).trim()
                    if (inline.isEmpty()) {
                        // Canonical form: the header opens a section and the
                        // card is on the following line(s).
                        section = sec
                    } else when (sec) {
                        // Legacy inline form. Consume the name and leave the
                        // section alone: the lists written this way have no
                        // MainDeck header, so the cards that follow are main
                        // deck and must stay that way.
                        "LEGEND" -> takeLegend(inline, where)
                        "CHAMPION" -> takeChampion(inline, where)
                        else -> section = sec
                    }
                    return@forEachIndexed
                }
            }

            // ---- a quantity + name line -----------------------------------
            val m = QTY.find(s)
            if (m == null) {
                errors += "$where: could not read \"$s\"."
                return@forEachIndexed
            }
            val qty = m.groupValues[1].toIntOrNull() ?: 1
            val name = m.groupValues[2]
            if (qty < 1) {
                errors += "$where: quantity must be at least 1."
                return@forEachIndexed
            }

            // Under a Legend:/Champion: header the line names that card, not
            // a deck slot. The sites write it with a quantity of 1.
            if (section == "LEGEND" || section == "CHAMPION") {
                if (qty != 1) {
                    errors += "$where: a deck has exactly one " +
                        if (section == "LEGEND") "legend." else "chosen champion."
                    return@forEachIndexed
                }
                if (section == "LEGEND") takeLegend(name, where) else takeChampion(name, where)
                return@forEachIndexed
            }

            val card = catalogue[norm(name)]
            if (card == null) {
                errors += "$where: unknown card \"$name\"."
                return@forEachIndexed
            }
            val typeZone = ZONE_FOR_TYPE[card.type]

            // An explicit Battlefields:/Runes: header is a claim about the
            // card that its type can check. Saying so beats silently filing
            // the card somewhere else and failing a zone total later.
            if ((section == "BATTLEFIELD" || section == "RUNE") && typeZone != section) {
                val under = if (section == "BATTLEFIELD") "Battlefields" else "Runes"
                errors += "$where: \"${card.name}\" is a ${card.type}; " +
                    "it cannot be listed under $under."
                return@forEachIndexed
            }

            // A sideboard line stays in the sideboard whatever its type.
            // Otherwise the card's own type settles Battlefield and Rune,
            // and everything else is main deck.
            val zone = if (section == "SIDEBOARD") "SIDEBOARD" else typeZone ?: "MAIN"
            lines += Line(zone, card.id, card.name, qty, domainsOf(card))
        }

        if (legend == null) errors += "No legend. Add a \"Legend:\" line."
        if (champion == null) errors += "No chosen champion. Add a \"Champion:\" line."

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
