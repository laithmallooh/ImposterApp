import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/party_background.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final settings = state.valueOrNull;
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: PartyBackground(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(isSmallPhone ? 12 : 16),
            children: [
              AppCard(
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings?.soundEnabled ?? true,
                      onChanged: (v) => ref.read(appControllerProvider.notifier).setSound(v),
                      title: const Text('تفعيل الأصوات'),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings?.hapticsEnabled ?? true,
                      onChanged: (v) => ref.read(appControllerProvider.notifier).setHaptics(v),
                      title: const Text('تفعيل الاهتزاز'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('عدد الألعاب'),
                  trailing: Text(
                    '${settings?.gamesPlayed ?? 0}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: 'تصفير الإحصائيات',
                icon: Icons.delete_sweep_rounded,
                isOutline: true,
                onPressed: () => ref.read(appControllerProvider.notifier).resetStats(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
