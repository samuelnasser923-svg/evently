import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/header_icon_button.dart';
import '../../core/widgets/primary_button.dart';
import '../auth/login_page.dart';
import 'widgets/onboarding_slide.dart';
import 'widgets/preference_selectors.dart';

/// Four onboarding slides, as drawn in the Figma file: slide 1 carries the
/// language and theme selectors, slides 2-4 the pager dots and "Skip".
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String routeName = '/onboarding';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _index = 0;

  static const List<_SlideData> _slides = <_SlideData>[
    _SlideData(
      art: 'assets/images/onb1_art.png',
      titleKey: 'onbTitle1',
      bodyKey: 'onbBody1',
      actionKey: 'letsStart',
    ),
    _SlideData(
      art: 'assets/images/onb2_art.png',
      titleKey: 'onbTitle2',
      bodyKey: 'onbBody2',
      actionKey: 'next',
    ),
    _SlideData(
      art: 'assets/images/onb3_art.png',
      titleKey: 'onbTitle3',
      bodyKey: 'onbBody3',
      actionKey: 'next',
    ),
    _SlideData(
      art: 'assets/images/onb4_art.png',
      titleKey: 'onbTitle4',
      bodyKey: 'onbBody4',
      actionKey: 'getStarted',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_index == _slides.length - 1) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _previous() {
    if (_index == 0) return;
    _controller.previousPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _finish() {
    Navigator.of(context).pushReplacementNamed(LoginPage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final strings = state.strings;
    final slide = _slides[_index];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppMetrics.headerTopGap),
            SizedBox(
              height: AppMetrics.headerButtonSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Center(child: BrandLogo()),
                  if (_index >= 2)
                    PositionedDirectional(
                      start: AppMetrics.pagePadding,
                      child: HeaderIconButton(
                        icon: Icons.chevron_left,
                        tooltip: 'Back',
                        onPressed: _previous,
                      ),
                    ),
                  if (_index >= 1)
                    PositionedDirectional(
                      end: AppMetrics.pagePadding,
                      child: SkipPill(
                        label: strings['skip'],
                        onPressed: _finish,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (value) => setState(() => _index = value),
                itemBuilder: (context, i) {
                  final data = _slides[i];
                  return OnboardingSlide(
                    artAsset: data.art,
                    title: strings[data.titleKey],
                    body: strings[data.bodyKey],
                    dotIndex: i == 0 ? null : i,
                    extra: i == 0
                        ? PreferenceSelectors(
                            languageLabel: strings['language'],
                            themeLabel: strings['theme'],
                            englishLabel: strings['english'],
                            arabicLabel: strings['arabic'],
                            languageCode: state.languageCode,
                            onLanguageChanged: state.setLanguage,
                            isDark: state.isDark,
                            onThemeChanged: state.setDark,
                          )
                        : null,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppMetrics.pagePadding,
              ),
              child: PrimaryButton(
                label: strings[slide.actionKey],
                onPressed: _next,
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.art,
    required this.titleKey,
    required this.bodyKey,
    required this.actionKey,
  });

  final String art;
  final String titleKey;
  final String bodyKey;
  final String actionKey;
}
