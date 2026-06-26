import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meri_dukan/app/app.dart';
import 'package:meri_dukan/app/providers/core_providers.dart';
import 'package:meri_dukan/core/config/app_config.dart';
import 'package:meri_dukan/core/logging/app_logger.dart';
import 'package:meri_dukan/features/bootstrap/data/bootstrap_repository.dart';

void main() {
  testWidgets('MeriDukanApp shows design system gallery', (tester) async {
    final config = AppConfig(
      appName: 'Meri Dukan',
      environment: AppEnvironment.development,
      logLevel: LogLevel.debug,
      isarDbName: 'test',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(config),
          appLoggerProvider.overrideWithValue(AppLogger(config)),
          bootstrapRepositoryProvider.overrideWithValue(
            _FakeBootstrapRepository(),
          ),
        ],
        child: const MeriDukanApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Design System'), findsOneWidget);
    expect(find.text('Application ready'), findsOneWidget);
  });
}

class _FakeBootstrapRepository implements BootstrapRepository {
  @override
  Future<String?> getSchemaVersion() async => '1';
}
