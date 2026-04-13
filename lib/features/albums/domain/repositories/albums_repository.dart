import 'package:dartz/dartz.dart';
import 'package:gazzer_assesment/core/errors/failures.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';

abstract class AlbumsRepository {
  Future<Either<Failure, List<AlbumEntity>>> getTopAlbums();
}
