import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_metrics.dart';

/// The 32 x 32 rounded-square icon button used in the header rows
/// (back chevron, edit, delete) and the onboarding "Skip" pill.
class HeaderIconButton extends StatelessWidget {
  const HeaderIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.iconSize = 18,
    this.iconColor,
    this.borderColor,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double iconSize;
  final Color? iconColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final color = iconColor ?? palette.textPrimary;
    return Tooltip(
      message: tooltip ?? '',
      child: SizedBox(
        width: AppMetrics.headerButtonSize,
        height: AppMetrics.headerButtonSize,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppMetrics.headerRadius),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(AppMetrics.headerRadius),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppMetrics.headerRadius),
                border: Border.all(color: borderColor ?? palette.border),
              ),
              child: Icon(icon, size: iconSize, color: color),
            ),
          ),
        ),
      ),
    );
  }
}

/// Outlined pill used for "Skip" on the onboarding slides (32 tall).
class SkipPill extends StatelessWidget {
  const SkipPill({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return SizedBox(
      height: AppMetrics.headerButtonSize,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: palette.border),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: palette.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
