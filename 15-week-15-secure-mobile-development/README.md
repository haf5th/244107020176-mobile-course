# Week 15 — Secure Mobile Development

Implementasi kontrol keamanan aplikasi mobile pada **Campus Notify** (penyimpanan token terenkripsi, validasi HTTPS, sanitasi input, dan redaksi data sensitif / PII).

## Fitur Utama
- **SecurityGuard (`lib/core/security_guard.dart`):** Validasi URL HTTPS, redaksi NIK/telepon/email/Bearer token sebelum logging, sanitasi input HTML/control chars, serta validasi kekuatan password.
- **Security Center (`lib/pages/security_audit_page.dart`):** Halaman audit kontrol keamanan aplikasi dan penguji sanitasi/redaksi secara interaktif di rute `/security`.
- **Encrypted Token Storage:** Access token, refresh token, dan AI API key disimpan melalui `FlutterSecureStorage`.

## Cara Menjalankan
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
