import 'package:flutter/material.dart';

/// Colour tokens sampled pixel by pixel from the Figma frames.
///
/// Source frames (dark set, 375 x 812): onboarding 1-4, login, register,
/// forgot password, event edit. Light values come from the light frames'
/// background fill (#F4F7FF) plus the same accent, since the light set is the
/// same layout with inverted surfaces.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.border,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.danger,
  });

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color border;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color danger;

  static const AppPalette dark = AppPalette(
    brightness: Brightness.dark,
    background: Color(0xFF000F30),
    surface: Color(0xFF001440),
    border: Color(0xFF002D8F),
    accent: Color(0xFF457AED),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFD6D6D6),
    textMuted: Color(0xFF808798),
    danger: Color(0xFFFF4D4F),
  );

  static const AppPalette light = AppPalette(
    brightness: Brightness.light,
    background: Color(0xFFF4F7FF),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFD3DDF2),
    accent: Color(0xFF3A6BEA),
    textPrimary: Color(0xFF000F30),
    textSecondary: Color(0xFF4A5673),
    textMuted: Color(0xFF8A93A8),
    danger: Color(0xFFD93025),
  );

  static AppPalette of(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>();
    return palette ?? dark;
  }

  @override
  AppPalette copyWith({
    Brightness? brightness,
    Color? background,
    Color? surface,
    Color? border,
    Color? accent,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? danger,
  }) {
    return AppPalette(
      brightness: brightness ?? this.brightness,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      brightness: t < 0.5 ? brightness : other.brightness,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}
