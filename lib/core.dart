import 'package:flutter/material.dart';

/// Palette + asset suffix for the light / dark variants of the Evently design.
class Pal {
  final bool dark;
  const Pal(this.dark);

  Color get bg => dark ? const Color(0xFF000F30) : const Color(0xFFF4F7FF);
  Color get surface => dark ? const Color(0xFF001440) : const Color(0xFFFFFFFF);
  Color get stroke => dark ? const Color(0xFF002D8F) : const Color(0xFFF0F0F0);
  Color get text => dark ? Colors.white : const Color(0xFF1C1C1C);
  Color get subText => dark ? const Color(0xFFD6D6D6) : const Color(0xFF686868);
  Color get hint => dark ? const Color(0xFFD6D6D6) : const Color(0xFF7B7B7B);
  Color get main => dark ? const Color(0xFF457AED) : const Color(0xFF0E3A99);
  Color get pill => dark ? const Color(0xFF000F30) : const Color(0xFFF4F7FF);
  Color get navBar => dark ? const Color(0xFF000F30) : const Color(0xFFFFFFFF);
  Color get navInactive => const Color(0xFFB9B9B9);
  Color get indicator => dark ? const Color(0xFFB9B9B9) : const Color(0xFF2D2D2D);
  Color get statusFg => dark ? Colors.white : Colors.black;
  Color get chipFill => dark ? const Color(0xFF001440) : const Color(0xFFFFFFFF);
  Color get red => const Color(0xFFFF3232);
  Color get cardFill => dark ? const Color(0xFF000F30) : const Color(0xFFFFFFFF);
  Color get toggleOff => const Color(0xFFE9EAEB);
  Color get toggleOn => const Color(0xFF457AED);
  Color get detailTitle => dark ? Colors.white : Colors.black;
  Color get muted => const Color(0xFFB9B9B9);

  String get suffix => dark ? 'dark' : 'light';
  String asset(String base) => 'assets/evently/${base}_$suffix.png';
}

/// App-wide state: current brightness (theme) shared with every screen.
class AppScope extends InheritedWidget {
  final bool isDark;
  final ValueChanged<bool> setDark;
  final VoidCallback toggleTheme;

  const AppScope({
    super.key,
    required this.isDark,
    required this.setDark,
    required this.toggleTheme,
    required super.child,
  });

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => oldWidget.isDark != isDark;
}

const FontWeight w400 = FontWeight.w400;
const FontWeight w500 = FontWeight.w500;
const FontWeight w600 = FontWeight.w600;
const FontWeight w700 = FontWeight.w700;

/// Poppins text style. [height] is a multiplier of the font size
/// (leave null for Figma's 100% line-height, which equals 1.5em line box
/// with the font's 0.1em line gap split evenly above and below the glyphs).
TextStyle pp(
  double size,
  FontWeight weight,
  Color color, {
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily: 'Poppins',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height ?? 1.5,
    letterSpacing: letterSpacing ?? 0,
    decoration: decoration,
    decorationColor: decorationColor ?? color,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

/// Text shorthand.
Widget T(
  String text, {
  required double size,
  required FontWeight weight,
  required Color color,
  double? height,
  TextAlign? align,
  TextDecoration? decoration,
  int? maxLines,
  bool softWrap = true,
  double? letterSpacing,
}) {
  return Text(
    text,
    textAlign: align,
    maxLines: maxLines,
    softWrap: softWrap,
    overflow: maxLines != null ? TextOverflow.clip : null,
    style: pp(size, weight, color,
        height: height, decoration: decoration, letterSpacing: letterSpacing),
  );
}

/// Monochrome icon exported from Figma, tinted with [color].
/// The exported PNG is square (128x128) so it is always drawn in a square box.
Widget ic(String name, {double size = 24, required Color color}) {
  return Image.asset(
    'assets/evently/icons/$name.png',
    width: size,
    height: size,
    fit: BoxFit.fill,
    color: color,
    colorBlendMode: BlendMode.srcIn,
    filterQuality: FilterQuality.high,
  );
}

/// Positioned image filling an exact design rectangle.
Widget posImg(
  String path,
  double x,
  double y,
  double w,
  double h, {
  BoxFit fit = BoxFit.fill,
}) {
  return Positioned(
    left: x,
    top: y,
    width: w,
    height: h,
    child: Image.asset(path, width: w, height: h, fit: fit),
  );
}

/// Fixed 375-wide design canvas scaled to fit any screen (letterboxed with the
/// screen background colour). Coordinates inside are the exact Figma values.
class DesignCanvas extends StatelessWidget {
  final double height;
  final Widget child;

  const DesignCanvas({super.key, this.height = 812, required this.child});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return ColoredBox(
      color: pal.bg,
      child: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: 375,
            height: height,
            child: Material(color: pal.bg, child: child),
          ),
        ),
      ),
    );
  }
}

