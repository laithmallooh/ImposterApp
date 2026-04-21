import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/app_button.dart';
import '../../widgets/party_background.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appControllerProvider);
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width < 360 ? 16.0 : 20.0;
    final titleSize = size.width < 360 ? 28.0 : 32.0;
    return Scaffold(
      body: PartyBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsets.all(horizontalPadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - (horizontalPadding * 2)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                const SizedBox(height: 20),
                // App title with icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.party_mode_rounded,
                      color: AppColors.accent,
                      size: 40,
                    ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                    const SizedBox(width: 16),
                    Text(
                      'Imposter',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: AppColors.primary.withValues(alpha: 0.5),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
                  ],
                ),
                const SizedBox(height: 12),
                // Games played counter
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.gold.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    'عدد الألعاب: ${settings.valueOrNull?.gamesPlayed ?? 0}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                
                SizedBox(height: size.height * 0.06),
                
                // Main action buttons
                AppButton(
                  label: 'ابدأ اللعبة',
                  icon: Icons.play_arrow_rounded,
                  gradient: AppColors.successGradient,
                  onPressed: () => context.push(AppRoutes.setup),
                ).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.3),
                
                const SizedBox(height: 16),
                
                // Secondary buttons in a row
                size.width < 400
                    ? Column(
                        children: [
                          AppButton(
                            label: 'إدارة قاعدة البيانات',
                            icon: Icons.storage_rounded,
                            isOutline: true,
                            onPressed: () => context.push(AppRoutes.data),
                          ),
                          const SizedBox(height: 12),
                          AppButton(
                            label: 'الإعدادات',
                            icon: Icons.settings_rounded,
                            isOutline: true,
                            onPressed: () => context.push(AppRoutes.settings),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              label: 'إدارة قاعدة البيانات',
                              icon: Icons.storage_rounded,
                              isOutline: true,
                              onPressed: () => context.push(AppRoutes.data),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppButton(
                              label: 'الإعدادات',
                              icon: Icons.settings_rounded,
                              isOutline: true,
                              onPressed: () => context.push(AppRoutes.settings),
                            ),
                          ),
                        ],
                      ).animate().fadeIn(delay: 800.ms, duration: 600.ms).slideY(begin: 0.3),
                
                const SizedBox(height: 16),
                
                AppButton(
                  label: 'كيف تلعب',
                  icon: Icons.help_outline_rounded,
                  isOutline: true,
                  onPressed: () => context.push(AppRoutes.howToPlay),
                ).animate().fadeIn(delay: 1000.ms, duration: 600.ms).slideY(begin: 0.3),
                
                SizedBox(height: size.height * 0.1),
                
                // Footer text
                Text(
                  'Made with love for party games! <3',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w500,
                  ),
                ).animate().fadeIn(delay: 1200.ms, duration: 600.ms),
              ],
            ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
