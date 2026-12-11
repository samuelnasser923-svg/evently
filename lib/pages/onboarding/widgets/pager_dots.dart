import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_metrics.dart';

/// Three-dot pager; the active dot is a 24 x 8 pill (measured on the frames).
class PagerDots extends StatelessWidget {
  const PagerDots({super.key, required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: AppMetrics.dotGap / 2),
          height: AppMetrics.dotSize,
          width: active ? AppMetrics.activeDotWidth : AppMetrics.dotSize,
          decoration: BoxDecoration(
            color: active ? palette.accent : palette.border,
            borderRadius: BorderRadius.circular(AppMetrics.dotSize / 2),
          ),
        );
      }),
    );
  }
}
