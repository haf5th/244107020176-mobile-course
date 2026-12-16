import 'package:campus_notify/core/security_guard.dart';
import 'package:campus_notify/pages/security_audit_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SecurityGuard Unit Tests', () {
    test('isHttpsUrl hanya mengizinkan skema https dengan host valid', () {
      expect(SecurityGuard.isHttpsUrl('https://api.campus.ac.id/v1'), isTrue);
      expect(SecurityGuard.isHttpsUrl('http://api.campus.ac.id/v1'), isFalse);
      expect(SecurityGuard.isHttpsUrl('javascript:alert(1)'), isFalse);
      expect(SecurityGuard.isHttpsUrl('not-a-url'), isFalse);
    });

    test('redactSensitiveData menyensor NIK, nomor HP, email, dan Bearer token', () {
      const sample =
          'NIK 3507123456789012, HP 081234567890, email user@polinema.ac.id, auth Bearer abc.def-123';
      final redacted = SecurityGuard.redactSensitiveData(sample);
      expect(redacted, contains('[NIK_REDACTED]'));
      expect(redacted, contains('[PHONE_REDACTED]'));
      expect(redacted, contains('[EMAIL_REDACTED]'));
      expect(redacted, contains('Bearer [REDACTED]'));
      expect(redacted, isNot(contains('3507123456789012')));
    });

    test('sanitizeInput menghapus tag HTML dan whitespace berlebih', () {
      expect(
        SecurityGuard.sanitizeInput('  <script>alert(1)</script>Halo  '),
        'alert(1)Halo',
      );
    });

    test('isStrongPassword memvalidasi panjang dan kombinasi karakter', () {
      expect(SecurityGuard.isStrongPassword('Pass1234'), isTrue);
      expect(SecurityGuard.isStrongPassword('weak'), isFalse);
      expect(SecurityGuard.isStrongPassword('alllowercase1'), isFalse);
      expect(SecurityGuard.isStrongPassword('NoDigitsHere'), isFalse);
    });
  });

  group('SecurityAuditPage Widget Tests', () {
    testWidgets('menjalankan pemeriksaan sanitasi & redaksi PII di UI', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: SecurityAuditPage()));
      await tester.pumpAndSettle();

      expect(find.text('Security Center'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('security-test-input')),
        '<b>NIK: 3507123456789012</b>',
      );
      await tester.tap(find.byKey(const Key('security-run-btn')));
      await tester.pumpAndSettle();

      expect(find.text('Valid HTTPS URL: Tidak'), findsOneWidget);
      expect(find.text('Sanitized: NIK: 3507123456789012'), findsOneWidget);
      expect(find.text('Redacted: NIK: [NIK_REDACTED]'), findsOneWidget);
    });
  });
}
