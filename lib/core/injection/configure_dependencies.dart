import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:gazzer_assesment/core/injection/configure_dependencies.config.dart';

final GetIt inject = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => inject.init();
