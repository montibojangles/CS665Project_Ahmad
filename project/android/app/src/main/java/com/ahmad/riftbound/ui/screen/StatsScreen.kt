package com.ahmad.riftbound.ui.screen

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.compose.viewModel
import com.ahmad.riftbound.data.AppDatabase
import com.ahmad.riftbound.data.dao.*
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.flatMapLatest

/**
 * The stats screen: the queries from project/queries/01_stats.sql, live.
 *
 * Most statistics are DECK-SPECIFIC.
 * the picker at the top scopes every section to one deck version.
 *
 * the exception is "By deck version", which IS the comparison between
 * versions; scoping it would leave one row with nothing to compare against.
 */
@OptIn(ExperimentalCoroutinesApi::class)
class StatsViewModel(private val db: AppDatabase) : ViewModel() {
    private val dao = db.statsDao()

    /** null = all decks. */
    val selected = MutableStateFlow<Int?>(null)

    val deckVersions: Flow<List<DeckVersionSummary>> = db.logDao().deckVersions()

    // flatMapLatest re-runs the query whenever the selection changes and
    // drops the in-flight one, so a fast tap through the menu cannot land
    // an older result on top of a newer one.
    val archetypes = selected.flatMapLatest { dao.winRateByArchetype(it) }
    val playDraw = selected.flatMapLatest { dao.playVsDraw(it) }
    val sideboard = selected.flatMapLatest { dao.sideboardLift(it) }
    val handQuality = selected.flatMapLatest { dao.byHandQuality(it) }
    val coverage = selected.flatMapLatest { dao.coverage(it) }

    /** Unscoped on purpose -- see the class comment. */
    val versions: Flow<List<VersionRow>> = dao.byDeckVersion()

    class Factory(private val db: AppDatabase) : ViewModelProvider.Factory {
        @Suppress("UNCHECKED_CAST")
        override fun <T : ViewModel> create(modelClass: Class<T>): T =
            StatsViewModel(db) as T
    }
}

