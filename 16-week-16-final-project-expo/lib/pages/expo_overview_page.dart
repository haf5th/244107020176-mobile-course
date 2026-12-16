import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../routes.dart';

class ExpoOverviewPage extends StatelessWidget {
  const ExpoOverviewPage({super.key});

  static const _modules = [
    (
      title: 'Clean Architecture & Auth',
      subtitle: 'Login JWT, FlutterSecureStorage & GoRouter guard',
      route: AppRoutes.home,
      icon: Icons.verified_user_outlined,
    ),
    (
      title: 'Offline-First Notes (SQLite)',
      subtitle: 'CRUD catatan lokal, validasi domain, & pencarian',
      route: AppRoutes.notes,
      icon: Icons.note_alt_outlined,
    ),
    (
      title: 'AI Chat, OCR & Speech',
      subtitle: 'Asisten AI Gemini, filter PII, & cache fallback',
      route: AppRoutes.chat,
      icon: Icons.smart_toy_outlined,
    ),
    (
      title: 'Deployment & Monitoring',
      subtitle: 'AppConfig environment & log telemetri error',
      route: AppRoutes.monitoring,
      icon: Icons.monitor_heart_outlined,
    ),
    (
      title: 'Security Center',
      subtitle: 'HTTPS guard, sanitasi input, & redaksi PII',
      route: AppRoutes.security,
      icon: Icons.security_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Final Project Expo — Campus Notify')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Campus Notify Capstone',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Integrasi seluruh modul Pemrograman Mobile (Week 1–16): '
                    'Clean Architecture, Offline-First SQLite, FCM, AI Feature, '
                    'Optimasi Performa, Testing, CI/CD, Monitoring, & Keamanan.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ..._modules.map(
            (m) => Card(
              child: ListTile(
                leading: Icon(m.icon),
                title: Text(m.title),
                subtitle: Text(m.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(m.route),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
