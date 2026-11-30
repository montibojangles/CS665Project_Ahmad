package com.ahmad.riftbound.ui.screen

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.compose.viewModel
import com.ahmad.riftbound.data.AppDatabase
import com.ahmad.riftbound.data.Validate
import com.ahmad.riftbound.data.dao.DeckVersionSummary
import com.ahmad.riftbound.data.dao.CardLookup
import com.ahmad.riftbound.data.dao.EventSummary
import com.ahmad.riftbound.data.entity.*
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.launch

/** One game as the form holds it, before it becomes a GameEntity. */
data class GameDraft(
    val onPlay: Boolean = true,
    val result: GameResult? = null,
    val handQuality: Int? = null,
    val playerScore: String = "",
    val opponentScore: String = "",
    /** cardId -> copies. Games 2 and 3 only; game 1 is pre-board. */
    val cardsIn: Map<Int, Int> = emptyMap(),
    val cardsOut: Map<Int, Int> = emptyMap(),
)

class LogViewModel(private val db: AppDatabase) : ViewModel() {
    private val dao = db.logDao()

    val deckVersions = dao.deckVersions()
    val archetypes = dao.archetypes()

    var deckVersionId by mutableStateOf<Int?>(null)
    var archetypeId by mutableStateOf<Int?>(null)
    var opponentNote by mutableStateOf("")

    var eventId by mutableStateOf<Int?>(null)
    var newEventName by mutableStateOf("")
    var roundNo by mutableStateOf("")
    val events = dao.recentEvents()
    var games by mutableStateOf(listOf(GameDraft()))
    var errors by mutableStateOf<List<String>>(emptyList())
    var saved by mutableStateOf(0)

    val canAddGame: Boolean
        get() {
            if (games.size >= 3) return false
            // a best-of-three stops the moment someone reaches two
            val wins = games.count { it.result == GameResult.WIN }
            val losses = games.count { it.result == GameResult.LOSS }
            return wins < 2 && losses < 2 && games.all { it.result != null }
        }

    fun setGame(index: Int, draft: GameDraft) {
        games = games.toMutableList().also { it[index] = draft }
    }

    fun addGame() {
        // the loser of the previous game chooses to go first
        val lastLost = games.lastOrNull()?.result == GameResult.LOSS
        games = games + GameDraft(onPlay = lastLost)
    }

    fun removeLastGame() {
        if (games.size > 1) games = games.dropLast(1)
    }

    fun reset() {
        archetypeId = null
        opponentNote = ""
        games = listOf(GameDraft())
        errors = emptyList()
        // the event is deliberately NOT cleared: logging a tournament means
        // several matches at the same event, so it stays and the round
        // advances instead
        roundNo = roundNo.toIntOrNull()?.let { (it + 1).toString() } ?: ""
    }

    var sideboardCards by mutableStateOf<List<CardLookup>>(emptyList())
    var mainCards by mutableStateOf<List<CardLookup>>(emptyList())

    fun loadDeckCards(versionId: Int) = viewModelScope.launch {
        sideboardCards = dao.cardsInZone(versionId, 4)
        mainCards = dao.cardsInZone(versionId, 1)
    }

    var pendingDelete by mutableStateOf<EventSummary?>(null)
    var deleteResult by mutableStateOf<String?>(null)

    fun askDelete(e: EventSummary) = viewModelScope.launch {
        deleteResult = null
        pendingDelete = e.copy(roundsUsed = dao.matchesAtEvent(e.id))
    }

    fun confirmDelete() = viewModelScope.launch {
        val e = pendingDelete ?: return@launch
        pendingDelete = null
        try {
            val affected = dao.deleteEvent(e.id)
            if (eventId == e.id) { eventId = null; roundNo = "" }
            deleteResult = "Deleted \"${e.name}\". $affected " +
                (if (affected == 1) "match is" else "matches are") +
                " now casual — their games are untouched."
        } catch (ex: Exception) {
            deleteResult = "Refused: ${ex.message}"
        }
    }

    fun createEvent() = viewModelScope.launch {
        val name = newEventName.trim()
        if (name.isEmpty()) return@launch
        val id = dao.insertEvent(
            EventEntity(name = name, eventDate = System.currentTimeMillis()),
        )
        eventId = id.toInt()
        newEventName = ""
        roundNo = "1"
    }

