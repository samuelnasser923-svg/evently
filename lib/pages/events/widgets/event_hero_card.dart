import 'package:flutter/material.dart';

import '../../../core/theme/app_metrics.dart';

/// Rounded event artwork card: 343 x 193 with 20 radius on the frames.
/// The artwork itself is the design's own illustration, cropped from the
/// Figma frame and shipped as an asset.
class EventHeroCard extends StatelessWidget {
  const EventHeroCard({
    super.key,
    required this.asset,
    this.height = AppMetrics.heroHeight,
    this.onTap,
  });

  final String asset;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppMetrics.cardRadius);
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) => const SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
