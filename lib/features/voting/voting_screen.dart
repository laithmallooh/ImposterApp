import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/app_button.dart';
import '../../widgets/party_background.dart';

class VotingScreen extends ConsumerStatefulWidget {
  const VotingScreen({super.key});

  @override
  ConsumerState<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends ConsumerState<VotingScreen> {
  int voter = 0;
  int? selected;
  bool showVotes = false;
  final Map<int, int> votes = {};

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    if (session == null) return const Scaffold(body: SizedBox());
    return Scaffold(
      appBar: AppBar(title: const Text('التصويت')),
      body: PartyBackground(
        child: SafeArea(
          child: Padding(
          padding: EdgeInsets.all(isSmallPhone ? 12 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'تصويت اللاعب ${voter + 1}',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: isSmallPhone ? 20 : 22, fontWeight: FontWeight.bold),
              ),
              SwitchListTile(
                value: showVotes,
                title: const Text('إظهار عدد الأصوات'),
                onChanged: (v) => setState(() => showVotes = v),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: session.playersCount,
                  itemBuilder: (_, i) {
                    final count = votes.values.where((e) => e == i).length;
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: selected == i ? AppColors.primary.withValues(alpha: 0.16) : AppColors.card,
                      child: ListTile(
                      onTap: () => setState(() => selected = i),
                      leading: Icon(
                        selected == i
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: selected == i ? AppColors.primary : Colors.white70,
                      ),
                      title: Text('اللاعب ${i + 1}${showVotes ? ' - $count صوت' : ''}'),
                      ),
                    );
                  },
                ),
              ),
              AppButton(
                onPressed: selected == null
                    ? null
                    : () {
                        votes[voter] = selected!;
                        if (voter + 1 < session.playersCount) {
                          setState(() {
                            voter++;
                            selected = null;
                          });
                        } else {
                          ref.read(currentSessionProvider.notifier).state =
                              session.copyWith(votes: votes);
                          context.push(AppRoutes.result);
                        }
                      },
                label: voter + 1 < session.playersCount ? 'تأكيد صوت اللاعب' : 'عرض النتيجة',
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
