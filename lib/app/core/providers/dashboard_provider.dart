import 'package:flutter/material.dart';

import '../providers/album_provider.dart';

class DashboardProvider extends ChangeNotifier {
  final AlbumProvider album;

  DashboardProvider(this.album) {
    album.addListener(_albumChanged);
    load();
  }

  int total = 0;
  int owned = 0;
  int repeated = 0;
  int missing = 0;

  double get progress =>
      total == 0 ? 0 : owned / total;

  void _albumChanged() {
    load();
  }

  Future<void> load() async {
    total = album.total;
    owned = album.owned;
    repeated = album.repeated;
    missing = album.missing;

    notifyListeners();
  }

  @override
  void dispose() {
    album.removeListener(_albumChanged);
    super.dispose();
  }
}