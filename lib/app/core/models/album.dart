class Album {
  final String id;
  final String name;
  final int totalStickers;
  final int version;

  const Album({
    required this.id,
    required this.name,
    required this.totalStickers,
    required this.version,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(
      id: json['id'],
      name: json['name'],
      totalStickers: json['totalStickers'],
      version: json['version'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'total_stickers': totalStickers,
      'version': version,
    };
  }
}