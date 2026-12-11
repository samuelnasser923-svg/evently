import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';

/// The "EVENTLY" wordmark. It occupies the design's 142 x 26 box; the original
/// lettering is custom art in the Figma file, so this is Poppins ExtraBold
/// scaled into that footprint (see README, "What is approximated").
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.width = 142, this.height = 26, this.color});

  final double width;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final strings = AppScope.of(context).strings;
    return SizedBox(
      width: width,
      height: height,
      child: FittedBox(
        fit: BoxFit.contain,
        child: Text(
          strings['appName'],
          maxLines: 1,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 34,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.4,
            height: 1,
            color: color ?? palette.accent,
          ),
        ),
      ),
    );
  }
}

/// Convenience for pages that only need the current copy table.
AppStrings stringsOf(BuildContext context) => AppScope.of(context).strings;
