import 'package:dio/dio.dart';
import 'package:gazzer_assesment/core/network/api_client.dart';
import 'package:injectable/injectable.dart';

@module
abstract class AppModule {
  @lazySingleton
  Dio get dio => createDio();
}
