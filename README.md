# CS665Project_Ahmad — Riftbound Stat Tracker

Ahmad's mobile app project for CS665. Course check-ins are the `Check-in*_AhmadHamdeh.md`
files at the root.

An offline Android app for logging Riftbound matches and learning from the history:
win rate by opponent archetype, on the play vs. on the draw, by deck version, and
whether a sideboard card is earning its slot.

It is also a relational database term project. The canonical schema is plain SQL
(MySQL 8.4, portable to SQLite) and the app is a Room/SQLite port of it.

- **How everything fits together, file by file:** [PROJECT_GUIDE.md](PROJECT_GUIDE.md)

## Layout

| Path | What it is |
| --- | --- |
| `project/schemas/` | Canonical SQL: DDL, triggers, lookups, generated card catalogue, sample and demo data |
| `project/queries/01_stats.sql` | The statistics queries |
| `project/android/` | The Android app (Kotlin, Jetpack Compose, Room) |


## Prerequisites

- **Python 3.10+.** No pip packages; everything is standard library.
- **Android Studio** with the API 35 SDK, and **JDK 17** (Temurin) as the Gradle JDK.
  Don't use Android Studio's bundled JDK 25; Gradle 8.9 doesn't support it.

## Run the app

Open **`project/android`** (not the repo root) in Android Studio, let Gradle sync, and run
it on an emulator or a phone. To build from the command line instead:

```bash
cd project/android
./gradlew assembleDebug        # Windows: .\gradlew.bat assembleDebug
```

On first launch the app seeds itself from `app/src/main/assets/catalogue.json` and
`demo.json`. To watch the SQL it sends:

```bash
adb logcat -s RiftboundSQL
```

Card data: [Riftcodex](https://api.riftcodex.com) (community API). Demo match data is
simulated, not real results.
