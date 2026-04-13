import 'package:equatable/equatable.dart';

abstract class AlbumsEvent extends Equatable {
  const AlbumsEvent();

  @override
  List<Object?> get props => [];
}

class FetchAlbumsEvent extends AlbumsEvent {
  const FetchAlbumsEvent();
}

class RefreshAlbumsEvent extends AlbumsEvent {
  const RefreshAlbumsEvent();
}

class LoadMoreAlbumsEvent extends AlbumsEvent {
  const LoadMoreAlbumsEvent();
}

class FilterByGenreEvent extends AlbumsEvent {
  const FilterByGenreEvent(this.genre);

  final String? genre;

  @override
  List<Object?> get props => [genre];
}
