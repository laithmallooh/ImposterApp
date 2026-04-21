import 'package:flutter/services.dart';

class HapticsService {
  HapticsService._();

  static Future<void> tap() => HapticFeedback.selectionClick();
  static Future<void> success() => HapticFeedback.mediumImpact();
}
