import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'router.dart';
import 'theme.dart';

import 'core/providers/album_provider.dart';
import 'core/providers/dashboard_provider.dart';

class StickerBrainApp extends StatelessWidget {
  const StickerBrainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AlbumProvider>(
          create: (_) => AlbumProvider()..load(),
        ),
        ChangeNotifierProxyProvider<AlbumProvider, DashboardProvider>(
          create: (_) => DashboardProvider(AlbumProvider()),
          update: (_, album, dashboard) {
            dashboard?.dispose();
            return DashboardProvider(album);
          },
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'StickerBrain',
        theme: appTheme,
        routerConfig: appRouter,
      ),
    );
  }
}