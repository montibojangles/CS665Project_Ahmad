# Riftbound Stat Tracker — Project Guide

## 1. The big picture

The project has **two halves joined by a set of Python scripts**:

| Half | Lives in | Dialect | Role |
| --- | --- | --- | --- |
| **Canonical database** | `project/schemas/`, `project/queries/` | MySQL 8.4 | The graded artifact. Full DDL with every CHECK, composite FK, generated column, view and trigger. |
| **Android app** | `project/android/` | Room (on-device database) | The working application. Same tables, same queries, running on a phone, fully offline. |

### Data pipeline

```
 api.riftcodex.com
        │  scripts/fetch_cards.py            (network, run rarely)
        ▼
 data/riftcodex_cards.json   ← cache, NOT committed (1451 printings)
        │  scripts/gen_cards_sql.py
        ▼
 project/schemas/03_cards.sql  ← GENERATED, committed (961 cards, 95 characters)

 scripts/gen_demo_data.py
        ▼
 project/schemas/05_demo_data.sql  ← GENERATED, committed (~1,200 simulated matches)

 project/schemas/01–05 (lookups, cards, sample + demo data)
        │  scripts/export_app_assets.py
        ▼
 project/android/app/src/main/assets/catalogue.json + demo.json  ← committed
        │  Seeder.kt, on the app's first launch
        ▼
 riftbound.db on the phone (Room)
```

The app **never touches the network.** Card data is baked into the APK as JSON.

---

## 2. Application architecture (Android)

Package root: `project/android/app/src/main/java/com/ahmad/riftbound/`

```
┌──────────────────────────────────────────────────────────────┐
│ UI layer (Jetpack Compose)                         ui/       │
│   MainActivity ── bottom nav ── StatsScreen / LogMatchScreen │
│                                 DecksScreen / ImportDeckScreen│
│   Each screen file holds its own ViewModel (LogViewModel,    │
│   ImportViewModel, stats VM) that owns the form state.       │
├──────────────────────────────────────────────────────────────┤
│ Domain-rule layer (plain Kotlin)                   data/     │
│   Validate.kt    CHECK constraints Room can't declare        │
│   DeckImport.kt  decklist parser + deck-building rules       │
├──────────────────────────────────────────────────────────────┤
│ Data-access layer (Room DAOs)                      data/dao/ │
│   LogDao    writes, transactions, reads for the logging UI   │
│   StatsDao  the 01_stats.sql queries + match_results view    │
├──────────────────────────────────────────────────────────────┤
│ Schema layer (Room entities)                    data/entity/ │
│   15 tables mirroring 01_schema.sql                          │
├──────────────────────────────────────────────────────────────┤
│ Database setup                                     data/     │
│   AppDatabase.kt  Room config, migrations 1→3, FK pragma, SQL│
│                   logging · Seeder.kt  first-launch loading  │
└──────────────────────────────────────────────────────────────┘
                 Database file on the device (riftbound.db)
```

There is **no repository layer** — ViewModels call DAOs directly. 

### What each layer does

**Schema layer — `data/entity/`.** Kotlin data classes annotated with `@Entity`. Room
generates the `CREATE TABLE` statements from them. They carry the primary keys, foreign
keys (including the four composite FKs that enforce *legend and champion are the same
character*), and unique indices. They cannot carry CHECK constraints or triggers.

**Database setup — `AppDatabase.kt`, `Seeder.kt`.** `AppDatabase` is the singleton Room
database. It registers all entities and the `match_results` view, the ENUM↔TEXT
converters, and the migrations (`MIGRATION_1_2` adds the covering games index;
`MIGRATION_2_3` adds indexes on `cards` type and supertype). It also turns on `PRAGMA foreign_keys = ON` on every
open — without that line the database ignores every foreign key. In debug builds it logs every
SQL statement to logcat under the tag `RiftboundSQL`. `Seeder` fills an empty database on
first launch: reference data and cards from `catalogue.json`, then the demo history from
`demo.json`, in foreign-key order. It then checks that the card flags are consistent, as a
stand-in for the CHECKs.

**Data-access layer — `data/dao/`.** Every SQL statement the app runs.
`LogDao` has bulk inserts for seeding, the two multi-statement `@Transaction`s (`logMatch`:
match + games + sideboard swaps succeed or fail together; `deleteEvent`: clears round
numbers before deleting, which works around the `ck_m_round` / `ON DELETE SET NULL`
conflict), and the reads the forms need. `StatsDao` holds the statistics queries, ported
from `project/queries/01_stats.sql`. They return `Flow`, so a newly logged game updates the
stats screen on its own.

