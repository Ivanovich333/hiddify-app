import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hiddify/features/connection/model/connection_status.dart';
import 'package:hiddify/features/connection/notifier/connection_notifier.dart';
import 'package:hiddify/features/home/widget/connection_button.dart';
import 'package:hiddify/features/home/widget/smart_routing_card.dart';
import 'package:hiddify/features/home/widget/subscription_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionStatus = ref.watch(connectionNotifierProvider);

    final statusText = switch (connectionStatus) {
      AsyncData(value: Connected()) => 'Подключено',
      AsyncData(value: Connecting()) => 'Подключение...',
      AsyncData(value: Disconnecting()) => 'Отключение...',
      AsyncData(value: Disconnected()) => 'Отключено',
      AsyncError() => 'Отключено',
      _ => '',
    };

    final statusColor = switch (connectionStatus) {
      AsyncData(value: Connected()) => const Color(0xFF4CAF50),
      AsyncData(value: Connecting()) || AsyncData(value: Disconnecting()) => const Color(0xFFFFC107),
      _ => Colors.white70,
    };

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              const Text(
                'WHITE STOP',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                ),
              ),
              const Spacer(flex: 2),
              const ConnectionButton(),
              const Gap(24),
              Text(
                statusText,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Gap(24),
              const SmartRoutingCard(),
              const Gap(12),
              const SubscriptionCard(),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
