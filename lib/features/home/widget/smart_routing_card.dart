import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SmartRoutingCard extends StatefulWidget {
  const SmartRoutingCard({super.key});

  @override
  State<SmartRoutingCard> createState() => _SmartRoutingCardState();
}

class _SmartRoutingCardState extends State<SmartRoutingCard> {
  bool _enabled = true;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _enabled = prefs.getBool('ws_smart_routing_enabled') ?? true;
    });
  }

  Future<void> _toggle(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ws_smart_routing_enabled', value);
    setState(() => _enabled = value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _enabled
              ? const Color(0xFF00D9A6).withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.shield,
            color: _enabled ? const Color(0xFF00D9A6) : Colors.white54,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Непрерывное соединение',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  'Банки и госуслуги работают напрямую',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: _enabled,
            onChanged: _toggle,
            activeColor: const Color(0xFF00D9A6),
          ),
        ],
      ),
    );
  }
}
