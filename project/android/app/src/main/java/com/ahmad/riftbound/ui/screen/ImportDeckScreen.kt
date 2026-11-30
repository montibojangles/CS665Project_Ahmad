package com.ahmad.riftbound.ui.screen

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.compose.viewModel
import com.ahmad.riftbound.data.AppDatabase
import com.ahmad.riftbound.data.DeckImport
import com.ahmad.riftbound.data.dao.CardLookup
import com.ahmad.riftbound.data.dao.DeckVersionSummary
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

private const val SAMPLE = """Legend: Rek'sai - Void Burrower
Champion: Rek'Sai - Breacher

3 Carrion Dredger
3 Escaped Grayback
3 Faithful Manufactor
3 Falling Star
3 Inferna
3 Noxus Hopeful
3 Undertitan
3 Void Rush
2 Blood Rush
2 Cleave
2 Cull the Weak
2 Daring Poro
2 Hidden Blade
2 Noxian Emissary
1 Ashe - Focused
1 Pyke - Dockside Butcher
1 Vi - Peacekeeper
1 Forbidding Waste
1 The Candlelit Sanctum
1 Trifarian War Camp
6 Fury Rune
6 Order Rune

Sideboard:
2 Ferrous Forerunner
2 Forge of the Future
2 Thermo Beam
1 Brittle Steel
1 Decree of Unity
1 Hextech Ray
1 Imperial Decree"""

class ImportViewModel(private val db: AppDatabase) : ViewModel() {
    private val dao = db.logDao()

    var text by mutableStateOf("")
    var deckName by mutableStateOf("")
    var result by mutableStateOf<DeckImport.Result?>(null)
    var savedVersion by mutableStateOf<Int?>(null)
    var editingFrom by mutableStateOf<String?>(null)
    val deckVersions = dao.deckVersions()
    var saveError by mutableStateOf<String?>(null)
    private var catalogue: Map<String, CardLookup> = emptyMap()

    fun loadSample() { text = SAMPLE; deckName = "Rek'Sai Fury/Order"; result = null }

    /**
     * Loads an existing deck version into the editor as text.
     *
     * Saving afterwards creates the NEXT version rather than changing this
     * one, because the deck name is unchanged and importDeck() bumps
     * version_no. Matches already played keep pointing at the version they
     * were played with
     */
    fun loadVersion(v: DeckVersionSummary) = viewModelScope.launch {
        val lines = withContext(Dispatchers.IO) { dao.deckLines(v.deckVersionId) }
        val main = lines.filter { it.zone != "SIDEBOARD" }
        val side = lines.filter { it.zone == "SIDEBOARD" }
        text = buildString {
            appendLine("Legend: ${v.legendName}")
            appendLine("Champion: ${v.championName}")
            appendLine()
            main.forEach { appendLine("${it.quantity} ${it.name}") }
            if (side.isNotEmpty()) {
                appendLine()
                appendLine("Sideboard:")
                side.forEach { appendLine("${it.quantity} ${it.name}") }
            }
        }.trimEnd()
        deckName = v.deckName
        editingFrom = "${v.deckName} v${v.versionNo}"
        result = null; savedVersion = null; saveError = null
    }


    fun check() = viewModelScope.launch {
        savedVersion = null; saveError = null
        if (catalogue.isEmpty()) {
            catalogue = withContext(Dispatchers.IO) {
                dao.cardLookup().associateBy { DeckImport.norm(it.name) }
            }
        }
        result = DeckImport.parse(
            text, deckName.trim().ifBlank { "Imported deck" }, catalogue,
        )
    }

    fun save() = viewModelScope.launch {
        val r = result ?: return@launch
        if (!r.ok) return@launch
        try {
            val zones = withContext(Dispatchers.IO) {
                listOf("MAIN", "BATTLEFIELD", "RUNE", "SIDEBOARD")
                    .associateWith { dao.zoneId(it) }
            }
            val rows = r.lines.map { Triple(it.cardId, zones[it.zone]!!, it.qty) }
            savedVersion = withContext(Dispatchers.IO) {
                dao.importDeck(
                    deckName = r.deckName,
                    characterId = r.legend!!.characterId!!,
                    legendCardId = r.legend!!.id,
                    championCardId = r.champion!!.id,
                    notes = "Imported from a pasted decklist.",
                    cards = rows,
                )
            }
            result = null; text = ""
        } catch (e: Exception) {
            // The database gets the last word. If something slipped past the
            // checks above, this is the composite foreign key refusing it.
            saveError = e.message ?: e.toString()
        }
    }

    class Factory(private val db: AppDatabase) : ViewModelProvider.Factory {
        @Suppress("UNCHECKED_CAST")
        override fun <T : ViewModel> create(modelClass: Class<T>): T =
            ImportViewModel(db) as T
    }
}

