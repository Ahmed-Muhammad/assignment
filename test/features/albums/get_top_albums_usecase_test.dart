import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gazzer_assesment/core/errors/failures.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/domain/repositories/albums_repository.dart';
import 'package:gazzer_assesment/features/albums/domain/usecases/get_top_albums_usecase.dart';

class _MockAlbumsRepository implements AlbumsRepository {
  _MockAlbumsRepository({required this.result});

  final Either<Failure, List<AlbumEntity>> result;

  @override
  Future<Either<Failure, List<AlbumEntity>>> getTopAlbums() async => result;
}

const _fakeAlbum = AlbumEntity(
  id: '1',
  name: 'Test Album',
  artistName: 'Test Artist',
  artworkUrl: 'https://example.com/art.jpg',
  genre: 'Pop',
  releaseDate: '2024-01-01',
  itunesUrl: 'https://itunes.apple.com/test',
  rights: '© 2024',
);

void main() {
  group('GetTopAlbumsUsecase', () {
    test('returns a list of albums when repository succeeds', () async {
      final repository = _MockAlbumsRepository(result: const Right([_fakeAlbum]));
      final usecase = GetTopAlbumsUsecase(repository);

      final result = await usecase();

      result.fold(
        (failure) => fail('Expected success, got failure: ${failure.message}'),
        (albums) {
          expect(albums.length, 1);
          expect(albums.first.name, 'Test Album');
          expect(albums.first.artistName, 'Test Artist');
        },
      );
    });

    test('returns a Failure when repository fails', () async {
      final repository = _MockAlbumsRepository(
        result: const Left(NetworkFailure()),
      );
      final usecase = GetTopAlbumsUsecase(repository);

      final result = await usecase();

      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (albums) => fail('Expected failure, got albums'),
      );
    });

    test('returns empty list when repository returns empty', () async {
      final repository = _MockAlbumsRepository(
        result: const Right([]),
      );
      final usecase = GetTopAlbumsUsecase(repository);

      final result = await usecase();

      result.fold(
        (failure) => fail('Expected success with empty list, got failure'),
        (albums) => expect(albums, isEmpty),
      );
    });
  });
}
