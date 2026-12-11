import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Type scale measured off the frames.
///
/// Poppins is the closest freely available match for the design's geometric
/// sans (the "EVENTLY" wordmark is custom art, see README).
class AppTextStyles {
  const AppTextStyles._();

  static const String fontFamily = 'Poppins';

  /// Onboarding / login / edit screen headings. Frame band height 22-26.
  static const double heading = 21;

  /// Screen heading line height: onb4 title lines sit 32 apart.
  static const double headingHeight = 1.5;

  /// Body copy: 14 with 24 line pitch on the frames (14 * 1.7).
  static const double body = 14;
  static const double bodyHeight = 1.7;

  static const double label = 15;
  static const double field = 14;
  static const double button = 18;
  static const double small = 13;
  static const double appBarTitle = 16;

  static TextStyle headingStyle(BuildContext context, {double? size}) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size ?? heading,
      fontWeight: FontWeight.w600,
      height: headingHeight,
      color: palette.textPrimary,
    );
  }

  static TextStyle bodyStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: body,
      fontWeight: FontWeight.w400,
      height: bodyHeight,
      color: palette.textSecondary,
    );
  }

  static TextStyle labelStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: label,
      fontWeight: FontWeight.w500,
      color: palette.textPrimary,
    );
  }

  static TextStyle fieldStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: field,
      fontWeight: FontWeight.w400,
      color: palette.textPrimary,
    );
  }

  static TextStyle hintStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: field,
      fontWeight: FontWeight.w400,
      color: palette.textMuted,
    );
  }

  static TextStyle buttonStyle(BuildContext context) {
    return const TextStyle(
      fontFamily: fontFamily,
      fontSize: button,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
      color: Colors.white,
    );
  }

  static TextStyle linkStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: small,
      fontWeight: FontWeight.w500,
      color: palette.accent,
      decoration: TextDecoration.underline,
      decorationColor: palette.accent,
    );
  }

  static TextStyle appBarTitleStyle(BuildContext context) {
    final palette = AppPalette.of(context);
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: appBarTitle,
      fontWeight: FontWeight.w600,
      color: palette.textPrimary,
    );
  }
}
