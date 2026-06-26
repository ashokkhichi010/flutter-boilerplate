import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:meri_dukan/features/bootstrap/presentation/screens/bootstrap_screen.dart';
import 'package:meri_dukan/app/providers/core_providers.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final logger = ref.watch(appLoggerProvider);
  logger.debug('GoRouter initialized');

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'bootstrap',
        builder: (context, state) => const BootstrapScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    ),
  );
});
