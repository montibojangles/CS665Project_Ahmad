package com.ahmad.riftbound.ui

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.lifecycle.lifecycleScope
import com.ahmad.riftbound.data.AppDatabase
import com.ahmad.riftbound.data.Seeder
import com.ahmad.riftbound.ui.screen.DecksScreen
import com.ahmad.riftbound.ui.screen.ImportDeckScreen
import com.ahmad.riftbound.ui.screen.LogMatchScreen
import com.ahmad.riftbound.ui.screen.StatsScreen
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val db = AppDatabase.get(this)
        var ready by mutableStateOf(false)
        var error by mutableStateOf<String?>(null)

        lifecycleScope.launch {
            try {
                withContext(Dispatchers.IO) {
                    Seeder.seedIfEmpty(this@MainActivity, db)
                    Seeder.seedDemoIfEmpty(this@MainActivity, db)
                }
            } catch (e: Exception) {
                error = e.message ?: e.toString()
            }
            ready = true
        }

        setContent {
            MaterialTheme {
                Surface(Modifier.fillMaxSize()) {
                    when {
                        error != null -> ErrorPane(error!!)
                        !ready -> LoadingPane()
                        else -> HomeScaffold()
                    }
                }
            }
        }
    }
}

@Composable
private fun LoadingPane() = Box(Modifier.fillMaxSize(), Alignment.Center) {
    Column(horizontalAlignment = Alignment.CenterHorizontally) {
        CircularProgressIndicator()
        Spacer(Modifier.height(16.dp))
        Text("Loading the card catalogue…", style = MaterialTheme.typography.bodyMedium)
    }
}

@Composable
private fun ErrorPane(message: String) = Box(Modifier.fillMaxSize().padding(24.dp)) {
    Column {
        Text("Could not start", style = MaterialTheme.typography.headlineSmall,
            color = MaterialTheme.colorScheme.error)
        Spacer(Modifier.height(12.dp))
        Text(message, style = MaterialTheme.typography.bodyMedium)
    }
}

private enum class Tab(val label: String) {
    STATS("Stats"), LOG("Log"), DECKS("Decks"), IMPORT("Import")
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun HomeScaffold() {
    var tab by remember { mutableStateOf(Tab.STATS) }

    Scaffold(
        topBar = { TopAppBar(title = { Text("Riftbound Tracker") }) },
        bottomBar = {
            NavigationBar {
                Tab.entries.forEach { t ->
                    NavigationBarItem(
                        selected = tab == t,
                        onClick = { tab = t },
                        label = { Text(t.label) },
                        icon = {},
                    )
                }
            }
        },
    ) { padding ->
        Box(Modifier.padding(padding)) {
            when (tab) {
                Tab.STATS -> StatsScreen()
                Tab.LOG -> LogMatchScreen()
                Tab.DECKS -> DecksScreen()
                Tab.IMPORT -> ImportDeckScreen()
            }
        }
    }
}
