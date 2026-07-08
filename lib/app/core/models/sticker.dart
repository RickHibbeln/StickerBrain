class Sticker {
  final int? id;
  final String albumId;
  final String number;
  final String name;

  final bool owned;
  final int repeated;

  final DateTime? acquiredAt;
  final DateTime? updatedAt;

  const Sticker({
    this.id,
    required this.albumId,
    required this.number,
    required this.name,
    this.owned = false,
    this.repeated = 0,
    this.acquiredAt,
    this.updatedAt,
  });

  factory Sticker.fromJson(
    Map<String, dynamic> json, {
    required String albumId,
  }) {
    return Sticker(
      albumId: albumId,
      number: json['number'],
      name: json['name'] ?? '',
    );
  }

  factory Sticker.fromMap(Map<String, dynamic> map) {
    return Sticker(
      id: map['id'],
      albumId: map['album_id'],
      number: map['number'],
      name: map['name'],
      owned: map['owned'] == 1,
      repeated: map['repeated'] ?? 0,
      acquiredAt: map['acquired_at'] == null
          ? null
          : DateTime.parse(map['acquired_at']),
      updatedAt: map['updated_at'] == null
          ? null
          : DateTime.parse(map['updated_at']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'album_id': albumId,
      'number': number,
      'name': name,
      'owned': owned ? 1 : 0,
      'repeated': repeated,
      'acquired_at': acquiredAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Sticker copyWith({
    int? repeated,
    bool? owned,
  }) {
    return Sticker(
      id: id,
      albumId: albumId,
      number: number,
      name: name,
      owned: owned ?? this.owned,
      repeated: repeated ?? this.repeated,
      acquiredAt: acquiredAt,
      updatedAt: DateTime.now(),
    );
  }
}