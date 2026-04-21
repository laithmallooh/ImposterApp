import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../models/category.dart';
import '../../models/enums.dart';
import '../../widgets/app_button.dart';
import '../../widgets/custom_timer_picker.dart';
import '../../widgets/party_background.dart';

class GameSetupScreen extends ConsumerWidget {
  const GameSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setup = ref.watch(setupProvider);
    final wordCats = ref.watch(wordCategoriesProvider).valueOrNull ?? [];
    final imageCats = ref.watch(imageCategoriesProvider).valueOrNull ?? [];
    final cats = setup.contentType == ContentType.words ? wordCats : imageCats;
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = width < 360 ? 14.0 : 20.0;
    final sectionPadding = width < 360 ? 16.0 : 20.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('إعداد اللعبة'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: PartyBackground(
        child: SafeArea(
          child: SingleChildScrollView(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Players count section
              Container(
                padding: EdgeInsets.all(sectionPadding),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.people_rounded, color: AppColors.primary, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                          'عدد اللاعبين: ${setup.playersCount}',
                          style: TextStyle(
                            fontSize: width < 360 ? 16 : 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: AppColors.primary.withValues(alpha: 0.2),
                        thumbColor: AppColors.primary,
                        overlayColor: AppColors.primary.withValues(alpha: 0.1),
                        valueIndicatorColor: AppColors.primary,
                        valueIndicatorTextStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: Slider(
                        min: AppConstants.minPlayers.toDouble(),
                        max: AppConstants.maxPlayers.toDouble(),
                        value: setup.playersCount.toDouble(),
                        divisions: AppConstants.maxPlayers - AppConstants.minPlayers,
                        label: '${setup.playersCount}',
                        onChanged: (v) => ref.read(setupProvider.notifier).state = 
                            setup.copyWith(playersCount: v.toInt()),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),

              const SizedBox(height: 20),

              // Content type selection
              Container(
                padding: EdgeInsets.all(sectionPadding),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.category_rounded, color: AppColors.accent, size: 24),
                        SizedBox(width: 12),
                        Text(
                          'نوع المحتوى',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<ContentType>(
                      segments: const [
                        ButtonSegment(value: ContentType.words, label: Text('كلمات')),
                        ButtonSegment(value: ContentType.images, label: Text('صور')),
                      ],
                      selected: {setup.contentType},
                      onSelectionChanged: (s) {
                        ref.read(setupProvider.notifier).state = setup.copyWith(
                          contentType: s.first,
                          clearCategory: true,
                          categoryName: 'بدون تصنيف',
                        );
                      },
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.2),

              const SizedBox(height: 20),

              // Category selection
              Container(
                padding: EdgeInsets.all(sectionPadding),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.folder_rounded, color: AppColors.neonBlue, size: 24),
                        SizedBox(width: 12),
                        Text(
                          'اختر التصنيف',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int?>(
                      initialValue: setup.categoryId,
                      items: [
                        const DropdownMenuItem<int?>(value: null, child: Text('بدون تصنيف')),
                        ...cats.map((c) => DropdownMenuItem<int?>(value: c.id, child: Text(c.nameAr))),
                      ],
                      onChanged: (v) {
                        Category? selected;
                        for (final c in cats) {
                          if (c.id == v) {
                            selected = c;
                            break;
                          }
                        }
                        ref.read(setupProvider.notifier).state = setup.copyWith(
                          categoryId: v,
                          categoryName: selected?.nameAr ?? 'بدون تصنيف',
                        );
                      },
                      decoration: const InputDecoration(
                        labelText: 'التصنيف',
                        hintText: 'اختر تصنيفاً',
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideY(begin: 0.2),

              const SizedBox(height: 20),

              // Timer picker
              CustomTimerPicker(
                initialSeconds: setup.timerSeconds,
                onChanged: (s) => ref.read(setupProvider.notifier).state = 
                    setup.copyWith(timerSeconds: s),
              ).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.2),

              const SizedBox(height: 30),

              // Start game button
              AppButton(
                label: 'ابدأ اللعبة',
                icon: Icons.play_arrow_rounded,
                gradient: AppColors.successGradient,
                onPressed: () async {
                  HapticFeedback.selectionClick();
                  final repo = ref.read(gameRepositoryProvider);
                  final session = await repo.createSession(
                    playersCount: setup.playersCount,
                    contentType: setup.contentType == ContentType.words ? 'words' : 'images',
                    categoryId: setup.categoryId,
                    categoryName: setup.categoryName,
                    timerSeconds: setup.timerSeconds,
                  );
                  ref.read(currentSessionProvider.notifier).state = session;
                  await repo.incrementGamesPlayed();
                  await ref.read(appControllerProvider.notifier).load();
                  await repo.saveSetting('last_players_count', '${setup.playersCount}');
                  await repo.saveSetting('last_type', setup.contentType == ContentType.words ? 'words' : 'images');
                  await repo.saveSetting('last_category_id', setup.categoryId?.toString() ?? '');
                  await repo.saveSetting('last_timer_seconds', '${setup.timerSeconds}');
                  if (context.mounted) context.push(AppRoutes.reveal);
                },
              ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideY(begin: 0.3),

              const SizedBox(height: 20),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
