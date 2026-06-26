import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';

import 'package:meri_dukan/core/config/app_config.dart';
import 'package:meri_dukan/core/database/isar_database.dart';
import 'package:meri_dukan/core/logging/app_logger.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  if (sl.isRegistered<AppConfig>()) {
    return;
  }

  final config = AppConfig.fromEnv();
  sl.registerSingleton<AppConfig>(config);

  final logger = AppLogger(config);
  sl.registerSingleton<AppLogger>(logger);
  logger.info('AppConfig loaded (${config.environment.label})');

  final isar = await openIsar(config: config, logger: logger);
  sl.registerSingleton<Isar>(isar);

  logger.info('Dependency injection configured');
}
