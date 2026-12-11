import 'package:evently/core/state/app_state.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/pages/auth/login_page.dart';
import 'package:evently/pages/auth/register_page.dart';
import 'package:evently/pages/events/event_details_page.dart';
import 'package:evently/pages/events/event_edit_page.dart';
import 'package:evently/pages/onboarding/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The design was drawn at 375 x 812. These tests render every page at the
/// three phone sizes the brief asks for and fail on any overflow, so a
/// regression in the layout is caught without opening a browser.
void main() {
  const sizes = <Size>[Size(390, 844), Size(360, 640), Size(430, 932)];

  Future<void> pumpPage(WidgetTester tester, Widget page, Size size) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final state = AppState();
    await tester.pumpWidget(
      AppScope(
        notifier: state,
        child: MaterialApp(theme: AppTheme.dark, home: page),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
  }

  for (final size in sizes) {
    final label = '${size.width.toInt()}x${size.height.toInt()}';

    testWidgets('onboarding fits $label', (tester) async {
      await pumpPage(tester, const OnboardingPage(), size);
      expect(tester.takeException(), isNull);
    });

    testWidgets('login fits $label', (tester) async {
      await pumpPage(tester, const LoginPage(), size);
      expect(tester.takeException(), isNull);
    });

    testWidgets('register fits $label', (tester) async {
      await pumpPage(tester, const RegisterPage(), size);
      expect(tester.takeException(), isNull);
    });

    testWidgets('event edit fits $label', (tester) async {
      final event = AppState().events.first;
      await pumpPage(tester, EventEditPage(event: event), size);
      expect(tester.takeException(), isNull);
    });

    testWidgets('event details fits $label', (tester) async {
      final event = AppState().events.first;
      await pumpPage(tester, EventDetailsPage(event: event), size);
      expect(tester.takeException(), isNull);
    });
  }
}
