import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hiddify/features/profile_setup/view/import_screen.dart';

class WhiteStopSettingsPage extends StatelessWidget {
  const WhiteStopSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Настройки',
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 24),

            _sectionHeader('Профиль подписки'),
            _tile(
              icon: Icons.link,
              title: 'Импорт по ссылке',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ImportScreen())),
            ),
            const SizedBox(height: 24),

            _sectionHeader('Непрерывное соединение'),
            _tile(
              icon: Icons.apps,
              title: 'Обход приложений',
              subtitle: 'Банки и госуслуги',
              onTap: () {},
            ),
            _tile(
              icon: Icons.language,
              title: 'Обход доменов',
              subtitle: 'Автообновление включено',
              onTap: () {},
            ),
            const SizedBox(height: 24),

            _sectionHeader('О приложении'),
            _tile(icon: Icons.info_outline, title: 'Версия 1.0.0'),
            _tile(
              icon: Icons.support_agent,
              title: 'Поддержка',
              subtitle: '@ivanovich22',
              onTap: () => launchUrl(Uri.parse('https://t.me/ivanovich22')),
            ),
            _tile(
              icon: Icons.code,
              title: 'Исходный код (GPL v3)',
              onTap: () => launchUrl(Uri.parse('https://github.com/Ivanovich333/hiddify-app')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.4),
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _tile({required IconData icon, required String title, String? subtitle, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        leading: Icon(icon, color: Colors.white54, size: 22),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
        subtitle: subtitle != null
            ? Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 13))
            : null,
        trailing: onTap != null ? const Icon(Icons.chevron_right, color: Colors.white24, size: 20) : null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );
  }
}
