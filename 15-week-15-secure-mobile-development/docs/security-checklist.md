# Security Checklist (Week 15)

- [x] Token autentikasi & API key disimpan di `FlutterSecureStorage` (bukan `SharedPreferences`).
- [x] Validasi transport hanya mengizinkan endpoint `https://` melalui `SecurityGuard.isHttpsUrl`.
- [x] PII (NIK 16 digit, nomor telepon, email) dan Bearer token disensor via `SecurityGuard.redactSensitiveData`.
- [x] Input teks dibersihkan dari tag HTML dan karakter kontrol via `SecurityGuard.sanitizeInput`.
- [x] `flutter analyze` dan `flutter test` lulus 100%.
