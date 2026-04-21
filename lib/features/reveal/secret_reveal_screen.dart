import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/navigation/app_router.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../models/enums.dart';
import '../../widgets/animated_reveal_tile.dart';
import '../../widgets/app_button.dart';
import '../../widgets/party_background.dart';

class SecretRevealScreen extends ConsumerStatefulWidget {
  const SecretRevealScreen({super.key});

  @override
  ConsumerState<SecretRevealScreen> createState() => _SecretRevealScreenState();
}

class _SecretRevealScreenState extends ConsumerState<SecretRevealScreen> {
  int playerIndex = 0;
  bool revealed = false;

  Widget _buildImageDisplay(String imagePath) {
    // Only handle user-added local files
    if (imagePath.isNotEmpty && imagePath.contains('/') && 
        (imagePath.endsWith('.jpg') || imagePath.endsWith('.png') || imagePath.endsWith('.jpeg'))) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.file(
          File(imagePath),
          width: 140,
          height: 140,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.broken_image,
              size: 60,
              color: AppColors.primary,
            );
          },
        ),
      );
    }
    
    // If no valid image path, show message
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.photo_library_outlined,
          size: 60,
          color: AppColors.primary,
        ),
        SizedBox(height: 8),
        Text(
          'No image available',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    if (session == null) {
      return const Scaffold(body: Center(child: Text('لا توجد جلسة حالياً')));
    }
    final isImposter = playerIndex == session.imposterIndex;
    return Scaffold(
      appBar: AppBar(title: const Text('مرحلة الكشف السري')),
      body: PartyBackground(
        child: SafeArea(
          child: Padding(
          padding: EdgeInsets.all(isSmallPhone ? 14 : 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'دور اللاعب ${playerIndex + 1}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSmallPhone ? 20 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Center(
                  child: AnimatedRevealTile(
                    revealed: revealed,
                    child: revealed
                        ? (isImposter
                            ? Text(
                                'أنت المحتال',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isSmallPhone ? 30 : 36,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                ),
                              )
                            : session.contentType == ContentType.words
                                ? Text(
                                    session.secretWord ?? '',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isSmallPhone ? 28 : 34,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: isSmallPhone ? 120 : 140,
                                        height: isSmallPhone ? 120 : 140,
                                        decoration: BoxDecoration(
                                          color: AppColors.card,
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                                        ),
                                        child: _buildImageDisplay(session.secretImagePath ?? ''),
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        session.secretWord ?? 'Image',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: isSmallPhone ? 20 : 24,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ))
                        : Text(
                            'اضغط للكشف',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: isSmallPhone ? 22 : 26),
                          ),
                  ),
                ),
              ),
              AppButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  setState(() => revealed = !revealed);
                },
                label: revealed ? 'إخفاء' : 'اكشف',
              ),
              const SizedBox(height: 8),
              if (!revealed)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_rounded, color: AppColors.warning, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'يجب عليك الكشف عن دورك قبل المتابعة!',
                          style: TextStyle(
                            color: AppColors.warning,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().shake(duration: 500.ms, hz: 3),
              AppButton(
                onPressed: revealed ? () {
                  if (playerIndex + 1 < session.playersCount) {
                    setState(() {
                      playerIndex++;
                      revealed = false;
                    });
                  } else {
                    context.push(AppRoutes.timer);
                  }
                } : null,
                label: playerIndex + 1 < session.playersCount ? 'اللاعب التالي' : 'بدء النقاش',
              ).animate().fadeIn(),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
