import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Language segmented control (English / Arabic) and the theme sun/moon
/// toggle from onboarding slide 1. Both are 32 tall on the frames.
class PreferenceSelectors extends StatelessWidget {
  const PreferenceSelectors({
    super.key,
    required this.languageLabel,
    required this.themeLabel,
    required this.englishLabel,
    required this.arabicLabel,
    required this.languageCode,
    required this.onLanguageChanged,
    required this.isDark,
    required this.onThemeChanged,
  });

  final String languageLabel;
  final String themeLabel;
  final String englishLabel;
  final String arabicLabel;
  final String languageCode;
  final ValueChanged<String> onLanguageChanged;
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SelectorRow(
          label: languageLabel,
          child: _LanguageSegmented(
            englishLabel: englishLabel,
            arabicLabel: arabicLabel,
            languageCode: languageCode,
            onChanged: onLanguageChanged,
          ),
        ),
        const SizedBox(height: 16),
        _SelectorRow(
          label: themeLabel,
          child: _ThemeToggle(isDark: isDark, onChanged: onThemeChanged),
        ),
      ],
    );
  }
}

class _SelectorRow extends StatelessWidget {
  const _SelectorRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Row(
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.labelStyle(context),
            ),
          ),
          const SizedBox(width: 12),
          child,
        ],
      ),
    );
  }
}

class _LanguageSegmented extends StatelessWidget {
  const _LanguageSegmented({
    required this.englishLabel,
    required this.arabicLabel,
    required this.languageCode,
    required this.onChanged,
  });

  final String englishLabel;
  final String arabicLabel;
  final String languageCode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _pill(context, 'English', englishLabel, languageCode == 'en'),
          _pill(context, 'ar', arabicLabel, languageCode == 'ar'),
        ],
      ),
    );
  }

  Widget _pill(
    BuildContext context,
    String code,
    String label,
    bool selected,
  ) {
    final palette = AppPalette.of(context);
    return GestureDetector(
      onTap: () => onChanged(code),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? palette.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          maxLines: 1,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : palette.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle({required this.isDark, required this.onChanged});

  final bool isDark;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _square(context, Icons.wb_sunny_outlined, !isDark, () => onChanged(false)),
        const SizedBox(width: 8),
        _square(context, Icons.nightlight_round, isDark, () => onChanged(true)),
      ],
    );
  }

  Widget _square(
    BuildContext context,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    final palette = AppPalette.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: selected ? palette.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? palette.accent : palette.border,
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: selected ? Colors.white : palette.textPrimary,
        ),
      ),
    );
  }
}
