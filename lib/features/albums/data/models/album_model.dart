import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';

class AlbumModel extends AlbumEntity {
  const AlbumModel({
    required super.id,
    required super.name,
    required super.artistName,
    required super.artworkUrl,
    required super.genre,
    required super.releaseDate,
    required super.itunesUrl,
    required super.rights,
  });

  factory AlbumModel.fromJson(Map<String, dynamic> json) {
    String artworkUrl = _extractLabel(json['im:image']) ?? '';
    if (artworkUrl.isNotEmpty) {
      artworkUrl = artworkUrl.replaceAll('55x55bb', '300x300bb');
    }

    return AlbumModel(
      id: _extractAttribute(json['id'], 'im:id') ?? '',
      name: _extractLabel(json['im:name']) ?? '',
      artistName: _extractLabel(json['im:artist']) ?? '',
      artworkUrl: artworkUrl,
      genre: _extractLabel(json['category']) ?? _extractAttribute(json['category'], 'term') ?? '',
      releaseDate: _extractLabel(json['im:releaseDate']) ?? '',
      itunesUrl: _extractAttribute(json['link'], 'href') ?? '',
      rights: _extractLabel(json['rights']) ?? '',
    );
  }

  static String? _extractLabel(dynamic field) {
    if (field is Map) {
      return field['label'] as String?;
    }
    if (field is List && field.isNotEmpty) {
      final last = field.last;
      if (last is Map) return last['label'] as String?;
    }
    return null;
  }

  static String? _extractAttribute(dynamic field, String key) {
    if (field is Map) {
      final attrs = field['attributes'] as Map?;
      return attrs?[key] as String?;
    }
    if (field is List && field.isNotEmpty) {
      final first = field.first;
      if (first is Map) {
        final attrs = first['attributes'] as Map?;
        return attrs?[key] as String?;
      }
    }
    return null;
  }
}
