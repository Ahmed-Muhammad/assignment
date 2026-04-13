import 'package:dartz/dartz.dart';
import 'package:gazzer_assesment/core/errors/api_error_handler.dart';
import 'package:gazzer_assesment/core/errors/failures.dart';
import 'package:gazzer_assesment/features/albums/data/datasources/albums_remote_datasource.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/domain/repositories/albums_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AlbumsRepository)
class AlbumsRepositoryImpl implements AlbumsRepository {
  const AlbumsRepositoryImpl(this._datasource);

  final AlbumsRemoteDatasource _datasource;

  @override
  Future<Either<Failure, List<AlbumEntity>>> getTopAlbums() async {
    try {
      final albums = await _datasource.getTopAlbums();
      return Right(albums);
    } catch (e) {
      return Left(handleApiError(e));
    }
  }
}
