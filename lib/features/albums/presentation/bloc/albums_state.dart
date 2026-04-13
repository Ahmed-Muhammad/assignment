import 'package:equatable/equatable.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';

abstract class AlbumsState extends Equatable {
  const AlbumsState();

  @override
  List<Object?> get props => [];
}

class AlbumsInitial extends AlbumsState {
  const AlbumsInitial();
}

class AlbumsLoading extends AlbumsState {
  const AlbumsLoading();
}

class AlbumsLoaded extends AlbumsState {
  const AlbumsLoaded({
    required this.allAlbums,
    required this.displayedAlbums,
    required this.hasReachedMax,
    this.selectedGenre,
  });

  final List<AlbumEntity> allAlbums;
  final List<AlbumEntity> displayedAlbums;
  final bool hasReachedMax;
  final String? selectedGenre;

  List<String> get availableGenres {
    final genres = allAlbums.map((e) => e.genre).where((g) => g.isNotEmpty).toSet().toList();
    genres.sort();
    return genres;
  }

  List<AlbumEntity> get currentFilteredAlbums {
    if (selectedGenre == null || selectedGenre!.isEmpty) return allAlbums;
    return allAlbums.where((e) => e.genre == selectedGenre).toList();
  }

  AlbumsLoaded copyWith({
    List<AlbumEntity>? allAlbums,
    List<AlbumEntity>? displayedAlbums,
    bool? hasReachedMax,
    String? selectedGenre,
    bool clearGenre = false,
  }) {
    return AlbumsLoaded(
      allAlbums: allAlbums ?? this.allAlbums,
      displayedAlbums: displayedAlbums ?? this.displayedAlbums,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      selectedGenre: clearGenre ? null : (selectedGenre ?? this.selectedGenre),
    );
  }

  @override
  List<Object?> get props => [allAlbums, displayedAlbums, hasReachedMax, selectedGenre];
}

class AlbumsError extends AlbumsState {
  const AlbumsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
