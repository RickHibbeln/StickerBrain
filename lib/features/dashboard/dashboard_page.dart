import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/core/providers/album_provider.dart';
import '../../app/core/services/statistics_service.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AlbumProvider>(
      builder: (_, album, _) {
        final stats = StatisticsService();

        final owned = stats.owned(album.stickers);
        final missing = stats.missing(album.stickers);
        final repeated = stats.repeated(album.stickers);
        final percentage = stats.percentage(album.stickers);
        final progress = stats.progress(album.stickers);

        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text("Dashboard"),
          ),
          body: RefreshIndicator(
            onRefresh: () => album.load(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 50,
                          color: Colors.amber,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "$percentage%",
                          style: const TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 14,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Álbum concluído",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _infoCard(
                        "Possui",
                        owned.toString(),
                        Icons.check_circle,
                        Colors.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _infoCard(
                        "Faltam",
                        missing.toString(),
                        Icons.cancel,
                        Colors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _infoCard(
                  "Repetidas",
                  repeated.toString(),
                  Icons.repeat,
                  Colors.orange,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 22,
          horizontal: 16,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 40,
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}