    fun save() {
        val dv = deckVersionId
        if (dv == null) {
            errors = listOf("Pick which deck version you played.")
            return
        }
        if (games.any { it.result == null }) {
            errors = listOf("Every game needs a result.")
            return
        }

        val round = roundNo.trim().toIntOrNull()
        val match = MatchEntity(
            deckVersionId = dv,
            archetypeId = archetypeId,
            opponentNote = opponentNote.trim().ifBlank { null },
            eventId = eventId,
            roundNo = if (eventId == null) null else round,
            playedAt = System.currentTimeMillis(),
        )
        val rows = games.mapIndexed { i, g ->
            val won = g.result == GameResult.WIN
            GameEntity(
                matchId = 0,                       // set inside logMatch
                gameNo = i + 1,
                onPlay = g.onPlay,
                result = g.result!!,
                // scores are the least likely thing to be remembered after
                // a game, so they default from the result when left blank
                playerScore = g.playerScore.toIntOrNull() ?: if (won) 8 else 0,
                opponentScore = g.opponentScore.toIntOrNull() ?: if (won) 0 else 8,
                startingHandQuality = g.handQuality,
            )
        }

        val problems = Validate.all(match, rows).toMutableList()
        games.forEachIndexed { i, g ->
            problems += Validate.sideboard(i + 1, g.cardsIn, g.cardsOut)
        }
        if (eventId != null && round == null) {
            problems += "Give a round number, or set the event to Casual."
        }
        if (problems.isNotEmpty()) {
            errors = problems
            return
        }
        errors = emptyList()
        viewModelScope.launch {
            val ev = eventId
            if (ev != null && round != null && dao.roundTaken(ev, round) > 0) {
                errors = listOf(
                    "Round $round of this event is already recorded. " +
                        "One match per round.",
                )
                return@launch
            }
            try {
                dao.logMatch(
                    match, rows,
                    cardsIn = games.map { it.cardsIn },
                    cardsOut = games.map { it.cardsOut },
                )
                saved++
                reset()
            } catch (e: Exception) {
                errors = listOf("The database refused it: ${e.message}")
            }
        }
    }

    class Factory(private val db: AppDatabase) : ViewModelProvider.Factory {
        @Suppress("UNCHECKED_CAST")
        override fun <T : ViewModel> create(modelClass: Class<T>): T =
            LogViewModel(db) as T
    }
}

