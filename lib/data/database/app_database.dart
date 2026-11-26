import 'package:sqflite/sqflite.dart';

/// Local-first SQLite foundation. Bump [schemaVersion] and add a step in
/// [_migrate] for every schema change. Never edit old steps.
abstract final class AppDatabase {
  static const int schemaVersion = 1;

  static Future<Database> open(String path, {DatabaseFactory? factory}) {
    return (factory ?? databaseFactory).openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: schemaVersion,
        onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
        onCreate: (db, version) => _migrate(db, 0, version),
        onUpgrade: _migrate,
      ),
    );
  }

  static Future<void> _migrate(Database db, int from, int to) async {
    for (int v = from + 1; v <= to; v++) {
      switch (v) {
        case 1:
          await _v1(db);
      }
    }
  }

  static Future<void> _v1(Database db) async {
    await db.execute('''
      CREATE TABLE subjects (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        color INTEGER NOT NULL,
        daily_goal_minutes INTEGER NOT NULL DEFAULT 60,
        weekly_goal_minutes INTEGER NOT NULL DEFAULT 300,
        created_at INTEGER NOT NULL,
        archived INTEGER NOT NULL DEFAULT 0
      )''');
    await db.execute('''
      CREATE TABLE focus_sessions (
        id TEXT PRIMARY KEY,
        subject_id TEXT REFERENCES subjects(id) ON DELETE SET NULL,
        mode TEXT NOT NULL,
        timer_type TEXT NOT NULL,
        planned_seconds INTEGER NOT NULL,
        started_at INTEGER NOT NULL,
        ended_at INTEGER,
        focused_seconds INTEGER NOT NULL DEFAULT 0,
        completed INTEGER NOT NULL DEFAULT 0
      )''');
    await db.execute(
        'CREATE INDEX idx_sessions_started ON focus_sessions(started_at)');
    await db.execute('''
      CREATE TABLE app_settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )''');
  }
}
