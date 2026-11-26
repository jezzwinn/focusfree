import 'package:sqflite/sqflite.dart';

import '../models/subject.dart';

class SubjectRepository {
  SubjectRepository(this._db);
  final Database _db;

  static const List<(String, int)> _defaults = [
    ('Biology', 0xFF34D399),
    ('Physics', 0xFF60A5FA),
    ('Chemistry', 0xFFFBBF24),
    ('Mathematics', 0xFFF87171),
    ('English', 0xFFA78BFA),
    ('Hindi', 0xFFF472B6),
  ];

  /// Inserts the default subjects only when the table is empty.
  Future<void> seedDefaultsIfEmpty() async {
    final int count = Sqflite.firstIntValue(
            await _db.rawQuery('SELECT COUNT(*) FROM subjects')) ??
        0;
    if (count > 0) return;
    final DateTime now = DateTime.now();
    final Batch batch = _db.batch();
    for (final (String name, int color) in _defaults) {
      batch.insert(
        'subjects',
        Subject(
          id: 'default_${name.toLowerCase()}',
          name: name,
          colorValue: color,
          createdAt: now,
        ).toMap(),
      );
    }
    await batch.commit(noResult: true);
  }

  Future<List<Subject>> all({bool includeArchived = false}) async {
    final rows = await _db.query(
      'subjects',
      where: includeArchived ? null : 'archived = 0',
      orderBy: 'created_at ASC, name ASC',
    );
    return rows.map(Subject.fromMap).toList();
  }

  Future<void> upsert(Subject s) => _db.insert('subjects', s.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace);

  Future<void> delete(String id) =>
      _db.delete('subjects', where: 'id = ?', whereArgs: [id]);
}
