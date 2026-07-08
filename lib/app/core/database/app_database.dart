import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _open();
    return _database!;
  }

  Future<Database> _open() async {
    final path = join(
      await getDatabasesPath(),
      'stickerbrain.db',
    );

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE stickers(
id INTEGER PRIMARY KEY AUTOINCREMENT,
album_id TEXT,
number TEXT UNIQUE,
name TEXT,
owned INTEGER DEFAULT 0,
repeated INTEGER DEFAULT 0,
acquired_at TEXT,
updated_at TEXT
)
''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          try {
            await db.execute(
              'ALTER TABLE stickers ADD COLUMN acquired_at TEXT',
            );
          } catch (_) {}

          try {
            await db.execute(
              'ALTER TABLE stickers ADD COLUMN updated_at TEXT',
            );
          } catch (_) {}
        }
      },
    );
  }
}