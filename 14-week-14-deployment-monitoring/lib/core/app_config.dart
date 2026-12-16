/// Konfigurasi build & deployment aplikasi Campus Notify.
class AppConfig {
  final String appName;
  final String version;
  final String environment;
  final String apiBaseUrl;

  const AppConfig({
    required this.appName,
    required this.version,
    required this.environment,
    required this.apiBaseUrl,
  });

  factory AppConfig.fromEnvironment() {
    const env = String.fromEnvironment('APP_ENV', defaultValue: 'production');
    const apiBase = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://api.campus-notify.example.com',
    );
    return const AppConfig(
      appName: 'Campus Notify',
      version: '1.0.0+1',
      environment: env,
      apiBaseUrl: apiBase,
    );
  }

  bool get isProduction => environment == 'production';
}
