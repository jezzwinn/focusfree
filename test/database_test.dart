import 'package:flutter_test/flutter_test.dart';
import 'package:focusfree/data/database/app_database.dart';
import 'package:focusfree/data/models/focus_session.dart';
import 'package:focusfree/data/repositories/subject_repository.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  test('creates schema and seeds six default subjects once', () async {
    final db = await AppDatabase.open(inMemoryDatabasePath,
        factory: databaseFactoryFfi);
    final repo = SubjectRepository(db);
    await repo.seedDefaultsIfEmpty();
    await repo.seedDefaultsIfEmpty();
    final subjects = await repo.all();
    expect(subjects.length, 6);
    expect(subjects.first.name, isNotEmpty);
    await db.close();
  });

  test('focus session round-trips through the database', () async {
    final db = await AppDatabase.open(inMemoryDatabasePath,
        factory: databaseFactoryFfi);
    final s = FocusSession(
      id: 's1',
      mode: 'study',
      timerType: 'countdown',
      plannedSeconds: 1500,
      startedAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
    );
    await db.insert('focus_sessions', s.toMap());
    final rows = await db.query('focus_sessions');
    final back = FocusSession.fromMap(rows.single);
    expect(back.plannedSeconds, 1500);
    expect(back.completed, isFalse);
    expect(back.endedAt, isNull);
    await db.close();
  });
}
