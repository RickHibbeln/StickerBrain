import '../models/sticker.dart';

class StatisticsService {
  int owned(List<Sticker> stickers) {
    return stickers.where((e) => e.owned).length;
  }

  int missing(List<Sticker> stickers) {
    return stickers.where((e) => !e.owned).length;
  }

  int repeated(List<Sticker> stickers) {
    return stickers.fold(
      0,
      (sum, e) => sum + e.repeated,
    );
  }

  double progress(List<Sticker> stickers) {
    if (stickers.isEmpty) return 0;
    return owned(stickers) / stickers.length;
  }

  int percentage(List<Sticker> stickers) {
    return (progress(stickers) * 100).round();
  }
}