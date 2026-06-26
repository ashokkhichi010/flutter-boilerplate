// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Meri Dukan';

  @override
  String get bootstrapReady => 'Application ready';

  @override
  String get environmentLabel => 'Environment';

  @override
  String get databaseReady => 'Database ready';

  @override
  String get schemaVersionLabel => 'Schema version';
}
