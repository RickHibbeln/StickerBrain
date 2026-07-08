import 'package:flutter/material.dart';

import '../models/sticker.dart';
import '../repositories/sticker_repository.dart';

class AlbumProvider extends ChangeNotifier {
  final StickerRepository _repository = StickerRepository();

  List<Sticker> _stickers = [];
  List<Sticker> _filtered = [];

  String _search = "";

  bool _ownedOnly = false;
  bool _missingOnly = false;
  bool _repeatedOnly = false;

  List<Sticker> get stickers => List.unmodifiable(_stickers);

  List<Sticker> get filtered => List.unmodifiable(_filtered);

  Future<void> load() async {
    final data = await _repository.getAll();

    _stickers = data
        .map((e) => Sticker.fromMap(e))
        .toList();

    _apply();
  }

  Future<void> toggleOwned(Sticker sticker) async {
    await _repository.toggleOwned(
      sticker.number,
      !sticker.owned,
    );

    await load();
  }

  Future<void> addRepeated(Sticker sticker) async {
    await _repository.increaseRepeated(
      sticker.number,
    );

    await load();
  }

  Future<void> removeRepeated(Sticker sticker) async {
    await _repository.decreaseRepeated(
      sticker.number,
    );

    await load();
  }

  void search(String value) {
    _search = value.trim().toLowerCase();
    _apply();
  }

  void showAll() {
    _ownedOnly = false;
    _missingOnly = false;
    _repeatedOnly = false;
    _apply();
  }

  void showOwned() {
    _ownedOnly = true;
    _missingOnly = false;
    _repeatedOnly = false;
    _apply();
  }

  void showMissing() {
    _ownedOnly = false;
    _missingOnly = true;
    _repeatedOnly = false;
    _apply();
  }

  void showRepeated() {
    _ownedOnly = false;
    _missingOnly = false;
    _repeatedOnly = true;
    _apply();
  }

  void _apply() {
    _filtered = _stickers.where((s) {
      if (_ownedOnly && !s.owned) return false;

      if (_missingOnly && s.owned) return false;

      if (_repeatedOnly && s.repeated == 0) {
        return false;
      }

      if (_search.isNotEmpty) {
        final text =
            "${s.number} ${s.name}".toLowerCase();

        if (!text.contains(_search)) {
          return false;
        }
      }

      return true;
    }).toList();

    notifyListeners();
  }

  Sticker? findByNumber(String number) {
    try {
      return _stickers.firstWhere(
        (e) => e.number == number,
      );
    } catch (_) {
      return null;
    }
  }

  int get owned =>
      _stickers.where((e) => e.owned).length;

  int get missing =>
      _stickers.where((e) => !e.owned).length;

  int get repeated =>
      _stickers.fold(
        0,
        (sum, e) => sum + e.repeated,
      );

  int get total => _stickers.length;

  double get progress =>
      total == 0 ? 0 : owned / total;
}