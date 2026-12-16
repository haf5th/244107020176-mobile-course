/// Utilitas keamanan murni Dart untuk validasi transport, sanitasi input,
/// dan redaksi data sensitif (PII) sebelum pencatatan log atau pengiriman AI.
class SecurityGuard {
  const SecurityGuard._();

  static final RegExp _nikRegex = RegExp(r'\b\d{16}\b');
  static final RegExp _phoneRegex = RegExp(r'(?:\+62|62|0)8\d{8,11}\b');
  static final RegExp _emailRegex = RegExp(
    r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
  );
  static final RegExp _bearerRegex = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _htmlTagRegex = RegExp(r'<[^>]*>');
  static final RegExp _controlCharsRegex = RegExp(r'[\x00-\x1F\x7F]');

  /// Memastikan URL menggunakan HTTPS yang aman dan memiliki host valid.
  static bool isHttpsUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    return uri.scheme == 'https' && uri.host.isNotEmpty;
  }

  /// Menyensor NIK (16 digit), nomor HP Indonesia, email, dan Bearer token.
  static String redactSensitiveData(String input) {
    return input
        .replaceAll(_bearerRegex, 'Bearer [REDACTED]')
        .replaceAll(_nikRegex, '[NIK_REDACTED]')
        .replaceAll(_phoneRegex, '[PHONE_REDACTED]')
        .replaceAll(_emailRegex, '[EMAIL_REDACTED]');
  }

  /// Membersihkan tag HTML/script dan karakter kontrol dari input pengguna.
  static String sanitizeInput(String input) {
    return input
        .replaceAll(_htmlTagRegex, '')
        .replaceAll(_controlCharsRegex, '')
        .trim();
  }

  /// Memvalidasi kekuatan kata sandi (minimal 8 karakter, huruf besar, kecil, angka).
  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasLower = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'\d'));
    return hasUpper && hasLower && hasDigit;
  }
}
