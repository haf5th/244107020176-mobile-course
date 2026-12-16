# Deployment & Monitoring Checklist

1. Pastikan `version` pada `pubspec.yaml` sudah sesuai release tag.
2. Gunakan `--dart-define=APP_ENV=production` saat build rilis (`flutter build apk --release` / `flutter build appbundle --release`).
3. Verifikasi logging telemetri di `MonitoringPage` (`/monitoring`) tidak membocorkan token atau PII.
4. Jalankan `flutter analyze` dan `flutter test` sebelum rilis.
