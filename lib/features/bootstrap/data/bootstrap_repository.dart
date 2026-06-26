import 'package:isar/isar.dart';

import 'package:meri_dukan/core/database/collections/app_meta.dart';
import 'package:meri_dukan/shared/constants/app_constants.dart';

abstract class BootstrapRepository {
  Future<String?> getSchemaVersion();
}

class BootstrapRepositoryImpl implements BootstrapRepository {
  BootstrapRepositoryImpl(this._isar);

  final Isar _isar;

  @override
  Future<String?> getSchemaVersion() async {
    final meta = await _isar.appMetas
        .filter()
        .keyEqualTo(AppConstants.schemaVersionKey)
        .findFirst();
    return meta?.value;
  }
}
