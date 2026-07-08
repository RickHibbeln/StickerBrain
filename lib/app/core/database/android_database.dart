import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'app_database.dart';

class AndroidDatabase implements AppDatabase {
  Database? _database;

  @override
  Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'stickerbrain.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE stickers(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  album_id TEXT,
  number TEXT,
  name TEXT,
  owned INTEGER DEFAULT 0,
  repeated INTEGER DEFAULT 0
)
''');
      },
    );

    return _database!;
  }
}