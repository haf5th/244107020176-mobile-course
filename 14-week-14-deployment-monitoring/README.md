# Week 14 — Deployment & Monitoring

Implementasi konfigurasi deployment (*environment/flavor*), telemetri event, dan pemantauan error pada aplikasi **Campus Notify**.

## Fitur Utama
- **Build & Environment Config (`lib/core/app_config.dart`):** Membaca konfigurasi environment (`APP_ENV`, `API_BASE_URL`) via `--dart-define`.
- **Monitoring & Telemetry Service (`lib/core/monitoring_service.dart`):** Mencatat event kesehatan aplikasi dan error ke state `monitoringProvider`.
- **Dashboard Monitoring (`lib/pages/monitoring_page.dart`):** Menampilkan versi aplikasi, environment aktif, ringkasan error, serta simulasi event/error pada rute `/monitoring`.

## Cara Menjalankan
```bash
flutter pub get
flutter analyze
flutter test
flutter run --dart-define=APP_ENV=staging
```
