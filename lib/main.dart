import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/core/services/database_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseInitializer().initialize();

  runApp(
    const StickerBrainApp(),
  );
}