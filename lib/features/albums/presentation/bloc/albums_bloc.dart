import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gazzer_assesment/features/albums/domain/usecases/get_top_albums_usecase.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_event.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AlbumsBloc extends Bloc<AlbumsEvent, AlbumsState> {
  AlbumsBloc(this._getTopAlbums) : super(const AlbumsInitial()) {
    on<FetchAlbumsEvent>(_onFetch);
    on<RefreshAlbumsEvent>(_onRefresh);
    on<LoadMoreAlbumsEvent>(_onLoadMore);
    on<FilterByGenreEvent>(_onFilter);
  }

  final GetTopAlbumsUsecase _getTopAlbums;

  Future<void> _onFetch(FetchAlbumsEvent event, Emitter<AlbumsState> emit) async {
    emit(const AlbumsLoading());
    final result = await _getTopAlbums();
    result.fold(
      (failure) => emit(AlbumsError(failure.message)),
      (albums) => emit(AlbumsLoaded(allAlbums: albums, displayedAlbums: albums.take(15).toList(), hasReachedMax: albums.length <= 15)),
    );
  }

  Future<void> _onRefresh(RefreshAlbumsEvent event, Emitter<AlbumsState> emit) async {
    final result = await _getTopAlbums();
    result.fold(
      (failure) => emit(AlbumsError(failure.message)),
      (albums) => emit(AlbumsLoaded(allAlbums: albums, displayedAlbums: albums.take(15).toList(), hasReachedMax: albums.length <= 15)),
    );
  }

  void _onLoadMore(LoadMoreAlbumsEvent event, Emitter<AlbumsState> emit) {
    if (state is AlbumsLoaded) {
      final currentState = state as AlbumsLoaded;
      if (currentState.hasReachedMax) return;

      final filteredList = currentState.currentFilteredAlbums;
      final currentLength = currentState.displayedAlbums.length;
      final nextLimit = currentLength + 15;
      final allLength = filteredList.length;

      final takes = nextLimit > allLength ? allLength : nextLimit;
      final nextAlbums = filteredList.take(takes).toList();

      emit(currentState.copyWith(displayedAlbums: nextAlbums, hasReachedMax: takes >= allLength));
    }
  }

  void _onFilter(FilterByGenreEvent event, Emitter<AlbumsState> emit) {
    if (state is AlbumsLoaded) {
      final currentState = state as AlbumsLoaded;

      final nextState = currentState.copyWith(selectedGenre: event.genre, clearGenre: event.genre == null);

      final filteredList = nextState.currentFilteredAlbums;
      final nextAlbums = filteredList.take(15).toList();

      emit(nextState.copyWith(displayedAlbums: nextAlbums, hasReachedMax: filteredList.length <= 15));
    }
  }
}
