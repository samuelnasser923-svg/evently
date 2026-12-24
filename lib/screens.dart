import 'dart:async';

import 'package:flutter/material.dart';

import 'core.dart';

// ---------------------------------------------------------------------------
// Navigation helpers
// ---------------------------------------------------------------------------

MaterialPageRoute<T> _route<T>(Widget page) =>
    MaterialPageRoute<T>(builder: (_) => page);

void _openHome(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(_route(const MainTabs()), (_) => false);
}

void _openLogin(BuildContext context) {
  Navigator.of(context)
      .pushAndRemoveUntil(_route(const LoginScreen()), (_) => false);
}

void _push(BuildContext context, Widget page) {
  Navigator.of(context).push(_route(page));
}

// ---------------------------------------------------------------------------
// Shared strings / data
// ---------------------------------------------------------------------------

const String _lorem =
    'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.';

// ---------------------------------------------------------------------------
// Splash
// ---------------------------------------------------------------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2400), _goNext);
  }

  void _goNext() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _timer?.cancel();
    Navigator.of(context)
        .pushReplacement(_route(const Onboarding1Screen()));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return DesignCanvas(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goNext,
        child: Stack(
          children: [
            if (pal.dark) ...[
              posImg('assets/evently/evently_dark.png', 33, 377, 309, 57),
              posImg('assets/evently/route_dark.png', 153, 690, 70, 26),
              Positioned(
                left: 81,
                top: 724,
                width: 214,
                child: T('Supervised by Mohamed Nabil',
                    size: 14,
                    weight: w400,
                    color: Colors.white,
                    align: TextAlign.right),
              ),
            ] else ...[
              posImg('assets/evently/evently_light.png', 33, 377, 309, 58),
              posImg('assets/evently/route_light.png', 152, 691, 70, 28),
              Positioned(
                left: 80,
                top: 727,
                width: 214,
                child: T('Supervised by Mohamed Nabil',
                    size: 14,
                    weight: w400,
                    color: const Color(0xFF1C1C1C),
                    align: TextAlign.right),
              ),
            ],
            const StatusBar(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Onboarding 1 : Personalize Your Experience
// ---------------------------------------------------------------------------

class Onboarding1Screen extends StatefulWidget {
  const Onboarding1Screen({super.key});

  @override
  State<Onboarding1Screen> createState() => _Onboarding1ScreenState();
}

class _Onboarding1ScreenState extends State<Onboarding1Screen> {
  bool _arabic = false;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final dark = app.isDark;
    final pal = Pal(dark);
    final langY = dark ? 631.0 : 632.0;
    final themeY = dark ? 679.0 : 680.0;

    return DesignCanvas(
      child: Stack(
        children: [
          posImg(pal.asset('onb1'), 16, dark ? 114 : 115, 343, 343),
          if (dark)
            posImg('assets/evently/evently_dark.png', 117, 64, 142, 26)
          else
            posImg('assets/evently/evently_light.png', 120, 64, 142, 27),
          Positioned(
            left: 16,
            top: dark ? 481 : 482,
            width: 343,
            child: T('Personalize Your Experience',
                size: 20, weight: w600, color: pal.text),
          ),
          Positioned(
            left: 16,
            top: dark ? 519 : 520,
            width: 343,
            child: T(
              'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
              size: 16,
              weight: w400,
              color: pal.subText,
              height: 1.5,
            ),
          ),
          // Language row
          Positioned(
            left: 16,
            top: langY + 2.5,
            child: T('Language', size: 18, weight: w500, color: pal.text),
          ),
          _langChip(
            pal: pal,
            x: 190,
            w: 83,
            y: langY,
            label: 'English',
            selected: !_arabic,
            onTap: () => setState(() => _arabic = false),
          ),
          _langChip(
            pal: pal,
            x: 281,
            w: 78,
            y: langY,
            label: 'Arabic',
            selected: _arabic,
            onTap: () => setState(() => _arabic = true),
          ),
          // Theme row
          Positioned(
            left: 16,
            top: themeY,
            child: T('Theme', size: 18, weight: w500, color: pal.text),
          ),
          _themeChip(
            pal: pal,
            x: 239,
            y: themeY,
            selected: !dark,
            icon: dark ? 'ic_sun_outline' : 'ic_sun_fill',
            iconColor: (!dark || pal.dark) ? Colors.white : pal.main,
            onTap: () => app.setDark(false),
          ),
          _themeChip(
            pal: pal,
            x: 303,
            y: themeY,
            selected: dark,
            icon: dark ? 'ic_moon_fill' : 'ic_moon_outline',
            iconColor: dark ? Colors.white : pal.main,
            onTap: () => app.setDark(true),
          ),
          MainButton(
            label: 'Let’s start',
            y: dark ? 735 : 736,
            onTap: () => _push(context, const Onboarding2Screen()),
          ),
          const StatusBar(),
        ],
      ),
    );
  }

  Widget _langChip({
    required Pal pal,
    required double x,
    required double w,
    required double y,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: x,
      top: y,
      width: w,
      height: 32,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? pal.main : pal.chipFill,
            borderRadius: BorderRadius.circular(8),
            border: selected
                ? null
                : Border.all(
                    color: pal.stroke.withValues(alpha: 0.5), width: 1),
          ),
          child: Center(
            child: T(
              label,
              size: 14,
              weight: selected ? w600 : w400,
              color: selected
                  ? Colors.white
                  : (pal.dark ? Colors.white : const Color(0xFF0E3A99)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _themeChip({
    required Pal pal,
    required double x,
    required double y,
    required bool selected,
    required String icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: x,
      top: y,
      width: 56,
      height: 32,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? pal.main : pal.chipFill,
            borderRadius: BorderRadius.circular(8),
            border: selected
                ? null
                : Border.all(
                    color: pal.stroke.withValues(alpha: 0.5), width: 1),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 16,
                top: 4,
                width: 24,
                height: 24,
                child: ic(icon, size: 24, color: iconColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Onboarding 2 / 3 / 4
// ---------------------------------------------------------------------------

Widget _onbLayout(
  BuildContext context, {
  required String asset,
  required String title,
  required String body,
  required double bodyY,
  required String buttonLabel,
  required double buttonY,
  required VoidCallback onNext,
  bool withSkip = false,
  bool withBack = false,
  double lightLogoX = 116,
  VoidCallback? onBack,
  VoidCallback? onSkip,
}) {
  final pal = Pal(AppScope.of(context).isDark);
  final dark = pal.dark;
  return DesignCanvas(
    child: Stack(
      children: [
        posImg(pal.asset(asset), 16, 120, 343, 359),
        posImg(
          pal.asset('evently'),
          dark ? 116 : lightLogoX,
          dark ? 67 : 66.5,
          142,
          dark ? 26 : 27,
        ),
        if (withBack) BackBtn(onTap: onBack),
        if (withSkip) SkipBtn(onTap: onSkip),
        Positioned(
          left: 16,
          top: 495,
          width: 343,
          child: T(title, size: 20, weight: w600, color: pal.text),
        ),
        Positioned(
          left: 16,
          top: bodyY,
          width: 343,
          child: T(body, size: 16, weight: w400, color: pal.subText, height: 1.5),
        ),
        MainButton(label: buttonLabel, y: buttonY, onTap: onNext),
        const StatusBar(),
      ],
    ),
  );
}

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _onbLayout(
      context,
      asset: 'onb2',
      title: 'Find Events That Inspire You',
      body:
          'Dive into a world of events crafted to fit your unique interests. Whether you\'re into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',
      bodyY: 533,
      buttonLabel: 'Next',
      buttonY: 741,
      withSkip: true,
      lightLogoX: 116,
      onSkip: () => _openLogin(context),
      onNext: () => _push(context, const Onboarding3Screen()),
    );
  }
}

class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _onbLayout(
      context,
      asset: 'onb3',
      title: 'Effortless Event Planning',
      body:
          'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.',
      bodyY: 533,
      buttonLabel: 'Next',
      buttonY: 741,
      withSkip: true,
      withBack: true,
      lightLogoX: 116,
      onBack: () => Navigator.of(context).maybePop(),
      onSkip: () => _openLogin(context),
      onNext: () => _push(context, const Onboarding4Screen()),
    );
  }
}

class Onboarding4Screen extends StatelessWidget {
  const Onboarding4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _onbLayout(
      context,
      asset: 'onb4',
      title: 'Connect with Friends & Share Moments',
      body:
          'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
      bodyY: 563,
      buttonLabel: 'Get started',
      buttonY: 747,
      withBack: true,
      lightLogoX: 117,
      onBack: () => Navigator.of(context).maybePop(),
      onNext: () => _openLogin(context),
    );
  }
}

// ---------------------------------------------------------------------------
// Login
// ---------------------------------------------------------------------------

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);
    final gx = dark ? 16.0 : 17.0;
    final dy = dark ? -1.0 : 0.0;
    final greyText = dark ? const Color(0xFFD6D6D6) : const Color(0xFF686868);

    return DesignCanvas(
      child: Stack(
        children: [
          posImg(pal.asset('evently'), 116, 64, 142, dark ? 26 : 27),
          Positioned(
            left: gx,
            top: 139 + dy,
            width: 343,
            child: T(
              'Login to your account',
              size: 24,
              weight: w600,
              height: 1.0,
              color: dark ? Colors.white : const Color(0xFF0E3A99),
            ),
          ),
          AuthInput(
            x: gx,
            y: 187 + dy,
            hint: 'Enter your email',
            icon: 'ic_sms',
            controller: _email,
            keyboardType: TextInputType.emailAddress,
          ),
          AuthInput(
            x: gx,
            y: 251 + dy,
            hint: 'Enter your password',
            icon: 'ic_lock',
            password: true,
            controller: _password,
          ),
          Positioned(
            left: gx,
            top: 307 + dy,
            width: 343,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _push(context, const ForgotPasswordScreen()),
              child: T(
                'Forget Password?',
                size: 14,
                weight: w600,
                color: pal.main,
                align: TextAlign.right,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          MainButton(
            label: 'Login',
            x: gx,
            y: 375 + dy,
            onTap: () => _openHome(context),
          ),
          OrDivider(y: 524 + dy),
          GoogleButton(
            x: 17,
            y: 564 + dy,
            label: 'Login with Google',
            gOffset: 71,
            fill: dark ? const Color(0xFF001440) : Colors.white,
            onTap: () => _openHome(context),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 471 + dy,
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _push(context, const RegisterScreen()),
                child: Text.rich(
                  TextSpan(
                    style: pp(14, w600, greyText),
                    children: [
                      const TextSpan(text: 'Don’t have an account ? '),
                      TextSpan(
                        text: 'Signup',
                        style: TextStyle(
                          color: pal.main,
                          decoration: TextDecoration.underline,
                          decorationColor: pal.main,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Register
// ---------------------------------------------------------------------------

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _backToLogin() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      nav.pushReplacement(_route(const LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);
    final gx = dark ? 16.0 : 17.0;
    final greyText = dark ? const Color(0xFFD6D6D6) : const Color(0xFF686868);

    return DesignCanvas(
      child: Stack(
        children: [
          posImg(pal.asset('evently'), 116, 64, 142, dark ? 26 : 27),
          Positioned(
            left: gx,
            top: 138,
            width: 343,
            child: T(
              'Create your account',
              size: 24,
              weight: w600,
              height: 1.0,
              color: dark ? Colors.white : const Color(0xFF0E3A99),
            ),
          ),
          AuthInput(
            x: gx,
            y: 186,
            hint: 'Enter your name',
            icon: 'ic_user',
            controller: _name,
          ),
          AuthInput(
            x: gx,
            y: 250,
            hint: 'Enter your email',
            icon: 'ic_sms',
            controller: _email,
            keyboardType: TextInputType.emailAddress,
          ),
          AuthInput(
            x: gx,
            y: 314,
            hint: 'Enter your password',
            icon: 'ic_lock',
            password: true,
            controller: _password,
          ),
          AuthInput(
            x: gx,
            y: 378,
            hint: 'Confirm your password',
            icon: 'ic_lock',
            password: true,
            controller: _confirm,
          ),
          MainButton(
            label: 'Sign up',
            x: gx,
            y: dark ? 474 : 478,
            onTap: () => _openHome(context),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: dark ? 554 : 550,
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _backToLogin,
                child: Text.rich(
                  TextSpan(
                    style: pp(14, w600, greyText),
                    children: [
                      const TextSpan(text: 'Already have an account? '),
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(
                          color: pal.main,
                          decoration: TextDecoration.underline,
                          decorationColor: pal.main,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          OrDivider(y: dark ? 607 : 603),
          GoogleButton(
            x: 17,
            y: dark ? 647 : 643,
            label: 'Sign up with Google',
            gOffset: 61,
            fill: dark ? const Color(0xFF000F30) : Colors.white,
            onTap: () => _openHome(context),
          ),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Forgot password
// ---------------------------------------------------------------------------

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return DesignCanvas(
      child: Stack(
        children: [
          const BackBtn(),
          Positioned(
            left: 0,
            right: 0,
            top: 65.6,
            child: Center(
              child: T('Forget Password',
                  size: 18, weight: w500, color: pal.text),
            ),
          ),
          posImg(pal.asset('forgot'), 16, 128, 343, 343),
          MainButton(
            label: 'Reset password',
            y: 511,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Category chip (Home + Add/Edit event)
// ---------------------------------------------------------------------------

Widget _chipBox(
  Pal pal, {
  required String label,
  required String icon,
  required bool selected,
  GestureCallback? onTap,
}) {
  final Widget box = DecoratedBox(
    decoration: BoxDecoration(
      color: selected ? pal.main : pal.chipFill,
      borderRadius: BorderRadius.circular(16),
      border: selected ? null : Border.all(color: pal.stroke, width: 1),
    ),
    child: Stack(
      children: [
        Positioned(
          left: 16,
          top: 8,
          width: 24,
          height: 24,
          child: ic(icon, size: 24, color: selected ? Colors.white : pal.main),
        ),
        Positioned(
          left: 48,
          top: 12,
          child: T(
            label,
            size: 16,
            weight: w500,
            color: selected ? Colors.white : pal.text,
            height: 1.0,
            maxLines: 1,
            softWrap: false,
          ),
        ),
      ],
    ),
  );
  if (onTap == null) return box;
  return GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: box,
  );
}

typedef GestureCallback = void Function();

Widget _chipAt(
  Pal pal, {
  required double x,
  required double y,
  required double w,
  required String label,
  required String icon,
  required bool selected,
  VoidCallback? onTap,
}) {
  return Positioned(
    left: x,
    top: y,
    width: w,
    height: 40,
    child: _chipBox(pal,
        label: label, icon: icon, selected: selected, onTap: onTap),
  );
}

// ---------------------------------------------------------------------------
// Event card
// ---------------------------------------------------------------------------

class _EventData {
  final String banner;
  final String date;
  final double dateW;
  final String caption;
  final bool twoLine;
  final bool heartFill;
  final double dateTop;

  const _EventData({
    required this.banner,
    required this.date,
    required this.dateW,
    required this.caption,
    required this.twoLine,
    required this.heartFill,
    this.dateTop = 8.0,
  });
}

_EventCard _eventCard(
  Pal pal, {
  required double left,
  required double top,
  required double width,
  required _EventData data,
  VoidCallback? onTap,
}) {
  final capH = data.twoLine ? 58.0 : 40.0;
  final capTop = 193.0 - 8.0 - capH;
  return _EventCard(
    pal: pal,
    left: left,
    top: top,
    width: width,
    data: data,
    capH: capH,
    capTop: capTop,
    onTap: onTap,
  );
}

class _EventCard extends StatelessWidget {
  final Pal pal;
  final double left;
  final double top;
  final double width;
  final _EventData data;
  final double capH;
  final double capTop;
  final VoidCallback? onTap;

  const _EventCard({
    required this.pal,
    required this.left,
    required this.top,
    required this.width,
    required this.data,
    required this.capH,
    required this.capTop,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: 193,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: pal.dark ? pal.bg : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: pal.stroke, width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  width: 343,
                  height: 193,
                  child: Image.asset(
                    pal.asset('banner_${data.banner}'),
                    width: 343,
                    height: 193,
                    fit: BoxFit.fill,
                  ),
                ),
                // Date pill
                Positioned(
                  left: 8,
                  top: data.dateTop,
                  width: data.dateW,
                  height: 40,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: pal.pill,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: pal.stroke, width: 1),
                    ),
                    child: Center(
                      child: T(data.date,
                          size: 16, weight: w600, color: pal.main),
                    ),
                  ),
                ),
                // Caption pill
                Positioned(
                  left: 8,
                  top: capTop,
                  width: 327,
                  height: capH,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: pal.pill,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: pal.stroke, width: 1),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 8,
                          top: data.twoLine ? 8 : 9.5,
                          width: 279,
                          child: T(
                            data.caption,
                            size: 14,
                            weight: w500,
                            color: pal.text,
                            maxLines: 2,
                          ),
                        ),
                        Positioned(
                          left: 295,
                          top: (capH - 24) / 2,
                          width: 24,
                          height: 24,
                          child: ic(
                            data.heartFill
                                ? 'ic_heart_fill'
                                : 'ic_heart_outline',
                            size: 24,
                            color: pal.main,
                          ),
                        ),
                      ],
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

// ---------------------------------------------------------------------------
// Main tabs (Home / Favourite / Profile + bottom nav + FAB)
// ---------------------------------------------------------------------------

class MainTabs extends StatefulWidget {
  final int initialTab;
  const MainTabs({super.key, this.initialTab = 0});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      child: Stack(
        children: [
          Positioned.fill(
            child: _tab == 0
                ? const HomeBody()
                : _tab == 1
                    ? const FavouriteBody()
                    : const ProfileBody(),
          ),
          BottomNav(
            active: _tab,
            onSelect: (i) => setState(() => _tab = i),
            onAdd: () => _push(context, const AddEventScreen()),
          ),
          const StatusBar(),
        ],
      ),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final dark = app.isDark;
    final pal = Pal(dark);
    final left = dark ? 15.0 : 16.0;
    final width = dark ? 344.0 : 343.0;

    final events = <_EventData>[
      const _EventData(
        banner: 'birthday',
        date: '21 Jan',
        dateW: 66,
        caption: 'This is a Birthday Party',
        twoLine: false,
        heartFill: true,
      ),
      const _EventData(
        banner: 'meeting',
        date: '22 Jan',
        dateW: 69,
        caption: 'Meeting for Updating The Development Method',
        twoLine: true,
        heartFill: false,
      ),
      const _EventData(
        banner: 'exhibition',
        date: '23 Jan',
        dateW: 70,
        caption: 'Discover unique exhibitions and talents',
        twoLine: false,
        heartFill: true,
        dateTop: 11,
      ),
    ];

    return Stack(
      children: [
        Positioned(
          left: 16,
          top: 72,
          child: T('Welcome Back ✨', size: 14, weight: w400, color: pal.subText),
        ),
        Positioned(
          left: 16,
          top: 97,
          child: T('John Safwat', size: 20, weight: w500, color: pal.text),
        ),
        // Theme toggle icon
        Positioned(
          left: 289,
          top: 72,
          width: 32,
          height: 32,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: app.toggleTheme,
            child: Center(
              child: ic(dark ? 'ic_moon_outline' : 'ic_sun_outline',
                  size: 24, color: pal.main),
            ),
          ),
        ),
        // Language pill (EN)
        Positioned(
          left: 325,
          top: 72,
          width: 34,
          height: 32,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: pal.main,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: T('EN', size: 14, weight: w600, color: Colors.white),
            ),
          ),
        ),
        // Categories row (clipped at screen edge like the design)
        Positioned(
          left: 0,
          right: 0,
          top: 151,
          height: 40,
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                    SizedBox(
                      width: 84,
                      height: 40,
                      child: _chipBox(pal,
                          label: 'All', icon: 'ic_grid', selected: true),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 107,
                      height: 40,
                      child: _chipBox(pal,
                          label: 'Sport', icon: 'ic_bike', selected: false),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 132,
                      height: 40,
                      child: _chipBox(pal,
                          label: 'Birthday', icon: 'ic_cake', selected: false),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 107,
                      height: 40,
                      child: _chipBox(pal,
                          label: 'Sport', icon: 'ic_bike', selected: false),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Cards
        for (var i = 0; i < events.length; i++)
          Positioned.fill(
            child: Stack(
              children: [
                _eventCard(
                  pal,
                  left: left,
                  top: [215.0, 424.0, 633.0][i],
                  width: width,
                  data: events[i],
                  onTap: () => _push(context, const DetailsScreen()),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class FavouriteBody extends StatelessWidget {
  const FavouriteBody({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);

    final events = <_EventData>[
      const _EventData(
        banner: 'birthday',
        date: '21 Jan',
        dateW: 66,
        caption: 'This is a Birthday Party',
        twoLine: false,
        heartFill: true,
      ),
      _EventData(
        banner: 'meeting',
        date: '22 Jan',
        dateW: 69,
        caption: 'Meeting for Updating The Development Method',
        twoLine: true,
        heartFill: dark,
      ),
      const _EventData(
        banner: 'exhibition',
        date: '23 Jan',
        dateW: 70,
        caption: 'Discover unique exhibitions and talents',
        twoLine: false,
        heartFill: true,
        dateTop: 11,
      ),
    ];

    return Stack(
      children: [
        // Search bar
        Positioned(
          left: 16,
          top: 64,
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
                top: 13.5,
                width: 279,
                child: TextField(
                  cursorColor: pal.main,
                  cursorWidth: 1.5,
                  style: pp(14, w400, pal.text),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    hintText: 'Search for event',
                    hintStyle: pp(14, w400, pal.subText),
                  ),
                ),
              ),
              Positioned(
                left: 303,
                top: 12,
                width: 24,
                height: 24,
                child: ic('ic_search', size: 24, color: pal.main),
              ),
            ],
          ),
        ),
        for (var i = 0; i < events.length; i++)
          Positioned.fill(
            child: Stack(
              children: [
                _eventCard(
                  pal,
                  left: 15,
                  top: [128.0, 337.0, 546.0][i],
                  width: 344,
                  data: events[i],
                  onTap: () => _push(context, const DetailsScreen()),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final dark = app.isDark;
    final pal = Pal(dark);

    return Stack(
      children: [
        Positioned(
          left: 135.5,
          top: 80,
          width: 104,
          height: 104,
          child: ClipOval(
            child: Image.asset(
              'assets/evently/avatar.png',
              width: 104,
              height: 104,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          left: 77,
          top: 200,
          width: 221,
          child: T('John Safwat',
              size: 20, weight: w600, color: pal.text, align: TextAlign.center),
        ),
        Positioned(
          left: 77,
          top: 234,
          width: 221,
          child: T('johnsafwat.route@gmail.com',
              size: 14,
              weight: w400,
              color: pal.subText,
              align: TextAlign.center),
        ),
        // Dark mode row
        Positioned(
          left: 16,
          top: 287,
          width: 343,
          height: 48,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: app.toggleTheme,
            child: DecoratedBox(
              decoration: PillDecoration.deco(pal),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 16,
                    child: T('Dark mode', size: 16, weight: w500, color: pal.text, height: 1.0),
                  ),
                  Positioned(
                    left: 291,
                    top: 14,
                    width: 36,
                    height: 20,
                    child: _Toggle(on: dark, pal: pal),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Language row
        Positioned(
          left: 16,
          top: 351,
          width: 343,
          height: 48,
          child: DecoratedBox(
            decoration: PillDecoration.deco(pal),
            child: Stack(
              children: [
                Positioned(
                  left: 16,
                  top: 16,
                  child: T('Language', size: 16, weight: w500, color: pal.text, height: 1.0),
                ),
                Positioned(
                  left: 303,
                  top: 12,
                  width: 24,
                  height: 24,
                  child: ic('ic_chevron_right', size: 24, color: pal.main),
                ),
              ],
            ),
          ),
        ),
        // Logout row
        Positioned(
          left: 16,
          top: 415,
          width: 343,
          height: 48,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _openLogin(context),
            child: DecoratedBox(
              decoration: PillDecoration.deco(pal),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 16,
                    child: T('Logout', size: 16, weight: w500, color: pal.text, height: 1.0),
                  ),
                  Positioned(
                    left: 303,
                    top: 12,
                    width: 24,
                    height: 24,
                    child: ic('ic_logout', size: 24, color: pal.red),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Toggle extends StatelessWidget {
  final bool on;
  final Pal pal;
  const _Toggle({required this.on, required this.pal});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: on ? pal.toggleOn : pal.toggleOff,
        borderRadius: BorderRadius.circular(10),
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        alignment: on ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x0F0A0D12),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom navigation + FAB
// ---------------------------------------------------------------------------

class BottomNav extends StatelessWidget {
  final int active;
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;

  const BottomNav({
    super.key,
    required this.active,
    required this.onSelect,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final pal = Pal(AppScope.of(context).isDark);
    return Positioned.fill(
      child: Stack(
        children: [
          // Nav bar surface
          Positioned(
            left: 0,
            top: 733,
            width: 375,
            height: 56,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: pal.navBar,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 789,
            width: 375,
            height: 23,
            child: ColoredBox(color: pal.navBar),
          ),
          const HomeIndicator(),
          _item(
            pal,
            index: 0,
            left: 48,
            label: 'Home',
            activeIcon: 'ic_home_fill',
            inactiveIcon: 'ic_home_outline',
            iconRelTop: 1,
            labelRelTop: 29,
          ),
          _item(
            pal,
            index: 1,
            left: 163.5,
            label: 'Favorite',
            activeIcon: 'ic_heart_fill',
            inactiveIcon: 'ic_heart_outline',
            iconRelTop: 1,
            labelRelTop: 29,
          ),
          _item(
            pal,
            index: 2,
            left: 279,
            label: 'profile',
            activeIcon: 'ic_user_fill',
            inactiveIcon: 'ic_user_outline',
            iconRelTop: 2,
            labelRelTop: 30,
          ),
          // FAB
          Positioned(
            left: 311,
            top: 669,
            width: 48,
            height: 48,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onAdd,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: pal.main,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x8F0E3A99),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: ic('ic_add', size: 24, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    Pal pal, {
    required int index,
    required double left,
    required String label,
    required String activeIcon,
    required String inactiveIcon,
    required double iconRelTop,
    required double labelRelTop,
  }) {
    final selected = active == index;
    final color = selected ? pal.main : pal.navInactive;
    return Positioned(
      left: left,
      top: 737,
      width: 48,
      height: 48,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelect(index),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 12,
              top: iconRelTop,
              width: 24,
              height: 24,
              child: ic(selected ? activeIcon : inactiveIcon,
                  size: 24, color: color),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: labelRelTop,
              child: Center(
                child: T(label, size: 12, weight: w400, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Details
// ---------------------------------------------------------------------------

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);
    final bannerRadius = dark ? 24.0 : 16.0;

    return DesignCanvas(
      child: Stack(
        children: [
          posImg(pal.asset('banner_sport'), 16, 112, 343, 193),
          Positioned(
            left: 16,
            top: 112,
            width: 343,
            height: 193,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(bannerRadius),
                  border: Border.all(color: pal.stroke, width: 1),
                ),
              ),
            ),
          ),
          const BackBtn(),
          Positioned(
            left: 0,
            right: 0,
            top: 65.6,
            child: Center(
              child: T('Event details',
                  size: 18, weight: w500, color: pal.text),
            ),
          ),
          // Edit button
          Positioned(
            left: 287,
            top: 64,
            width: 32,
            height: 32,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _push(context, const EditEventScreen()),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: pal.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: pal.stroke, width: 1),
                ),
                child: Center(
                  child: ic('ic_edit', size: 24, color: pal.main),
                ),
              ),
            ),
          ),
          // Delete button
          Positioned(
            left: 327,
            top: 64,
            width: 32,
            height: 32,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).maybePop(),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: pal.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: pal.stroke, width: 1),
                ),
                child: Center(
                  child: ic('ic_delete', size: 24, color: pal.red),
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 321,
            width: 343,
            child: T('We’re going to play football',
                size: 18, weight: w500, color: pal.detailTitle),
          ),
          // Date & time card
          Positioned(
            left: 16,
            top: 364,
            width: 343,
            height: 76,
            child: DecoratedBox(
              decoration: PillDecoration.deco(pal),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 16,
                    width: 44,
                    height: 44,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: pal.dark ? const Color(0xFF001440) : const Color(0xFFF4F7FF),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: pal.stroke, width: 1),
                      ),
                      child: Center(
                        child: ic('ic_calendar', size: 24, color: pal.main),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 76,
                    top: 18,
                    child: T('21 January',
                        size: 16,
                        weight: w500,
                        height: 1.0,
                        color: dark ? pal.main : const Color(0xFF1C1C1C)),
                  ),
                  Positioned(
                    left: 76,
                    top: 42,
                    child: T('12:12 PM',
                        size: 16,
                        weight: w500,
                        height: 1.0,
                        color: dark
                            ? const Color(0xFFD6D6D6)
                            : const Color(0xFFB9B9B9)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 456,
            child: T('Description',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          Positioned(
            left: 16,
            top: 480,
            width: 343,
            height: 179,
            child: DecoratedBox(decoration: PillDecoration.deco(pal)),
          ),
          Positioned(
            left: 32,
            top: 496,
            width: 311,
            child: T(
              _lorem,
              size: 14,
              height: 1.5,
              weight: w400,
              color: dark ? const Color(0xFFD6D6D6) : const Color(0xFF1C1C1C),
            ),
          ),
          const HomeIndicator(),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Add event
// ---------------------------------------------------------------------------

class AddEventScreen extends StatefulWidget {
  final bool sport;
  const AddEventScreen({super.key, this.sport = false});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  late bool _sport = widget.sport;

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);
    final textColor = dark ? const Color(0xFFD6D6D6) : const Color(0xFF1C1C1C);

    return DesignCanvas(
      height: 855,
      child: Stack(
        children: [
          _banner(pal, _sport ? 'sport' : 'bookclub', 16, 112),
          const BackBtn(),
          Positioned(
            left: 0,
            right: 0,
            top: 65.6,
            child: Center(
              child: T('Add event', size: 18, weight: w500, color: pal.text),
            ),
          ),
          // Categories
          _chipAt(pal,
              x: 16,
              y: 321,
              w: 143,
              label: 'Book club',
              icon: 'ic_book',
              selected: !_sport,
              onTap: () => setState(() => _sport = false)),
          _chipAt(pal,
              x: 167,
              y: 321,
              w: 107,
              label: 'Sport',
              icon: 'ic_bike',
              selected: _sport,
              onTap: () => setState(() => _sport = true)),
          _chipAt(pal,
              x: 282,
              y: 321,
              w: 132,
              label: 'Birthday',
              icon: 'ic_cake',
              selected: false),
          _chipAt(pal,
              x: 422,
              y: 321,
              w: 107,
              label: 'Sport',
              icon: 'ic_bike',
              selected: false),
          // Title
          Positioned(
            left: 16,
            top: 377,
            child: T('Title', size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          _inputBox(pal, 16, 401, 343, 48),
          Positioned(
            left: 32,
            top: 414.5,
            width: 311,
            child: TextField(
              controller: _title,
              cursorColor: pal.main,
              cursorWidth: 1.5,
              style: pp(14, w400, textColor),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: 'Event Title',
                hintStyle: pp(14, w400, pal.hint),
              ),
            ),
          ),
          // Description
          Positioned(
            left: 16,
            top: 465,
            child: T('Description',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          _inputBox(pal, 16, 489, 343, 168),
          Positioned(
            left: 32,
            top: 505,
            width: 311,
            height: 152,
            child: TextField(
              controller: _desc,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              cursorColor: pal.main,
              cursorWidth: 1.5,
              style: pp(14, w400, textColor),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: 'Event Description....',
                hintStyle: pp(14, w400, pal.hint),
              ),
            ),
          ),
          // Date row
          Positioned(
            left: 16,
            top: 673,
            width: 24,
            height: 24,
            child: ic('ic_calendar', size: 24, color: pal.main),
          ),
          Positioned(
            left: 48,
            top: 677,
            child: T('Event Date',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          Positioned(
            right: 16,
            top: 674.5,
            child: T('Choose date',
                size: 14,
                weight: w400,
                color: pal.main,
                decoration: TextDecoration.underline),
          ),
          // Time row
          Positioned(
            left: 16,
            top: 713,
            width: 24,
            height: 24,
            child: ic('ic_clock', size: 24, color: pal.main),
          ),
          Positioned(
            left: 48,
            top: 717,
            child: T('Event Time',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          Positioned(
            right: 16,
            top: 714.5,
            child: T('Choose time',
                size: 14,
                weight: w400,
                color: pal.main,
                decoration: TextDecoration.underline),
          ),
          MainButton(
            label: 'Add event',
            y: 777,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          const HomeIndicator(top: 844),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Edit event
// ---------------------------------------------------------------------------

class EditEventScreen extends StatefulWidget {
  const EditEventScreen({super.key});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late final TextEditingController _title;
  late final TextEditingController _desc;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: 'Reading book club');
    _desc = TextEditingController(text: _lorem);
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppScope.of(context).isDark;
    final pal = Pal(dark);
    final textColor = dark ? const Color(0xFFD6D6D6) : const Color(0xFF1C1C1C);

    return DesignCanvas(
      height: 855,
      child: Stack(
        children: [
          _banner(pal, 'bookclub', 16, 112),
          const BackBtn(),
          Positioned(
            left: 0,
            right: 0,
            top: 65.6,
            child: Center(
              child: T('Edit event', size: 18, weight: w500, color: pal.text),
            ),
          ),
          _chipAt(pal,
              x: 16, y: 321, w: 143, label: 'Book club', icon: 'ic_book', selected: true),
          _chipAt(pal,
              x: 167, y: 321, w: 107, label: 'Sport', icon: 'ic_bike', selected: false),
          _chipAt(pal,
              x: 282, y: 321, w: 132, label: 'Birthday', icon: 'ic_cake', selected: false),
          _chipAt(pal,
              x: 422, y: 321, w: 107, label: 'Sport', icon: 'ic_bike', selected: false),
          Positioned(
            left: 16,
            top: 377,
            child: T('Title', size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          _inputBox(pal, 16, 401, 343, 48),
          Positioned(
            left: 32,
            top: 414.5,
            width: 311,
            child: TextField(
              controller: _title,
              cursorColor: pal.main,
              cursorWidth: 1.5,
              style: pp(14, w400, textColor),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 465,
            child: T('Description',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          _inputBox(pal, 16, 489, 343, 179),
          Positioned(
            left: 32,
            top: 505,
            width: 311,
            height: 147,
            child: TextField(
              controller: _desc,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              cursorColor: pal.main,
              cursorWidth: 1.5,
              style: pp(14, w400, textColor),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          // Date row
          Positioned(
            left: 16,
            top: 684,
            width: 24,
            height: 24,
            child: ic('ic_calendar', size: 24, color: pal.main),
          ),
          Positioned(
            left: 48,
            top: 688,
            child: T('Event Date',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          Positioned(
            right: 16,
            top: 685.5,
            child: T('Jan 30, 2026',
                size: 14,
                weight: w400,
                color: pal.main,
                decoration: TextDecoration.underline),
          ),
          // Time row
          Positioned(
            left: 16,
            top: 724,
            width: 24,
            height: 24,
            child: ic('ic_clock', size: 24, color: pal.main),
          ),
          Positioned(
            left: 48,
            top: 728,
            child: T('Event Time',
                size: 16, weight: w500, color: pal.text, height: 1.0),
          ),
          Positioned(
            right: 16,
            top: 725.5,
            child: T('11:22 PM',
                size: 14,
                weight: w400,
                color: pal.main,
                decoration: TextDecoration.underline),
          ),
          MainButton(
            label: 'Update event',
            y: 780,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          const HomeIndicator(top: 844),
          const StatusBar(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Small shared builders for event screens
// ---------------------------------------------------------------------------

Widget _banner(Pal pal, String name, double x, double y) {
  return Positioned(
    left: x,
    top: y,
    width: 343,
    height: 193,
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(pal.dark ? 24 : 16),
        border: Border.all(color: pal.stroke, width: 1),
        image: DecorationImage(
          image: AssetImage(pal.asset('banner_$name')),
          fit: BoxFit.fill,
        ),
      ),
    ),
  );
}

Widget _inputBox(Pal pal, double x, double y, double w, double h) {
  return Positioned(
    left: x,
    top: y,
    width: w,
    height: h,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: pal.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: pal.stroke, width: 1),
      ),
    ),
  );
}
