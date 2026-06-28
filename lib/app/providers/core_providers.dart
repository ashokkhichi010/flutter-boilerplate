import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import 'package:my_app/core/config/app_config.dart';
import 'package:my_app/core/di/injection.dart';
import 'package:my_app/core/logging/app_logger.dart';
import 'package:my_app/features/bootstrap/data/bootstrap_repository.dart';

final appConfigProvider = Provider<AppConfig>((ref) => sl<AppConfig>());

final appLoggerProvider = Provider<AppLogger>((ref) => sl<AppLogger>());

final isarProvider = Provider<Isar>((ref) => sl<Isar>());

final bootstrapRepositoryProvider = Provider<BootstrapRepository>((ref) {
  return BootstrapRepositoryImpl(ref.watch(isarProvider));
});

final schemaVersionProvider = FutureProvider<String?>((ref) {
  return ref.watch(bootstrapRepositoryProvider).getSchemaVersion();
});
