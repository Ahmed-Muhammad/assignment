import 'package:logger/logger.dart';

final Logger _logger = Logger(
  printer: PrettyPrinter(methodCount: 0, errorMethodCount: 5, lineLength: 80),
);

void logDebug(Object message) => _logger.d(message);

void logInfo(Object message) => _logger.i(message);

void logWarning(Object message) => _logger.w(message);

void logError(Object message, [StackTrace? stackTrace, Object? error]) => _logger.e(message, error: error, stackTrace: stackTrace);
