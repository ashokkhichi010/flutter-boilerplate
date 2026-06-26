import 'package:flutter_dotenv/flutter_dotenv.dart';

enum AppEnvironment {
  development,
  staging,
  production;

  static AppEnvironment fromString(String value) {
    switch (value.toLowerCase()) {
      case 'staging':
        return AppEnvironment.staging;
      case 'production':
      case 'prod':
        return AppEnvironment.production;
      case 'development':
      case 'dev':
      default:
        return AppEnvironment.development;
    }
  }

  String get label {
    switch (this) {
      case AppEnvironment.development:
        return 'development';
      case AppEnvironment.staging:
        return 'staging';
      case AppEnvironment.production:
        return 'production';
    }
  }
}

enum LogLevel {
  trace,
  debug,
  info,
  warning,
  error;

  static LogLevel fromString(String value) {
    switch (value.toLowerCase()) {
      case 'trace':
        return LogLevel.trace;
      case 'info':
        return LogLevel.info;
      case 'warning':
      case 'warn':
        return LogLevel.warning;
      case 'error':
        return LogLevel.error;
      case 'debug':
      default:
        return LogLevel.debug;
    }
  }
}

class AppConfig {
  AppConfig({
    required this.appName,
    required this.environment,
    required this.logLevel,
    required this.isarDbName,
  });

  factory AppConfig.fromEnv() {
    return AppConfig(
      appName: dotenv.env['APP_NAME'] ?? 'Meri Dukan',
      environment: AppEnvironment.fromString(
        dotenv.env['APP_ENV'] ?? 'development',
      ),
      logLevel: LogLevel.fromString(dotenv.env['LOG_LEVEL'] ?? 'debug'),
      isarDbName: dotenv.env['ISAR_DB_NAME'] ?? 'meri_dukan',
    );
  }

  final String appName;
  final AppEnvironment environment;
  final LogLevel logLevel;
  final String isarDbName;

  bool get isDebug => environment != AppEnvironment.production;
}
