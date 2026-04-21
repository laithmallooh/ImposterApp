import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Backgrounds ──────────────────────────────────────────────
  static const bg1 = Color(0xFF0A0618);
  static const bg2 = Color(0xFF150D30);
  static const bg3 = Color(0xFF1A1040);

  // ── Cards ────────────────────────────────────────────────────
  static const card = Color(0xFF1E1445);
  static const cardLight = Color(0xFF2B1D58);

  // ── Primary ──────────────────────────────────────────────────
  static const primary = Color(0xFF9B5CFF);
  static const primaryLight = Color(0xFFB57FFF);
  static const primaryDark = Color(0xFF7A3FD9);

  // ── Accent ───────────────────────────────────────────────────
  static const accent = Color(0xFFFF5FA2);
  static const accentLight = Color(0xFFFF85B8);

  // ── Status ───────────────────────────────────────────────────
  static const success = Color(0xFF31D0AA);
  static const warning = Color(0xFFFFB74D);
  static const danger = Color(0xFFFF5252);

  // ── Extra ────────────────────────────────────────────────────
  static const gold = Color(0xFFFFD54F);
  static const neonBlue = Color(0xFF00D4FF);

  // ── Gradients ────────────────────────────────────────────────
  static const primaryGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const accentGradient = LinearGradient(
    colors: [accent, Color(0xFFFF8C42)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const successGradient = LinearGradient(
    colors: [success, neonBlue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const dangerGradient = LinearGradient(
    colors: [danger, accent],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const goldGradient = LinearGradient(
    colors: [Color(0xFFFFD54F), Color(0xFFFF8C42)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
