import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gazzer_assesment/core/bootstrap/bootstrap.dart';
import 'package:gazzer_assesment/core/utils/app_logger.dart';

void main() {
  FlutterError.onError = (details) => logError('Flutter framework error', details.stack, details.exception);

  runZonedGuarded<Future<void>>(
    () async {
      await initializeApp();
      runApp(buildApp());
    },
    (error, stackTrace) => logError('Uncaught error in main zone', stackTrace, error),
  );
}