@Composable
fun LogMatchScreen() {
    val db = AppDatabase.get(LocalContext.current)
    val vm: LogViewModel = viewModel(factory = LogViewModel.Factory(db))

    val decks by vm.deckVersions.collectAsState(emptyList())
    val archetypes by vm.archetypes.collectAsState(emptyList())
    val snackbar = remember { SnackbarHostState() }

    LaunchedEffect(vm.saved) {
        if (vm.saved > 0) snackbar.showSnackbar("Match saved")
    }

    Box(Modifier.fillMaxSize()) {
        Column(
            Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(16.dp),
        ) {
            val deck = decks.firstOrNull { it.deckVersionId == vm.deckVersionId }
            Picker(
                label = "Deck",
                value = deck?.let { "${it.deckName} · v${it.versionNo}" } ?: "Pick a deck",
                options = decks.map { it.deckVersionId to "${it.deckName} · v${it.versionNo}" },
                onPick = { vm.deckVersionId = it; it?.let(vm::loadDeckCards) },
            )

            val arch = archetypes.firstOrNull { it.id == vm.archetypeId }
            Picker(
                label = "Opponent",
                value = arch?.name ?: "Unknown",
                // null is a real choice: it means genuinely unknown, which
                // is different from guessing wrong
                options = listOf(null to "Unknown") + archetypes.map { it.id to it.name },
                onPick = { vm.archetypeId = it },
            )

            val events by vm.events.collectAsState(emptyList())
            val event = events.firstOrNull { it.id == vm.eventId }
            Picker(
                label = "Event",
                value = event?.let { "${it.name} (${it.roundsUsed} rounds logged)" }
                    ?: "Casual — no event",
                options = listOf<Pair<Int?, String>>(null to "Casual — no event") +
                    events.map { it.id to it.name },
                onPick = { vm.eventId = it; if (it == null) vm.roundNo = "" },
            )

            if (vm.eventId != null) {
                event?.let { e ->
                    TextButton(onClick = { vm.askDelete(e) }) {
                        Text("Delete this event", color = MaterialTheme.colorScheme.error)
                    }
                }
                OutlinedTextField(
                    value = vm.roundNo,
                    onValueChange = { if (it.all(Char::isDigit) && it.length <= 2) vm.roundNo = it },
                    label = { Text("Round") },
                    singleLine = true,
                    keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                    supportingText = {
                        Text("One match per round — the database enforces it")
                    },
                    modifier = Modifier.fillMaxWidth(),
                )
            } else {
                Row(
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    OutlinedTextField(
                        value = vm.newEventName,
                        onValueChange = { vm.newEventName = it },
                        label = { Text("New event (optional)") },
                        placeholder = { Text("Friday Locals") },
                        singleLine = true,
                        modifier = Modifier.weight(1f),
                    )
                    OutlinedButton(
                        onClick = { vm.createEvent() },
                        enabled = vm.newEventName.isNotBlank(),
                    ) { Text("Create") }
                }
            }

            OutlinedTextField(
                value = vm.opponentNote,
                onValueChange = { vm.opponentNote = it },
                label = { Text("Note (optional)") },
                placeholder = { Text("fast starts, no removal") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth(),
            )

            HorizontalDivider()

            vm.games.forEachIndexed { i, g ->
                GameCard(
                    number = i + 1,
                    g = g,
                    sideboard = vm.sideboardCards,
                    main = vm.mainCards,
                ) { vm.setGame(i, it) }
            }

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedButton(onClick = vm::addGame, enabled = vm.canAddGame) {
                    Text("Add game")
                }
                if (vm.games.size > 1) {
                    TextButton(onClick = vm::removeLastGame) { Text("Remove last") }
                }
            }

            if (vm.errors.isNotEmpty()) {
                Card(
                    colors = CardDefaults.cardColors(
                        containerColor = MaterialTheme.colorScheme.errorContainer,
                    ),
                ) {
                    Column(Modifier.padding(12.dp)) {
                        Text("Cannot save", fontWeight = FontWeight.SemiBold,
                            color = MaterialTheme.colorScheme.onErrorContainer)
                        vm.errors.forEach {
                            Text("• $it", style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onErrorContainer)
                        }
                    }
                }
            }

            vm.deleteResult?.let {
                Card(colors = CardDefaults.cardColors(
                    containerColor = MaterialTheme.colorScheme.secondaryContainer)) {
                    Text(it, Modifier.padding(12.dp),
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSecondaryContainer)
                }
            }

            Button(onClick = vm::save, modifier = Modifier.fillMaxWidth()) {
                Text("Save match")
            }
            Spacer(Modifier.height(48.dp))
        }
        SnackbarHost(snackbar, Modifier.align(Alignment.BottomCenter))
    }

    // Deleting an event is destructive and easy to misread, so the dialog
    // says exactly what survives: the matches do, as casual games.
    vm.pendingDelete?.let { e ->
        AlertDialog(
            onDismissRequest = { vm.pendingDelete = null },
            title = { Text("Delete \"${e.name}\"?") },
            text = {
                Text(
                    if (e.roundsUsed == 0) {
                        "No matches were played at this event."
                    } else {
                        "${e.roundsUsed} matches were played here. They are KEPT and " +
                            "become casual matches, losing only their round numbers. " +
                            "Their games and sideboard records are untouched."
                    },
                )
            },
            confirmButton = {
                TextButton(onClick = { vm.confirmDelete() }) {
                    Text("Delete event", color = MaterialTheme.colorScheme.error)
                }
            },
            dismissButton = {
                TextButton(onClick = { vm.pendingDelete = null }) { Text("Cancel") }
            },
        )
    }
}

