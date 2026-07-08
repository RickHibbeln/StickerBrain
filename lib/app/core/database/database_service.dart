import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();

  DatabaseService._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final path = join(
      await getDatabasesPath(),
      'stickerbrain.db',
    );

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
  owned INTEGER,
  repeated INTEGER
)
        ''');
      },
    );

    return _database!;
  }
}