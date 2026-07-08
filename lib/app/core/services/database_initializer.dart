import '../repositories/sticker_repository.dart';
import 'album_loader_service.dart';

class DatabaseInitializer {
  final StickerRepository _repository = StickerRepository();
  final AlbumLoaderService _loader = AlbumLoaderService();

  Future<void> initialize() async {
    final total = await _repository.totalStickers();

    if (total > 0) {
      return;
    }

    final stickers = await _loader.loadStickers(
      'worldcup2026',
    );

    await _repository.insertAll(stickers);
  }
}