/// iOS style status bar (time + signal / wifi / battery) drawn in the canvas.
class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    final fg = pal.statusFg;
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              left: 35,
              top: 15.5,
              child: Text(
                '9:41',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontVariations: const [FontVariation('wght', 500)],
                  height: 17 / 14,
                  leadingDistribution: TextLeadingDistribution.even,
                  letterSpacing: 0,
                  color: fg,
                ),
              ),
            ),
            // Cellular 18x10 @(280,19) -> square 18 box centred on (289,24)
            Positioned(
                left: 280,
                top: 15,
                width: 18,
                height: 18,
                child: ic('ic_cellular', size: 18, color: fg)),
            // Wifi 16x11.62 @(306.5,18.19) -> square 16 box centred on (314.5,24)
            Positioned(
                left: 306.5,
                top: 16,
                width: 16,
                height: 16,
                child: ic('ic_wifi', size: 16, color: fg)),
            // Battery 24x12 @(331,18) -> square 24 box centred on (343,24)
            Positioned(
                left: 331,
                top: 12,
                width: 24,
                height: 24,
                child: ic('ic_battery', size: 24, color: fg)),
          ],
        ),
      ),
    );
  }
}

/// iPhone home indicator bar.
class HomeIndicator extends StatelessWidget {
  final double top;
  const HomeIndicator({super.key, this.top = 801});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: 120.5,
      top: top,
      width: 134,
      height: 4,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: pal.indicator,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}

/// 343x48 primary button.
class MainButton extends StatelessWidget {
  final String label;
  final double x;
  final double y;
  final VoidCallback? onTap;

  const MainButton({
    super.key,
    required this.label,
    this.x = 16,
    required this.y,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: x,
      top: y,
      width: 343,
      height: 48,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: pal.main,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: pp(20, w500, Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

/// 32x32 back button used in headers.
class BackBtn extends StatelessWidget {
  final VoidCallback? onTap;
  const BackBtn({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: 16,
      top: 64,
      width: 32,
      height: 32,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap ?? () => Navigator.of(context).maybePop(),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: pal.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: pal.stroke, width: 1),
          ),
          child: Center(
            child: ic('ic_back', size: 24, color: pal.dark ? Colors.white : pal.main),
          ),
        ),
      ),
    );
  }
}

/// 63x32 "Skip" chip used in onboarding headers.
class SkipBtn extends StatelessWidget {
  final VoidCallback? onTap;
  const SkipBtn({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: 296,
      top: 64,
      width: 63,
      height: 32,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: pal.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: pal.stroke, width: 1),
          ),
          child: Center(
            child: Text('Skip', style: pp(14, w600, pal.dark ? Colors.white : pal.main)),
          ),
        ),
      ),
    );
  }
}

/// "Or" separator with a 146px line on each side.
class OrDivider extends StatelessWidget {
  final double y;
  const OrDivider({super.key, required this.y});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              left: 17,
              top: y + 7.5,
              width: 146,
              height: 1,
              child: ColoredBox(color: pal.stroke),
            ),
            Positioned(
              left: 214,
              top: y + 7.5,
              width: 146,
              height: 1,
              child: ColoredBox(color: pal.stroke),
            ),
            Positioned(
              left: 179,
              top: y,
              child: Text('Or', style: pp(16, w500, pal.main, height: 1.0)),
            ),
          ],
        ),
      ),
    );
  }
}

/// 343x48 outlined button with the Google "G".
class GoogleButton extends StatelessWidget {
  final double x;
  final double y;
  final String label;
  final double gOffset;
  final Color fill;
  final VoidCallback? onTap;

  const GoogleButton({
    super.key,
    required this.x,
    required this.y,
    required this.label,
    required this.gOffset,
    required this.fill,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: x,
      top: y,
      width: 343,
      height: 48,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: pal.stroke, width: 1),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: gOffset),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/evently/google_g.png',
                      width: 24, height: 24, fit: BoxFit.fill),
                  const SizedBox(width: 16),
                  Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: pp(18, w500, pal.main),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 343x48 auth input (icon on the left, optional password toggle).
class AuthInput extends StatefulWidget {
  final double x;
  final double y;
  final String hint;
  final String icon;
  final bool password;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const AuthInput({
    super.key,
    required this.x,
    required this.y,
    required this.hint,
    required this.icon,
    this.password = false,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<AuthInput> createState() => _AuthInputState();
}

class _AuthInputState extends State<AuthInput> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned(
      left: widget.x,
      top: widget.y,
      width: 343,
      height: 48,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: pal.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: pal.stroke, width: 1),
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 12,
            width: 24,
            height: 24,
            child: ic(widget.icon, size: 24, color: pal.muted),
          ),
          Positioned(
            left: 48,
            top: 13.5,
            width: widget.password ? 247 : 279,
            child: TextField(
              controller: widget.controller,
              obscureText: widget.password && _obscure,
              keyboardType: widget.password
                  ? TextInputType.visiblePassword
                  : widget.keyboardType,
              cursorColor: pal.main,
              cursorWidth: 1.5,
              style: pp(14, w400, pal.text),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: widget.hint,
                hintStyle: pp(14, w400, pal.subText),
              ),
            ),
          ),
          if (widget.password)
            Positioned(
              left: 299,
              top: 8,
              width: 32,
              height: 32,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _obscure = !_obscure),
                child: Center(
                  child: ic('ic_eye_off', size: 24, color: pal.muted),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// White rounded option row used on the profile screen / category chip text.
class PillDecoration {
  static BoxDecoration deco(Pal pal, {double radius = 16}) {
    return BoxDecoration(
      color: pal.surface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: pal.stroke, width: 1),
    );
  }
}
