import 'package:flutter/foundation.dart';

import 'app_database.dart';
import 'android_database.dart';
import 'web_database.dart';

class DatabaseFactory {
  DatabaseFactory._();

  static final AppDatabase instance =
      kIsWeb ? WebDatabase() : AndroidDatabase();
}