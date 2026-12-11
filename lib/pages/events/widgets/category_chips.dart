import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/theme/app_text_styles.dart';

/// Horizontal category chips: 40 tall, pill radius, accent fill when selected.
/// The row scrolls, exactly as the design's row runs off the right edge.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  static const List<({String key, IconData icon})> _categories =
      <({String key, IconData icon})>[
    (key: 'chipBook', icon: Icons.menu_book_rounded),
    (key: 'chipSport', icon: Icons.directions_run_rounded),
    (key: 'chipBirthday', icon: Icons.cake_outlined),
    (key: 'chipMusic', icon: Icons.music_note_rounded),
    (key: 'chipArt', icon: Icons.palette_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return SizedBox(
      height: AppMetrics.chipHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: _categories.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppMetrics.chipGap),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category.key == selected;
          return _Chip(
            label: strings[category.key],
            icon: category.icon,
            selected: isSelected,
            onTap: () => onSelected(category.key),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final radius = BorderRadius.circular(AppMetrics.chipHeight / 2);
    return Material(
      color: selected ? palette.accent : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: AppMetrics.chipHeight,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: selected ? palette.accent : palette.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : palette.textPrimary,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white : palette.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Convenience alias so pages do not need to import the strings table twice.
typedef StringsLookup = AppStrings;