@Composable
private fun GameCard(
    number: Int,
    g: GameDraft,
    sideboard: List<CardLookup>,
    main: List<CardLookup>,
    onChange: (GameDraft) -> Unit,
) {
    Card {
        Column(Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("Game $number", fontWeight = FontWeight.SemiBold)

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                FilterChip(
                    selected = g.onPlay,
                    onClick = { onChange(g.copy(onPlay = true)) },
                    label = { Text("On the play") },
                )
                FilterChip(
                    selected = !g.onPlay,
                    onClick = { onChange(g.copy(onPlay = false)) },
                    label = { Text("On the draw") },
                )
            }

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                GameResult.entries.forEach { r ->
                    FilterChip(
                        selected = g.result == r,
                        onClick = { onChange(g.copy(result = r)) },
                        label = { Text(r.name.lowercase().replaceFirstChar { it.uppercase() }) },
                    )
                }
            }

            Column {
                Text("Opening hand  ·  1 unplayable, 5 ideal",
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    (1..5).forEach { n ->
                        FilterChip(
                            selected = g.handQuality == n,
                            // tapping the selected one clears it: not
                            // recorded is a real value, not a 3
                            onClick = {
                                onChange(g.copy(handQuality = if (g.handQuality == n) null else n))
                            },
                            label = { Text("$n") },
                        )
                    }
                }
            }

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ScoreField("You", g.playerScore) { onChange(g.copy(playerScore = it)) }
                ScoreField("Them", g.opponentScore) { onChange(g.copy(opponentScore = it)) }
            }

            // Game 1 is played pre-board, so there is nothing to swap yet.
            if (number > 1) {
                HorizontalDivider()
                val ins = g.cardsIn.values.sum()
                val outs = g.cardsOut.values.sum()
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text("Sideboarding", style = MaterialTheme.typography.labelMedium,
                        fontWeight = FontWeight.SemiBold)
                    Spacer(Modifier.width(8.dp))
                    Text(
                        if (ins == outs) "$ins in · $outs out"
                        else "$ins in · $outs out — must match",
                        style = MaterialTheme.typography.labelSmall,
                        color = if (ins == outs) MaterialTheme.colorScheme.onSurfaceVariant
                        else MaterialTheme.colorScheme.error,
                    )
                }
                if (sideboard.isEmpty()) {
                    Text(
                        "This deck has no sideboard.",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                } else {
                    CardPicker("Bring in", sideboard, g.cardsIn) {
                        onChange(g.copy(cardsIn = it))
                    }
                    CardPicker("Take out", main, g.cardsOut) {
                        onChange(g.copy(cardsOut = it))
                    }
                }
            }
        }
    }
}

/**
 * Tap a card to cycle 0 -> 1 -> 2 -> 3 -> 0 copies.
 */
@OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)
@Composable
private fun CardPicker(
    label: String,
    cards: List<CardLookup>,
    chosen: Map<Int, Int>,
    onChange: (Map<Int, Int>) -> Unit,
) {
    Column {
        Text(label, style = MaterialTheme.typography.labelSmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        FlowRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            cards.forEach { c ->
                val n = chosen[c.id] ?: 0
                FilterChip(
                    selected = n > 0,
                    onClick = {
                        val next = (n + 1) % 4
                        onChange(
                            if (next == 0) chosen - c.id else chosen + (c.id to next),
                        )
                    },
                    label = {
                        Text(
                            if (n > 0) "$n× ${c.name.take(16)}" else c.name.take(16),
                            style = MaterialTheme.typography.labelSmall,
                        )
                    },
                )
            }
        }
    }
}

@Composable
private fun RowScope.ScoreField(label: String, value: String, onChange: (String) -> Unit) {
    OutlinedTextField(
        value = value,
        onValueChange = { if (it.length <= 1 && it.all(Char::isDigit)) onChange(it) },
        label = { Text(label) },
        placeholder = { Text("—") },
        singleLine = true,
        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
        modifier = Modifier.weight(1f),
    )
}

@Composable
private fun <T> Picker(
    label: String,
    value: String,
    options: List<Pair<T, String>>,
    onPick: (T) -> Unit,
) {
    var open by remember { mutableStateOf(false) }
    Column {
        Text(label, style = MaterialTheme.typography.labelMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        Box {
            OutlinedButton(onClick = { open = true }, modifier = Modifier.fillMaxWidth()) {
                Text(value, Modifier.weight(1f))
                Text("▾")
            }
            DropdownMenu(expanded = open, onDismissRequest = { open = false }) {
                options.forEach { (key, text) ->
                    DropdownMenuItem(
                        text = { Text(text) },
                        onClick = { onPick(key); open = false },
                    )
                }
            }
        }
    }
}
