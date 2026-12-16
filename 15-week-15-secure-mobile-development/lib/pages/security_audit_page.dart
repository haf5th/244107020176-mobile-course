import 'package:flutter/material.dart';

import '../core/security_guard.dart';

class SecurityAuditPage extends StatefulWidget {
  const SecurityAuditPage({super.key});

  @override
  State<SecurityAuditPage> createState() => _SecurityAuditPageState();
}

class _SecurityAuditPageState extends State<SecurityAuditPage> {
  final _inputController = TextEditingController();
  String _sanitizedResult = '';
  String _redactedResult = '';
  bool? _isHttpsValid;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _runCheck() {
    final raw = _inputController.text;
    setState(() {
      _sanitizedResult = SecurityGuard.sanitizeInput(raw);
      _redactedResult = SecurityGuard.redactSensitiveData(_sanitizedResult);
      _isHttpsValid = SecurityGuard.isHttpsUrl(raw);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Security Center')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.lock_outline, color: Colors.green),
                  title: Text('Encrypted Token Storage'),
                  subtitle: Text(
                    'Access & refresh token disimpan via FlutterSecureStorage',
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.https_outlined, color: Colors.green),
                  title: Text('HTTPS Transport Guard'),
                  subtitle: Text(
                    'Validasi skema HTTPS sebelum request jaringan',
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.shield_outlined, color: Colors.green),
                  title: Text('PII Redaction & Input Sanitization'),
                  subtitle: Text(
                    'NIK, nomor HP, email, dan Bearer token disensor dari log',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Uji Sanitasi & Redaksi PII',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            key: const Key('security-test-input'),
            controller: _inputController,
            decoration: const InputDecoration(
              labelText: 'Masukkan teks / URL uji',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            key: const Key('security-run-btn'),
            onPressed: _runCheck,
            child: const Text('Periksa Keamanan'),
          ),
          if (_isHttpsValid != null) ...[
            const SizedBox(height: 12),
            Text('Valid HTTPS URL: ${_isHttpsValid! ? "Ya" : "Tidak"}'),
            Text('Sanitized: $_sanitizedResult'),
            Text('Redacted: $_redactedResult'),
          ],
        ],
      ),
    );
  }
}
