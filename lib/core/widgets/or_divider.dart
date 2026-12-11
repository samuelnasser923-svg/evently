import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_metrics.dart';
import '../theme/app_text_styles.dart';

/// "Or" divider with a hairline either side of the label.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final line = Expanded(child: Divider(color: palette.border, height: 1));
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppTextStyles.fontFamily,
              fontSize: AppTextStyles.small,
              color: palette.textSecondary,
            ),
          ),
        ),
        line,
      ],
    );
  }
}

/// Outlined "continue with Google" button: 343 x 48, 12 radius.
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final radius = BorderRadius.circular(AppMetrics.buttonRadius);
    return SizedBox(
      height: AppMetrics.buttonHeight,
      width: double.infinity,
      child: Material(
        color: palette.surface,
        borderRadius: radius,
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: palette.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const GoogleG(),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontFamily,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: palette.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The four-colour Google "G", drawn so the button needs no image asset.
class GoogleG extends StatelessWidget {
  const GoogleG({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _GoogleGPainter());
  }
}

class _GoogleGPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.24;
    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: (size.width - stroke) / 2,
    );
    void arc(Color color, double start, double sweep) {
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, start, sweep, false, paint);
    }

    arc(const Color(0xFF4285F4), -0.32, 1.02); // right / blue
    arc(const Color(0xFF34A853), 0.72, 1.05); // bottom / green
    arc(const Color(0xFFFBBC05), 1.80, 0.95); // left / yellow
    arc(const Color(0xFFEA4335), 2.78, 1.32); // top / red

    // Blue crossbar into the middle of the G.
    final barPaint = Paint()..color = const Color(0xFF4285F4);
    final barHeight = stroke * 0.92;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.52,
        size.height / 2 - barHeight / 2,
        size.width * 0.44,
        barHeight,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
