import 'package:equatable/equatable.dart';

class AlbumEntity extends Equatable {
  const AlbumEntity({
    required this.id,
    required this.name,
    required this.artistName,
    required this.artworkUrl,
    required this.genre,
    required this.releaseDate,
    required this.itunesUrl,
    required this.rights,
  });

  final String id;
  final String name;
  final String artistName;
  final String artworkUrl;
  final String genre;
  final String releaseDate;
  final String itunesUrl;
  final String rights;

  @override
  List<Object?> get props => [id];
}
