import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class PartyBackground extends StatelessWidget {
  const PartyBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.bg1, AppColors.bg2, AppColors.bg3],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Decorative glow circles for party atmosphere
          Positioned(
            top: -60,
            right: -40,
            child: _GlowCircle(size: 140, color: AppColors.primary.withValues(alpha: 0.07)),
          ),
          Positioned(
            bottom: 120,
            left: -60,
            child: _GlowCircle(size: 180, color: AppColors.accent.withValues(alpha: 0.05)),
          ),
          Positioned(
            top: 300,
            right: -20,
            child: _GlowCircle(size: 90, color: AppColors.gold.withValues(alpha: 0.04)),
          ),
          Positioned(
            bottom: -30,
            right: 80,
            child: _GlowCircle(size: 110, color: AppColors.neonBlue.withValues(alpha: 0.04)),
          ),
          Positioned(
            top: 150,
            left: -30,
            child: _GlowCircle(size: 60, color: AppColors.primary.withValues(alpha: 0.06)),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: size * 0.8,
            spreadRadius: size * 0.2,
          ),
        ],
      ),
    );
  }
}