@Composable
fun ImportDeckScreen() {
    val db = AppDatabase.get(LocalContext.current)
    val vm: ImportViewModel = viewModel(factory = ImportViewModel.Factory(db))
    val r = vm.result
    val versions by vm.deckVersions.collectAsState(emptyList())

    Column(
        Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Text("Paste a decklist", style = MaterialTheme.typography.titleMedium,
            fontWeight = FontWeight.SemiBold)
        Text(
            "Mark the legend, the champion and the sideboard. Battlefields and " +
                "runes are recognised from the card itself.",
            style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
        )

        OutlinedTextField(
            value = vm.deckName,
            onValueChange = { vm.deckName = it },
            label = { Text("Deck name") },
            placeholder = { Text("Rek'Sai Fury/Order") },
            singleLine = true,
            modifier = Modifier.fillMaxWidth(),
        )
        Text(
            "An existing name adds a new VERSION of that deck, so past " +
                "matches keep pointing at the list they were played with.",
            style = MaterialTheme.typography.labelSmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
        )

        OutlinedTextField(
            value = vm.text,
            onValueChange = { vm.text = it; vm.result = null },
            label = { Text("Decklist") },
            placeholder = { Text("Legend: …\nChampion: …\n\n3 Card name\n…") },
            textStyle = MaterialTheme.typography.bodySmall.copy(
                fontFamily = FontFamily.Monospace, fontSize = 12.sp,
            ),
            modifier = Modifier.fillMaxWidth().heightIn(min = 180.dp),
        )

        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { vm.check() }, enabled = vm.text.isNotBlank()) {
                Text("Check")
            }
            OutlinedButton(onClick = { vm.loadSample() }) { Text("Paste sample") }
            Box {
                var open by remember { mutableStateOf(false) }
                OutlinedButton(onClick = { open = true }) { Text("Edit a version") }
                DropdownMenu(open, onDismissRequest = { open = false }) {
                    if (versions.isEmpty()) {
                        DropdownMenuItem(text = { Text("No decks yet") }, onClick = {})
                    }
                    versions.forEach { v ->
                        DropdownMenuItem(
                            text = { Text("${v.deckName} · v${v.versionNo}") },
                            onClick = { vm.loadVersion(v); open = false },
                        )
                    }
                }
            }
        }

        vm.editingFrom?.let {
            Text(
                "Editing a copy of $it. Saving creates the next version — " +
                    "the old one and its matches are untouched.",
                style = MaterialTheme.typography.labelSmall,
                color = MaterialTheme.colorScheme.primary,
            )
        }

        vm.savedVersion?.let {
            Banner(
                "Saved as version $it",
                "It is in the Decks tab, and the Stats deck filter.",
                MaterialTheme.colorScheme.primaryContainer,
                MaterialTheme.colorScheme.onPrimaryContainer,
            )
        }
        vm.saveError?.let {
            Banner("The database refused it", it,
                MaterialTheme.colorScheme.errorContainer,
                MaterialTheme.colorScheme.onErrorContainer)
        }

        if (r != null) {
            if (r.errors.isNotEmpty()) {
                Banner(
                    "${r.errors.size} problem${if (r.errors.size == 1) "" else "s"}",
                    r.errors.joinToString("\n") { "• $it" },
                    MaterialTheme.colorScheme.errorContainer,
                    MaterialTheme.colorScheme.onErrorContainer,
                )
            } else {
                Card {
                    Column(Modifier.padding(12.dp),
                        verticalArrangement = Arrangement.spacedBy(4.dp)) {
                        Text("Legal decklist", fontWeight = FontWeight.SemiBold)
                        Text("Legend: ${r.legend?.name}",
                            style = MaterialTheme.typography.bodySmall)
                        Text("Champion: ${r.champion?.name}",
                            style = MaterialTheme.typography.bodySmall)
                        listOf("MAIN", "BATTLEFIELD", "RUNE", "SIDEBOARD").forEach { z ->
                            val n = r.lines.filter { it.zone == z }.sumOf { it.qty }
                            if (n > 0 || z != "SIDEBOARD") {
                                Text("$z: $n cards",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                    }
                }
            }
            r.warnings.forEach {
                Text("Note: $it", style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Button(onClick = { vm.save() }, enabled = r.ok,
                modifier = Modifier.fillMaxWidth()) {
                Text(if (r.ok) "Save deck" else "Fix the problems above")
            }
        }
        Spacer(Modifier.height(48.dp))
    }
}

@Composable
private fun Banner(title: String, body: String, bg: androidx.compose.ui.graphics.Color,
                   fg: androidx.compose.ui.graphics.Color) {
    Card(colors = CardDefaults.cardColors(containerColor = bg)) {
        Column(Modifier.padding(12.dp)) {
            Text(title, fontWeight = FontWeight.SemiBold, color = fg)
            Text(body, style = MaterialTheme.typography.bodySmall, color = fg)
        }
    }
}
