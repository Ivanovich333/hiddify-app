import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateBanner extends StatelessWidget {
  final String updateUrl;
  const UpdateBanner({super.key, required this.updateUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF00D9A6).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF00D9A6).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.arrow_circle_up, color: Color(0xFF00D9A6), size: 20),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('Доступно обновление', style: TextStyle(color: Colors.white, fontSize: 14)),
          ),
          TextButton(
            onPressed: () => launchUrl(Uri.parse(updateUrl)),
            child: const Text('Обновить', style: TextStyle(color: Color(0xFF00D9A6))),
          ),
        ],
      ),
    );
  }
}

class ForceUpdateScreen extends StatelessWidget {
  final String updateUrl;
  const ForceUpdateScreen({super.key, required this.updateUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.system_update, size: 64, color: Color(0xFF00D9A6)),
              const SizedBox(height: 24),
              const Text(
                'Требуется обновление',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Text(
                'Текущая версия больше не поддерживается.',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 15),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => launchUrl(Uri.parse(updateUrl)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00D9A6),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                child: const Text('Обновить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
