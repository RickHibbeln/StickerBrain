import '../models/album_info.dart';

class AlbumCatalogService {
  static const albums = [
    AlbumInfo(
      id: 'worldcup2026',
      name: 'Copa do Mundo 2026',
      description: 'Panini FIFA World Cup 2026',
      assetFolder: 'assets/albums/worldcup2026',
      total: 670,
    ),
  ];

  const AlbumCatalogService();

  List<AlbumInfo> getAll() => albums;

  AlbumInfo current() => albums.first;
}