import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_config.dart';

enum MonitoringSeverity { info, warning, error }

class MonitoringEvent {
  final DateTime timestamp;
  final String name;
  final String detail;
  final MonitoringSeverity severity;

  const MonitoringEvent({
    required this.timestamp,
    required this.name,
    this.detail = '',
    this.severity = MonitoringSeverity.info,
  });
}

class MonitoringNotifier extends Notifier<List<MonitoringEvent>> {
  @override
  List<MonitoringEvent> build() => [
    MonitoringEvent(
      timestamp: DateTime.now(),
      name: 'app_started',
      detail: 'Campus Notify monitoring aktif',
      severity: MonitoringSeverity.info,
    ),
  ];

  void recordEvent(
    String name, {
    String detail = '',
    MonitoringSeverity severity = MonitoringSeverity.info,
  }) {
    state = [
      MonitoringEvent(
        timestamp: DateTime.now(),
        name: name,
        detail: detail,
        severity: severity,
      ),
      ...state,
    ];
  }

  void recordError(Object error, [StackTrace? stackTrace]) {
    recordEvent(
      'unhandled_error',
      detail: error.toString(),
      severity: MonitoringSeverity.error,
    );
  }

  void clear() {
    state = [];
  }
}

final monitoringProvider =
    NotifierProvider<MonitoringNotifier, List<MonitoringEvent>>(
      MonitoringNotifier.new,
    );

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});
