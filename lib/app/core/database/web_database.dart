import 'package:sqflite/sqflite.dart';

import 'app_database.dart';

class WebDatabase implements AppDatabase {
  @override
  Future<Database> get database {
    throw UnsupportedError(
      'SQLite não é suportado na Web. Utilize SharedPreferences, Hive ou IndexedDB.',
    );
  }
}