**Domain-rule layer — `Validate.kt`, `DeckImport.kt`.** Rules the app's database can't
enforce. `Validate` restates the CHECK constraints (scores 0–8, never 8–8, game 1–3, hand
rating 1–5, round needs an event). It also covers rules that span rows: the shape of a
best-of-three, and sideboard in = out. `DeckImport` parses a pasted decklist. It works out
zones from card type and enforces the zone totals (39 / 3 / 12 / 0–10, copy caps), the
legend–champion character match, and the rule that runes must use the legend's domains.
All of these functions return a list of problems instead of throwing, so the UI can show
every problem at once.

**UI layer — `ui/`.** `MainActivity` runs seeding off the main thread, shows a spinner,
then shows a four-tab scaffold. Each screen is a Composable with a ViewModel that holds
form state and calls the DAO.

### Where each rule is enforced

| Rule | MySQL schema | Android app |
| --- | --- | --- |
| PK / FK / UNIQUE | ✔ | ✔ (Room entities) |
| Legend & champion = same character (composite FKs) | ✔ | ✔ (needs `PRAGMA foreign_keys`) |
| CHECK constraints (scores, game no, hand quality…) | ✔ | Kotlin only — `Validate.kt` |
| ENUM values (WIN/LOSS/DRAW…) | ✔ | Kotlin enum + converter |
| Runes match legend's domains | trigger `06_triggers.sql` | Kotlin only — `DeckImport.kt` |
| Zone totals, best-of-three shape, sideboard in = out | ✗ (spans rows) | Kotlin only |
| Match result derived, never stored | view `match_results` | `@DatabaseView MatchResultView` |

---

## 3. File-by-file reference

### Repository root

| File | Purpose |
| --- | --- |
| `README.md` | Project readme: what the app is, layout, prerequisites, and quick-start commands for the DB, the app and MySQL. |
| `PROJECT_GUIDE.md` | This document. |
| `.gitignore` | Ignores build output, `*.db`, the `/data/` cache (anchored — see §5.3), IDE/Gradle state, `local.properties`, `.env`. |
| `.gitattributes` | Normalizes line endings: `.bat` stays CRLF, `gradlew` and `.sh` stay LF (both break otherwise), images and `.jar` are binary. |


### `project/schemas/` — canonical SQL, in load order

| File | Hand-written / generated | Purpose |
| --- | --- | --- |
| `01_schema.sql` | hand | DDL: 15 tables, indexes, the `match_results` view. Creates database `riftbound`. |
| `06_triggers.sql` | hand | MySQL triggers for the rune/legend-domain rule. Load **straight after 01**, before any data. |
| `02_lookups.sql` | hand | Reference data: domains, card types, supertypes, zones, archetypes. Fixed ids — CHECKs depend on them. |
| `03_cards.sql` | **generated** by `gen_cards_sql.py` | 961 gameplay cards, 95 characters, card↔domain rows. Don't edit by hand. |
| `04_sample.sql` | hand | Two real Piltover Archive decks plus a few matches. Refers to cards **by name**, not by id. |
| `05_demo_data.sql` | **generated** by `gen_demo_data.py` | ~1,200 simulated matches from a hidden model with known effects, for the stats demo. Deterministic for a given seed. |

### `project/android/` — the Gradle project (open *this* folder in Android Studio)

| File | Purpose |
| --- | --- |
| `settings.gradle.kts` | Project name, repositories, includes `:app`. |
| `build.gradle.kts` | Root build file; declares plugins without applying them. |
| `gradle/libs.versions.toml` | Version catalog: AGP 8.7.3, Kotlin 2.0.21, KSP, Room 2.6.1, Compose BOM. |
| `gradle/wrapper/gradle-wrapper.properties` | Pins Gradle 8.9. Comment warns: use **JDK 17**, not Android Studio's bundled JDK 25. |
| `gradlew`, `gradlew.bat`, `gradle/wrapper/gradle-wrapper.jar` | Gradle wrapper: builds from the command line with no Gradle install (`.\gradlew.bat assembleDebug`). Commit all three. |
| `gradle.properties` | JVM memory, AndroidX, parallel/caching flags. |
| `local.properties` | Your SDK path. Machine-specific — **never commit.** |
| `local.properties.example` | Template for the above. |
| `.gitignore` | Ignores `build/`, `.gradle/`, `local.properties`, `.idea/`, `*.iml`. |
| `.idea/`, `.gradle/`, `.kotlin/`, `app/build/` | IDE state, Gradle caches, build output (~80 MB). **Don't commit.** |
| `app/build.gradle.kts` | App module: `com.ahmad.riftbound`, minSdk 26, target 35, Java 17, Compose, Room via KSP, schema export to `app/schemas`. |
| `app/schemas/…AppDatabase/1.json … 3.json` | Room's exported schema at each DB version. **Commit** — Room uses them to verify migrations. |
| `app/src/main/AndroidManifest.xml` | Declares `MainActivity` as the launcher. |
| `app/src/main/res/values/strings.xml`, `themes.xml` | App name and theme. |
| `app/src/main/assets/catalogue.json` | Reference data + card catalogue (~214 KB). Generated, but **commit it** — the app won't start without it. |
| `app/src/main/assets/demo.json` | Demo play history (~735 KB). Generated; commit so the stats screen has data. Remove it to ship with an empty history. |

