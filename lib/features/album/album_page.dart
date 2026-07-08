import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/core/models/sticker.dart';
import '../../app/core/providers/album_provider.dart';

class AlbumPage extends StatefulWidget {
  const AlbumPage({super.key});

  @override
  State<AlbumPage> createState() => _AlbumPageState();
}

class _AlbumPageState extends State<AlbumPage> {
  final TextEditingController searchController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<AlbumProvider>(
      builder: (context, album, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Álbum"),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: album.progress,
                      minHeight: 10,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${album.owned} / ${album.total} (${(album.progress * 100).toStringAsFixed(1)}%)",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: searchController,
                      onChanged: album.search,
                      decoration: InputDecoration(
                        hintText: "Buscar figurinha...",
                        prefixIcon:
                            const Icon(Icons.search),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            searchController.clear();
                            album.showAll();
                          },
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            onPressed: album.showAll,
                            child: const Text("Todas"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton(
                            onPressed: album.showOwned,
                            child: const Text("Possuo"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton(
                            onPressed: album.showMissing,
                            child: const Text("Faltam"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: album.filtered.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: .90,
                  ),
                  itemBuilder: (_, index) {
                    final Sticker sticker =
                        album.filtered[index];

                    Color color = Colors.grey.shade300;

                    if (sticker.owned) {
                      color = Colors.green;
                    }

                    if (sticker.repeated > 0) {
                      color = Colors.orange;
                    }

                    return InkWell(
                      borderRadius:
                          BorderRadius.circular(12),
                      onTap: () async {
                        await album.toggleOwned(sticker);
                      },
                      onLongPress: () async {
                        await album.addRepeated(sticker);
                      },
                      child: Card(
                        color: color,
                        elevation: 3,
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Text(
                              sticker.number,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Icon(
                              sticker.owned
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              size: 28,
                            ),
                            if (sticker.repeated > 0)
                              Padding(
                                padding:
                                    const EdgeInsets.only(
                                  top: 6,
                                ),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.circular(
                                            20),
                                  ),
                                  child: Text(
                                    "x${sticker.repeated}",
                                    style:
                                        const TextStyle(
                                      color:
                                          Colors.orange,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}