@Composable
fun StatsScreen() {
    val db = AppDatabase.get(LocalContext.current)
    val vm: StatsViewModel = viewModel(factory = StatsViewModel.Factory(db))

    val selected by vm.selected.collectAsState()
    val deckVersions by vm.deckVersions.collectAsState(emptyList())
    val archetypes by vm.archetypes.collectAsState(emptyList())
    val playDraw by vm.playDraw.collectAsState(emptyList())
    val versions by vm.versions.collectAsState(emptyList())
    val sideboard by vm.sideboard.collectAsState(emptyList())
    val hands by vm.handQuality.collectAsState(emptyList())
    val coverage by vm.coverage.collectAsState(null)

    val current = deckVersions.firstOrNull { it.deckVersionId == selected }
    val label = current?.let { "${it.deckName} · v${it.versionNo}" } ?: "All decks"

    LazyColumn(
        Modifier.fillMaxSize().padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(20.dp),
        contentPadding = PaddingValues(vertical = 16.dp),
    ) {
        item {
            Column {
                DeckPicker(label, deckVersions) { vm.selected.value = it }
                coverage?.let { c ->
                    Spacer(Modifier.height(6.dp))
                    Text(
                        "${c.matches} matches · ${c.games} games" +
                            if (c.gamesNoHandRating > 0)
                                " · ${c.gamesNoHandRating} unrated" else "",
                        style = MaterialTheme.typography.labelMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
            }
        }

        item {
            Section("Win rate by matchup", "Game level, the better estimate of the deck") {
                if (archetypes.isEmpty()) NoData("No games recorded for this deck yet.")
                else {
                    Row4("Archetype", "Games", "Match %", "Game %", header = true)
                    archetypes.forEach {
                        Row4(it.archetype, "${it.games}",
                            pct(it.matchWinPct), pct(it.gameWinPct))
                    }
                }
            }
        }

        item {
            Section("On the play vs on the draw",
                "A match has no single value for this — only a game does") {
                if (playDraw.isEmpty()) NoData("No games recorded for this deck yet.")
                else {
                    Row4("Starting", "Games", "Wins", "Win %", header = true)
                    playDraw.forEach {
                        Row4(it.starting, "${it.games}", "${it.wins}", pct(it.winPct))
                    }
                }
            }
        }

        item {
            Section("Sideboard lift",
                "Controlled for matchup: a raw win rate is confounded by which " +
                    "matchups a card gets brought in against") {
                if (sideboard.isEmpty()) {
                    NoData(
                        if (selected == null) "No sideboarding recorded yet."
                        else "This deck has no sideboard, so nothing was ever " +
                            "brought in. The Azir list has none.",
                    )
                } else {
                    Row4("Card", "Games", "Raw %", "Lift", header = true)
                    sideboard.forEach {
                        Row4(it.card.take(18), "${it.gamesIn}",
                            pct(it.rawWinPct), signed(it.lift))
                    }
                }
            }
        }

        item {
            Section("Opening hand quality", "Rated games only; unrated games are excluded") {
                if (hands.isEmpty()) NoData("No rated games for this deck yet.")
                else {
                    Row4("Rating", "Games", "Wins", "Win %", header = true)
                    hands.forEach {
                        Row4("${it.handRating}", "${it.games}", "${it.wins}", pct(it.winPct))
                    }
                }
            }
        }

        item {
            Section("Every deck version",
                "Always across all decks — this table IS the comparison") {
                Row4("Deck", "Ver", "Games", "Game %", header = true)
                versions.forEach {
                    Row4(it.deck.take(16), "v${it.ver}", "${it.games}",
                        pct(it.gameWinPct))
                }
            }
        }
    }
}

@Composable
private fun DeckPicker(
    label: String,
    options: List<DeckVersionSummary>,
    onPick: (Int?) -> Unit,
) {
    var open by remember { mutableStateOf(false) }
    Box {
        OutlinedButton(onClick = { open = true }) {
            Text(label)
            Spacer(Modifier.width(8.dp))
            Text("▾")
        }
        DropdownMenu(expanded = open, onDismissRequest = { open = false }) {
            DropdownMenuItem(
                text = { Text("All decks") },
                onClick = { onPick(null); open = false },
            )
            options.forEach { d ->
                DropdownMenuItem(
                    text = { Text("${d.deckName} · v${d.versionNo}") },
                    onClick = { onPick(d.deckVersionId); open = false },
                )
            }
        }
    }
}

@Composable
private fun Section(title: String, subtitle: String, body: @Composable () -> Unit) {
    Column {
        Text(title, style = MaterialTheme.typography.titleMedium,
            fontWeight = FontWeight.SemiBold)
        Text(subtitle, style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        Spacer(Modifier.height(8.dp))
        Card { Column(Modifier.padding(12.dp)) { body() } }
    }
}

@Composable
private fun NoData(message: String) = Text(
    message,
    style = MaterialTheme.typography.bodySmall,
    color = MaterialTheme.colorScheme.onSurfaceVariant,
    modifier = Modifier.padding(vertical = 4.dp),
)

@Composable
private fun Row4(a: String, b: String, c: String, d: String, header: Boolean = false) {
    val weight = if (header) FontWeight.SemiBold else FontWeight.Normal
    val colour = if (header) MaterialTheme.colorScheme.onSurfaceVariant
    else MaterialTheme.colorScheme.onSurface
    Row(Modifier.fillMaxWidth().padding(vertical = 3.dp),
        verticalAlignment = Alignment.CenterVertically) {
        Text(a, Modifier.weight(2.4f), fontWeight = weight, color = colour, fontSize = 13.sp)
        listOf(b, c, d).forEach {
            Text(it, Modifier.weight(1f), fontWeight = weight, color = colour,
                fontSize = 13.sp, textAlign = TextAlign.End)
        }
    }
}

private fun pct(v: Double) = "%.1f".format(v)
private fun signed(v: Double) = (if (v >= 0) "+" else "") + "%.1f".format(v)
