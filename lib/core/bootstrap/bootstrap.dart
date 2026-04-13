import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gazzer_assesment/app/my_app.dart';
import 'package:gazzer_assesment/core/injection/configure_dependencies.dart';
import 'package:gazzer_assesment/core/utils/app_logger.dart';

Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    logDebug('Initializing services...');
    await configureDependencies();
    logInfo('All services initialized');
  } catch (error, stackTrace) {
    logError('Error initializing services', stackTrace, error);
    rethrow;
  }

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
}

Widget buildApp() => const MyApp();
