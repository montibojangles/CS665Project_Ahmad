package com.ahmad.riftbound.data

import android.content.Context
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase
import androidx.room.TypeConverter
import androidx.room.TypeConverters
import com.ahmad.riftbound.data.dao.MatchResultView
import com.ahmad.riftbound.data.dao.StatsDao
import com.ahmad.riftbound.data.entity.*

/**
 * SQLite has no ENUM, so the canonical DDL's ENUM('WIN','LOSS','DRAW')
 * becomes TEXT plus a converter. The Kotlin side keeps the type safety the
 * column loses
 */
class Converters {
    @TypeConverter fun toResult(v: String?) = v?.let { GameResult.valueOf(it) }
    @TypeConverter fun fromResult(v: GameResult?) = v?.name

    @TypeConverter fun toEndReason(v: String?) = v?.let { EndReason.valueOf(it) }
    @TypeConverter fun fromEndReason(v: EndReason?) = v?.name

    @TypeConverter fun toDirection(v: String?) = v?.let { SideboardDirection.valueOf(it) }
    @TypeConverter fun fromDirection(v: SideboardDirection?) = v?.name
}

@Database(
    entities = [
        DomainEntity::class, CardTypeEntity::class, CardSupertypeEntity::class,
        CharacterEntity::class, ZoneEntity::class, ArchetypeEntity::class,
        CardEntity::class, CardDomainEntity::class,
        DeckEntity::class, DeckVersionEntity::class, DeckVersionCardEntity::class,
        EventEntity::class, MatchEntity::class, GameEntity::class,
        GameCardChangeEntity::class,
    ],
    views = [MatchResultView::class],
    version = 3,
    exportSchema = true,
)
@TypeConverters(Converters::class)
abstract class AppDatabase : RoomDatabase() {

    abstract fun statsDao(): StatsDao
    abstract fun logDao(): com.ahmad.riftbound.data.dao.LogDao

    companion object {
        @Volatile private var instance: AppDatabase? = null

        val MIGRATION_1_2 = object : androidx.room.migration.Migration(1, 2) {
            override fun migrate(db: androidx.sqlite.db.SupportSQLiteDatabase) {
                db.execSQL(
                    "CREATE INDEX IF NOT EXISTS ix_games_match_result " +
                        "ON games (match_id, result)",
                )
            }
        }

        val MIGRATION_2_3 = object : androidx.room.migration.Migration(2, 3) {
            override fun migrate(db: androidx.sqlite.db.SupportSQLiteDatabase) {
                db.execSQL(
                    "CREATE INDEX IF NOT EXISTS ix_cards_type " +
                        "ON cards (card_type_id)",
                )
                db.execSQL(
                    "CREATE INDEX IF NOT EXISTS ix_cards_supertype " +
                        "ON cards (supertype_id)",
                )
            }
        }

        fun get(context: Context): AppDatabase = instance ?: synchronized(this) {
            instance ?: build(context.applicationContext).also { instance = it }
        }

        private fun build(context: Context): AppDatabase =
            Room.databaseBuilder(context, AppDatabase::class.java, "riftbound.db")
                .addMigrations(MIGRATION_1_2, MIGRATION_2_3)
                // Logs every statement Room issues, with its bound
                // arguments, to logcat under the tag "RiftboundSQL".
                // Watch it with:
                //     adb logcat -s RiftboundSQL
                .apply {
                    if (com.ahmad.riftbound.BuildConfig.DEBUG) {
                        setQueryCallback(
                            { sql, args ->
                                android.util.Log.d(
                                    "RiftboundSQL",
                                    if (args.isEmpty()) sql
                                    else "$sql  -- args=$args",
                                )
                            },
                            java.util.concurrent.Executors.newSingleThreadExecutor(),
                        )
                    }
                }
                // Foreign keys are OFF by default in SQLite. Without this the
                // composite keys enforcing the legend/champion rule would fail
                .addCallback(object : Callback() {
                    override fun onOpen(db: androidx.sqlite.db.SupportSQLiteDatabase) {
                        db.execSQL("PRAGMA foreign_keys = ON;")
                    }
                })
                .build()
    }
}
