import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:gazzer_assesment/core/network/api_constant.dart';
import 'package:gazzer_assesment/features/albums/data/datasources/albums_remote_datasource.dart';
import 'package:gazzer_assesment/features/albums/data/models/album_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AlbumsRemoteDatasource)
class AlbumsRemoteDatasourceImpl implements AlbumsRemoteDatasource {
  AlbumsRemoteDatasourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<AlbumModel>> getTopAlbums() async {
    final Response<dynamic> response = await _dio.get('${ApiConstant.baseUrl}/us/rss/topalbums/limit=100/json');

    final responseData = response.data;
    final Map<String, dynamic>? data =
        responseData is String ? jsonDecode(responseData) as Map<String, dynamic>? : responseData as Map<String, dynamic>?;

    final feed = data?['feed'] as Map<String, dynamic>?;
    final entries = feed?['entry'] as List<dynamic>? ?? [];

    return entries.whereType<Map<String, dynamic>>().map(AlbumModel.fromJson).toList();
  }
}
