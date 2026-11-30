package com.ahmad.riftbound.ui.screen

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.ahmad.riftbound.data.AppDatabase
import com.ahmad.riftbound.data.dao.DeckVersionSummary

/**
 * Deck list. Reads through the composite-foreign-key relationship: the
 * legend and champion shown for each version are guaranteed by the database
 * to depict the same character.
 */
@Composable
fun DecksScreen() {
    val db = AppDatabase.get(LocalContext.current)
    val decks by db.logDao().deckVersions().collectAsState(emptyList())

    if (decks.isEmpty()) {
        Empty("No decks yet.", "Deck building is not built — the sample decks come from 04_sample.sql.")
        return
    }
    LazyColumn(
        Modifier.fillMaxSize().padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        items(decks, key = { it.deckVersionId }) { d: DeckVersionSummary ->
            Card {
                Column(Modifier.padding(14.dp)) {
                    Text("${d.deckName}  ·  v${d.versionNo}",
                        style = MaterialTheme.typography.titleSmall,
                        fontWeight = FontWeight.SemiBold)
                    Spacer(Modifier.height(6.dp))
                    Text("Legend: ${d.legendName}",
                        style = MaterialTheme.typography.bodySmall)
                    Text("Champion: ${d.championName}",
                        style = MaterialTheme.typography.bodySmall)
                }
            }
        }
    }
}

@Composable
private fun Empty(title: String, body: String) {
    Column(
        Modifier.fillMaxSize().padding(32.dp),
        verticalArrangement = Arrangement.Center,
    ) {
        Text(title, style = MaterialTheme.typography.titleMedium)
        Spacer(Modifier.height(8.dp))
        Text(body, style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}
