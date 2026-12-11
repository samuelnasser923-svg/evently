import 'package:flutter/material.dart';

import '../../../core/theme/app_metrics.dart';
import '../../../core/theme/app_text_styles.dart';
import 'pager_dots.dart';

/// One onboarding slide: illustration, optional pager dots, heading and body.
class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.artAsset,
    required this.title,
    required this.body,
    this.dotIndex,
    this.extra,
  });

  final String artAsset;
  final String title;
  final String body;

  /// When set, pager dots are drawn above the heading.
  final int? dotIndex;

  /// Slide-1 extra content (the language and theme selectors).
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final hasDots = dotIndex != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
              top: AppMetrics.onboardingArtTopGap,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.contain,
                child: Image.asset(
                  artAsset,
                  height: AppMetrics.onboardingArtMaxHeight,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: hasDots ? 26 : AppMetrics.onboardingTitleGap),
        if (hasDots) ...[
          PagerDots(index: dotIndex!, count: 4),
          const SizedBox(height: 23),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppMetrics.pagePadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.headingStyle(context)),
              const SizedBox(height: 16),
              Text(body, style: AppTextStyles.bodyStyle(context)),
              if (extra != null) ...[const SizedBox(height: 18), extra!],
            ],
          ),
        ),
      ],
    );
  }
}
