import 'package:sqflite/sqflite.dart' as sqflite;

import '../database/database_factory.dart' as db;
import '../models/sticker.dart';

class StickerRepository {
  final _database = db.DatabaseFactory.instance;

  Future<List<Map<String, dynamic>>> getAll() async {
    final database = await _database.database;

    return database.query(
      'stickers',
      orderBy: 'CAST(number AS INTEGER)',
    );
  }

  Future<List<Map<String, dynamic>>> search(String text) async {
    final database = await _database.database;

    return database.query(
      'stickers',
      where: 'number LIKE ? OR name LIKE ?',
      whereArgs: ['%$text%', '%$text%'],
      orderBy: 'CAST(number AS INTEGER)',
    );
  }

  Future<List<Map<String, dynamic>>> owned() async {
    final database = await _database.database;

    return database.query(
      'stickers',
      where: 'owned=1',
      orderBy: 'CAST(number AS INTEGER)',
    );
  }

  Future<List<Map<String, dynamic>>> missing() async {
    final database = await _database.database;

    return database.query(
      'stickers',
      where: 'owned=0',
      orderBy: 'CAST(number AS INTEGER)',
    );
  }

  Future<List<Map<String, dynamic>>> repeated() async {
    final database = await _database.database;

    return database.query(
      'stickers',
      where: 'repeated>0',
      orderBy: 'CAST(number AS INTEGER)',
    );
  }

  Future<void> toggleOwned(
    String number,
    bool owned,
  ) async {
    final database = await _database.database;

    await database.update(
      'stickers',
      {'owned': owned ? 1 : 0},
      where: 'number=?',
      whereArgs: [number],
    );
  }

  Future<void> increaseRepeated(String number) async {
    final database = await _database.database;

    await database.rawUpdate(
      '''
UPDATE stickers
SET repeated = repeated + 1
WHERE number=?
''',
      [number],
    );
  }

  Future<void> decreaseRepeated(String number) async {
    final database = await _database.database;

    await database.rawUpdate(
      '''
UPDATE stickers
SET repeated =
CASE
WHEN repeated>0 THEN repeated-1
ELSE 0
END
WHERE number=?
''',
      [number],
    );
  }

  Future<void> insertAll(List<Sticker> stickers) async {
    final database = await _database.database;

    final batch = database.batch();

    for (final sticker in stickers) {
      batch.insert(
        'stickers',
        sticker.toMap(),
        conflictAlgorithm:
            sqflite.ConflictAlgorithm.ignore,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<int> countOwned() async {
    final database = await _database.database;

    final result = await database.rawQuery(
      "SELECT COUNT(*) c FROM stickers WHERE owned=1",
    );

    return sqflite.Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> countRepeated() async {
    final database = await _database.database;

    final result = await database.rawQuery(
      "SELECT COUNT(*) c FROM stickers WHERE repeated>0",
    );

    return sqflite.Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> totalStickers() async {
    final database = await _database.database;

    final result = await database.rawQuery(
      "SELECT COUNT(*) c FROM stickers",
    );

    return sqflite.Sqflite.firstIntValue(result) ?? 0;
  }
}