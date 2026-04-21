import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Chip-based timer picker replacing the buggy DropdownButtonFormField.
/// Fixes the `initialValue` parameter bug (DropdownButtonFormField uses `value`, not `initialValue`).
class CustomTimerPicker extends StatelessWidget {
  const CustomTimerPicker({
    super.key,
    required this.initialSeconds,
    required this.onChanged,
  });

  final int initialSeconds;
  final ValueChanged<int> onChanged;

  static const _options = [60, 180, 300, 420, 600];
  static const _labels = ['١ دقيقة', '٣ دقائق', '٥ دقائق', '٧ دقائق', '١٠ دقائق'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.timer_rounded,
                color: AppColors.neonBlue, size: 22),
            const SizedBox(width: 8),
            Text(
              'مدة النقاش',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(_options.length, (i) {
            final selected = initialSeconds == _options[i];
            return GestureDetector(
              onTap: () => onChanged(_options[i]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: selected ? AppColors.primaryGradient : null,
                  color: selected ? null : AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected
                        ? Colors.transparent
                        : AppColors.primary.withValues(alpha: 0.2),
                  ),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  _labels[i],
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.white60,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
