import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/format.dart';
import '../core/monitoring_service.dart';

class MonitoringPage extends ConsumerWidget {
  const MonitoringPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final events = ref.watch(monitoringProvider);
    final errorCount = events
        .where((e) => e.severity == MonitoringSeverity.error)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Deployment & Monitoring')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${config.appName} v${config.version}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Environment: ${config.environment}'),
                    Text('API Base: ${config.apiBaseUrl}'),
                    const SizedBox(height: 8),
                    Text(
                      'Total Event: ${events.length} | Error Tercatat: $errorCount',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  key: const Key('simulate-event-btn'),
                  onPressed: () {
                    ref
                        .read(monitoringProvider.notifier)
                        .recordEvent(
                          'health_check',
                          detail: 'Status layanan sehat',
                        );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Catat Event'),
                ),
                ElevatedButton.icon(
                  key: const Key('simulate-error-btn'),
                  onPressed: () {
                    ref
                        .read(monitoringProvider.notifier)
                        .recordError(Exception('Simulasi timeout API'));
                  },
                  icon: const Icon(Icons.bug_report_outlined),
                  label: const Text('Simulasi Error'),
                ),
                OutlinedButton(
                  key: const Key('clear-events-btn'),
                  onPressed: () {
                    ref.read(monitoringProvider.notifier).clear();
                  },
                  child: const Text('Bersihkan'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Log Telemetri & Error',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: events.isEmpty
                  ? const Center(child: Text('Belum ada event tercatat.'))
                  : ListView.builder(
                      itemCount: events.length,
                      itemBuilder: (context, index) {
                        final event = events[index];
                        final icon = switch (event.severity) {
                          MonitoringSeverity.info => Icons.info_outline,
                          MonitoringSeverity.warning =>
                            Icons.warning_amber_outlined,
                          MonitoringSeverity.error => Icons.error_outline,
                        };
                        return ListTile(
                          leading: Icon(icon),
                          title: Text(event.name),
                          subtitle: Text(
                            '${event.detail}\n${formatDate(event.timestamp)}',
                          ),
                          isThreeLine: true,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
