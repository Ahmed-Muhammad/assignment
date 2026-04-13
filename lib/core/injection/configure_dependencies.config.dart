// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:gazzer_assesment/core/injection/app_module.dart' as _i375;
import 'package:gazzer_assesment/features/albums/data/datasources/albums_remote_datasource.dart'
    as _i491;
import 'package:gazzer_assesment/features/albums/data/datasources/albums_remote_datasource_impl.dart'
    as _i4;
import 'package:gazzer_assesment/features/albums/data/repositories/albums_repository_impl.dart'
    as _i863;
import 'package:gazzer_assesment/features/albums/domain/repositories/albums_repository.dart'
    as _i350;
import 'package:gazzer_assesment/features/albums/domain/usecases/get_top_albums_usecase.dart'
    as _i779;
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_bloc.dart'
    as _i680;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i491.AlbumsRemoteDatasource>(
        () => _i4.AlbumsRemoteDatasourceImpl(gh<_i361.Dio>()));
    gh.lazySingleton<_i350.AlbumsRepository>(
        () => _i863.AlbumsRepositoryImpl(gh<_i491.AlbumsRemoteDatasource>()));
    gh.lazySingleton<_i779.GetTopAlbumsUsecase>(
        () => _i779.GetTopAlbumsUsecase(gh<_i350.AlbumsRepository>()));
    gh.factory<_i680.AlbumsBloc>(
        () => _i680.AlbumsBloc(gh<_i779.GetTopAlbumsUsecase>()));
    return this;
  }
}

class _$AppModule extends _i375.AppModule {}
