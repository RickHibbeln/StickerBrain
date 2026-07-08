import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/core/models/sticker.dart';
import '../../app/core/providers/album_provider.dart';

class RepeatedPage extends StatelessWidget {
  const RepeatedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AlbumProvider>(
      builder: (context, album, child) {
        final List<Sticker> repeated = album.stickers
            .where((e) => e.repeated > 0)
            .toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text("Figurinhas Repetidas"),
          ),
          body: repeated.isEmpty
              ? const Center(
                  child: Text(
                    "Nenhuma figurinha repetida.",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: repeated.length,
                  itemBuilder: (_, index) {
                    final sticker = repeated[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(sticker.number),
                        ),
                        title: Text(sticker.name),
                        subtitle: Text(
                          "${sticker.repeated} repetidas",
                        ),
                        trailing: const Icon(
                          Icons.repeat,
                          color: Colors.orange,
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}