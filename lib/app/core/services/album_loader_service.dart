import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/sticker.dart';

class AlbumLoaderService {
  Future<List<Sticker>> loadStickers(String albumId) async {
    final jsonString = await rootBundle.loadString(
      'assets/albums/worldcup2026/stickers.json',
    );

    final List<dynamic> json = jsonDecode(jsonString);

    return json
        .map((e) => Sticker.fromJson(e, albumId: albumId))
        .toList();
  }
}