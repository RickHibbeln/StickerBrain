import 'package:go_router/go_router.dart';

import '../features/home/home_page.dart';
import '../features/dashboard/dashboard_page.dart';

import '../features/scanner/scanner_page.dart' as scanner_page;
import '../features/search/search_page.dart' as search_page;
import '../features/album/album_page.dart';
import '../features/repeated/repeated_page.dart';
import '../features/settings/settings_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/scanner',
      builder: (context, state) => const scanner_page.ScannerPage(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const search_page.SearchPage(),
    ),
    GoRoute(
      path: '/album',
      builder: (context, state) => const AlbumPage(),
    ),
    GoRoute(
      path: '/repeated',
      builder: (context, state) => const RepeatedPage(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsPage(),
    ),
  ],
);