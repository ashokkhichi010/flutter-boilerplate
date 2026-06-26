import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'package:meri_dukan/core/config/app_config.dart';
import 'package:meri_dukan/core/database/collections/app_meta.dart';
import 'package:meri_dukan/core/logging/app_logger.dart';
import 'package:meri_dukan/shared/constants/app_constants.dart';

Future<Isar> openIsar({
  required AppConfig config,
  required AppLogger logger,
}) async {
  final directory = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [AppMetaSchema],
    directory: directory.path,
    name: config.isarDbName,
  );

  logger.info('Isar opened at ${directory.path}/${config.isarDbName}');
  await _seedIfNeeded(isar: isar, logger: logger);
  return isar;
}

Future<void> _seedIfNeeded({
  required Isar isar,
  required AppLogger logger,
}) async {
  final existing = await isar.appMetas
      .filter()
      .keyEqualTo(AppConstants.schemaVersionKey)
      .findFirst();

  if (existing != null) {
    logger.debug(
      'Schema version already seeded: ${existing.value}',
    );
    return;
  }

  final meta = AppMeta()
    ..key = AppConstants.schemaVersionKey
    ..value = AppConstants.currentSchemaVersion
    ..updatedAt = DateTime.now();

  await isar.writeTxn(() async {
    await isar.appMetas.put(meta);
  });

  logger.info(
    'Seeded schema version ${AppConstants.currentSchemaVersion}',
  );
}
