# Week 16 — Final Project Expo (Campus Notify)

Versi final terintegrasi aplikasi **Campus Notify** yang menggabungkan seluruh modul perkuliahan Pemrograman Mobile (Week 1–16):

- **Autentikasi & Keamanan (`features/auth`, `core/security_guard.dart`):** Login, token terenkripsi via `FlutterSecureStorage`, validasi HTTPS, sanitasi input, dan redaksi PII.
- **Push Notifications (`messaging/`):** FCM foreground/background/terminated dengan `flutter_local_notifications` dan deep linking `GoRouter`.
- **Offline-First Notes (`features/notes`):** Clean Architecture + SQLite (`sqflite`) + pencarian catatan + validasi domain.
- **AI Feature Integration (`ai/`, `features/chat_screen.dart`):** AI Chat Assistant, OCR (`google_ml_kit`), Speech-to-Text (`speech_to_text`), dan filter privasi.
- **Deployment & Monitoring (`core/app_config.dart`, `core/monitoring_service.dart`):** Konfigurasi environment `--dart-define` serta pencatatan telemetri & error.
- **Expo Overview (`pages/expo_overview_page.dart`):** Ringkasan arsitektur & navigasi cepat seluruh modul pada rute `/expo`.

## Cara Menjalankan
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
