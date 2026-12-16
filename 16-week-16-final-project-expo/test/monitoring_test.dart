import 'package:campus_notify/core/app_config.dart';
import 'package:campus_notify/core/monitoring_service.dart';
import 'package:campus_notify/pages/monitoring_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig & MonitoringNotifier Unit Tests', () {
    test('AppConfig.fromEnvironment memuat konfigurasi default production', () {
      final config = AppConfig.fromEnvironment();
      expect(config.appName, 'Campus Notify');
      expect(config.environment, 'production');
      expect(config.isProduction, isTrue);
      expect(config.apiBaseUrl, startsWith('https://'));
    });

    test(
      'MonitoringNotifier mencatat event dan error serta bisa dibersihkan',
      () {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        expect(container.read(monitoringProvider).length, 1);

        container
            .read(monitoringProvider.notifier)
            .recordEvent('sync_done', detail: '3 catatan disinkronkan');
        expect(container.read(monitoringProvider).length, 2);
        expect(container.read(monitoringProvider).first.name, 'sync_done');

        container
            .read(monitoringProvider.notifier)
            .recordError(Exception('Network timeout'));
        expect(container.read(monitoringProvider).length, 3);
        expect(
          container.read(monitoringProvider).first.severity,
          MonitoringSeverity.error,
        );

        container.read(monitoringProvider.notifier).clear();
        expect(container.read(monitoringProvider), isEmpty);
      },
    );
  });

  group('MonitoringPage Widget Tests', () {
    testWidgets('menampilkan status build dan merespons simulasi event/error', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: MonitoringPage())),
      );
      await tester.pumpAndSettle();

      expect(find.text('Deployment & Monitoring'), findsOneWidget);
      expect(find.textContaining('Campus Notify v'), findsOneWidget);
      expect(find.text('app_started'), findsOneWidget);

      await tester.tap(find.byKey(const Key('simulate-error-btn')));
      await tester.pumpAndSettle();
      expect(find.text('unhandled_error'), findsOneWidget);

      await tester.tap(find.byKey(const Key('clear-events-btn')));
      await tester.pumpAndSettle();
      expect(find.text('Belum ada event tercatat.'), findsOneWidget);
    });
  });
}