**Kotlin sources** (`app/src/main/java/com/ahmad/riftbound/`):

| File | Layer | Purpose |
| --- | --- | --- |
| `data/AppDatabase.kt` | setup | Room database, converters, migrations 1→2 and 2→3, FK pragma, SQL logging. |
| `data/Seeder.kt` | setup | First-launch load from the asset JSON, plus a post-seed consistency check. |
| `data/Validate.kt` | rules | CHECK constraints and match-shape/sideboard rules in Kotlin. |
| `data/DeckImport.kt` | rules | Decklist parser and deck-building rules. |
| `data/entity/Lookups.kt` | schema | domains, card_types, card_supertypes, characters, zones, archetypes. |
| `data/entity/Card.kt` | schema | cards (with the unique indices the composite FKs need) and card_domains. |
| `data/entity/Deck.kt` | schema | decks (identity), deck_versions (immutable snapshot, 4 composite FKs), deck_version_cards. |
| `data/entity/Play.kt` | schema | events → matches → games → game_card_changes, plus the result/end-reason/direction enums. |
| `data/dao/LogDao.kt` | access | Inserts, `logMatch` and `deleteEvent` transactions, form reads, seed checks. |
| `data/dao/StatsDao.kt` | access | `match_results` view and the stats queries with their row classes. |
| `ui/MainActivity.kt` | UI | Entry point: seeding, loading/error panes, bottom-nav scaffold. |
| `ui/screen/StatsScreen.kt` | UI | Stats dashboard, scoped by a deck-version picker. |
| `ui/screen/LogMatchScreen.kt` | UI | The fast match-entry form (games, scores, play/draw, hand rating, tap-to-cycle sideboard chips). |
| `ui/screen/ImportDeckScreen.kt` | UI | Paste a decklist, see errors and warnings, save it as a new deck version. |
| `ui/screen/Placeholders.kt` | UI | `DecksScreen`, a read-only list of deck versions. |

### Other folders

| Folder | Purpose | Migrate? |
| --- | --- | --- |
| `data/` | Card API cache + name map. Rebuildable with `fetch_cards.py` → `gen_cards_sql.py`. | No (keep a local copy so you don't have to fetch again) |
| `build/` | Local test databases (`riftbound.db`, `perf.db`, `demo_test.db`, a stray `tx.db-journal`). | No |
| `notes/` | Lecture notes, worksheet solutions, screenshots (~4.6 MB). Course material, not project code. | Your call — include it if the repo is "the whole course", leave it out if it's just the app |

---

## 4. Building and running

### Prerequisites

| Tool | Version | Needed for |
| --- | --- | --- |
| Python | 3.10+, optional | Only for the scripts. Not needed to run the app. |
| Android Studio | current | The app. Installs the SDK. |
| JDK | **17** (Temurin) | Gradle 8.9 / AGP 8.7. Set it in *Settings → Build Tools → Gradle → Gradle JDK*. |
| Android SDK | API 35 platform | compileSdk / targetSdk 35. |
| MySQL server | 8.4, optional | Only for running the canonical schema on real MySQL. |

### Run the app

No database setup is needed first: on first launch Room creates the tables on the device
and `Seeder.kt` fills them from the bundled `catalogue.json` and `demo.json`.


1. In Android Studio, **File → Open → `project/android`** (not the repo root).
2. Let Gradle sync. Android Studio writes `local.properties` with your SDK path. If it
   doesn't, copy `local.properties.example` and fix the path.
3. Check that the Gradle JDK is 17.
4. Pick an emulator or a USB-debugging phone, then **Run ▶**.
5. To watch the SQL live: `adb logcat -s RiftboundSQL`


### Command-line build of the app

```powershell
cd project/android
```

```powershell
.\gradlew.bat assembleDebug
```

The APK is written to `app/build/outputs/apk/debug/app-debug.apk`. `JAVA_HOME` must point
at JDK 17.

## 6. Known issues to carry forward

| Issue | Where | Status |
| --- | --- | --- |
| The MySQL DDL has never been run on a real MySQL 8.4 server. It's verified only through a local test database, which doesn't check ENUMs or MySQL trigger syntax |
| Rune/legend-domain trigger exists in SQL but not in the app's Room DB; the app enforces it only in `DeckImport` | app |  |
| CHECK constraints and ENUM validation exist in the app only as Kotlin | app | By design — `Validate.kt` |
| Deleting an event conflicts `ON DELETE SET NULL` with `ck_m_round` | schema | Handled in the app by `LogDao.deleteEvent`.  |
| Deck editing UI not built; `DecksScreen` is read-only | app | Scope |
