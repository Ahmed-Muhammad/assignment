import 'package:dartz/dartz.dart';
import 'package:gazzer_assesment/core/errors/failures.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/domain/repositories/albums_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetTopAlbumsUsecase {
  const GetTopAlbumsUsecase(this._repository);

  final AlbumsRepository _repository;

  Future<Either<Failure, List<AlbumEntity>>> call() => _repository.getTopAlbums();
}
