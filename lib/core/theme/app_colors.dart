import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand - Professional Indigo/Blue (Enterprise-grade)
  static const Color primary = Color(0xFF2563EB); // Blue 600
  static const Color primaryLight = Color(0xFF60A5FA); // Blue 400
  static const Color primaryDark = Color(0xFF1D4ED8); // Blue 700

  // Secondary - Professional Teal/Cyan
  static const Color secondary = Color(0xFF0891B2); // Cyan 600
  static const Color secondaryLight = Color(0xFF22D3EE); // Cyan 400

  // Accent - Amber for CTAs/Badges
  static const Color accent = Color(0xFFF59E0B); // Amber 500
  static const Color accentLight = Color(0xFFFB923C); // Orange 400

  // Dark Theme - Deep Slate Navy (Modern Professional)
  static const Color bgDark = Color(0xFF0F172A); // Slate 900
  static const Color bgDarkSecondary = Color(0xFF1E293B); // Slate 800
  static const Color bgDarkCard = Color(0xFF1E293B); // Slate 800
  static const Color bgDarkCardHover = Color(0xFF334155); // Slate 700

  // Light Theme - Clean Off-White
  static const Color bgLight = Color(0xFFF8FAFC); // Slate 50
  static const Color bgLightSecondary = Color(0xFFF1F5F9); // Slate 100
  static const Color bgLightCard = Color(0xFFFFFFFF);
  static const Color bgLightCardHover = Color(0xFFF8FAFC);

  // Text Colors Dark Theme
  static const Color textDarkPrimary = Color(0xFFF1F5F9); // Slate 100
  static const Color textDarkSecondary = Color(0xFF94A3B8); // Slate 400
  static const Color textDarkMuted = Color(0xFF64748B); // Slate 500

  // Text Colors Light Theme
  static const Color textLightPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textLightSecondary = Color(0xFF475569); // Slate 600
  static const Color textLightMuted = Color(0xFF94A3B8); // Slate 400

  // Borders & Dividers
  static const Color borderDark = Color(0xFF334155); // Slate 700
  static const Color borderLight = Color(0xFFE2E8F0); // Slate 200

  // Gradients - Professional & Subtle
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF0891B2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGlowGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF0891B2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cyanBlueGradient = LinearGradient(
    colors: [Color(0xFF0891B2), Color(0xFF2563EB)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    colors: [Color(0xCC2D3436), Color(0x990F172A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Status Colors
  static const Color success = Color(0xFF10B981); // Emerald 500
  static const Color warning = Color(0xFFF59E0B); // Amber 500
  static const Color error = Color(0xFFEF4444); // Red 500
  static const Color info = Color(0xFF3B82F6); // Blue 500
}
