import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../models/enums.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/party_background.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    if (session == null) return const Scaffold(body: SizedBox());
    final suspectCounts = <int, int>{};
    for (final v in session.votes.values) {
      suspectCounts[v] = (suspectCounts[v] ?? 0) + 1;
    }
    final mostVoted = suspectCounts.entries.isEmpty
        ? -1
        : suspectCounts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    final playersWin = mostVoted == session.imposterIndex;

    return Scaffold(
      appBar: AppBar(title: const Text('النتيجة')),
      body: PartyBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(isSmallPhone ? 14 : 16),
            child: Column(
              children: [
                AppCard(
                  padding: EdgeInsets.all(isSmallPhone ? 16 : 20),
                  child: Column(
                    children: [
                      Icon(
                        playersWin ? Icons.groups_rounded : Icons.masks_rounded,
                        color: playersWin ? AppColors.success : AppColors.accent,
                        size: isSmallPhone ? 46 : 56,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        playersWin ? 'فاز اللاعبون!' : 'فاز المحتال!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: isSmallPhone ? 30 : 36, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Text('المحتال: اللاعب ${session.imposterIndex + 1}', style: TextStyle(fontSize: isSmallPhone ? 20 : 24)),
                      const SizedBox(height: 12),
                      if (session.contentType == ContentType.words)
                        Text(
                          'الكلمة السرية: ${session.secretWord}',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: isSmallPhone ? 20 : 24),
                        )
                      else
                        Text(
                          'الصورة السرية: ${session.secretWord ?? "-"}',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: isSmallPhone ? 18 : 20),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                AppButton(
                  label: 'العب مجددًا',
                  icon: Icons.replay_rounded,
                  onPressed: () => context.go(AppRoutes.setup),
                ),
                const SizedBox(height: 10),
                AppButton(
                  label: 'العودة للرئيسية',
                  icon: Icons.home_rounded,
                  isOutline: true,
                  onPressed: () => context.go(AppRoutes.home),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
