import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _card(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
    Color? color,
  }) {
    return Card(
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go(route),
        child: SizedBox(
          height: 110,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 42,
                  color: color ?? Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("StickerBrain"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _card(
              context,
              icon: Icons.dashboard,
              title: "Dashboard",
              route: "/dashboard",
            ),
            _card(
              context,
              icon: Icons.camera_alt,
              title: "Scanner",
              route: "/scanner",
            ),
            _card(
              context,
              icon: Icons.photo_library,
              title: "Álbum",
              route: "/album",
            ),
            _card(
              context,
              icon: Icons.search,
              title: "Buscar",
              route: "/search",
            ),
            _card(
              context,
              icon: Icons.repeat,
              title: "Repetidas",
              route: "/repeated",
            ),
            _card(
              context,
              icon: Icons.settings,
              title: "Configurações",
              route: "/settings",
            ),
          ],
        ),
      ),
    );
  }
}