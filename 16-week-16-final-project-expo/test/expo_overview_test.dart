import 'package:campus_notify/pages/expo_overview_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ExpoOverviewPage menampilkan ringkasan modul capstone', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ExpoOverviewPage()));
    await tester.pumpAndSettle();

    expect(find.text('Final Project Expo — Campus Notify'), findsOneWidget);
    expect(find.text('Campus Notify Capstone'), findsOneWidget);
    expect(find.text('Clean Architecture & Auth'), findsOneWidget);
    expect(find.text('Offline-First Notes (SQLite)'), findsOneWidget);
    expect(find.text('AI Chat, OCR & Speech'), findsOneWidget);
    expect(find.text('Deployment & Monitoring'), findsOneWidget);
    expect(find.text('Security Center'), findsOneWidget);
  });
}
