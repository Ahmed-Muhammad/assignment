import 'package:gazzer_assesment/features/albums/data/models/album_model.dart';

abstract class AlbumsRemoteDatasource {
  Future<List<AlbumModel>> getTopAlbums();
}
