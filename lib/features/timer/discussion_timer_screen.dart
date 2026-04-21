import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/party_background.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscussionTimerScreen extends ConsumerStatefulWidget {
  const DiscussionTimerScreen({super.key});

  @override
  ConsumerState<DiscussionTimerScreen> createState() => _DiscussionTimerScreenState();
}

class _DiscussionTimerScreenState extends ConsumerState<DiscussionTimerScreen> {
  Timer? timer;
  int remaining = 0;

  @override
  void initState() {
    super.initState();
    final session = ref.read(currentSessionProvider);
    remaining = session?.timerSeconds ?? 180;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remaining <= 0) {
        timer?.cancel();
        return;
      }
      setState(() => remaining--);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    final minutes = remaining ~/ 60;
    final seconds = remaining % 60;
    final timeText = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('وقت النقاش')),
      body: PartyBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(isSmallPhone ? 14 : 18),
            child: Column(
              children: [
                const SizedBox(height: 16),
                AppCard(
                  padding: EdgeInsets.all(isSmallPhone ? 18 : 24),
                  child: Column(
                    children: [
                      const Icon(Icons.timer_rounded, color: AppColors.accent, size: 36),
                      const SizedBox(height: 10),
                      Text(
                        'الوقت المتبقي',
                        style: TextStyle(
                          fontSize: isSmallPhone ? 18 : 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        timeText,
                        style: TextStyle(
                          fontSize: isSmallPhone ? 54 : 68,
                          fontWeight: FontWeight.w800,
                          color: AppColors.neonBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                AppButton(
                  label: 'الانتقال للتصويت',
                  icon: Icons.how_to_vote_rounded,
                  onPressed: () => context.push(AppRoutes.voting),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
