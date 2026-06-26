import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

import 'package:meri_dukan/core/config/app_config.dart';

class AppLogger {
  AppLogger(AppConfig config) : _logger = _createLogger(config);

  final Logger _logger;

  static Logger _createLogger(AppConfig config) {
    return Logger(
      level: _mapLevel(config.logLevel),
      printer: kDebugMode
          ? PrettyPrinter(
              methodCount: 0,
              errorMethodCount: 5,
              lineLength: 80,
              colors: true,
              printEmojis: false,
            )
          : SimplePrinter(printTime: true),
    );
  }

  static Level _mapLevel(LogLevel level) {
    switch (level) {
      case LogLevel.trace:
        return Level.trace;
      case LogLevel.debug:
        return Level.debug;
      case LogLevel.info:
        return Level.info;
      case LogLevel.warning:
        return Level.warning;
      case LogLevel.error:
        return Level.error;
    }
  }

  void trace(String message) => _logger.t(message);
  void debug(String message) => _logger.d(message);
  void info(String message) => _logger.i(message);
  void warning(String message) => _logger.w(message);
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }
}
