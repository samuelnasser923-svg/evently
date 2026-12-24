import 'dart:io';

import 'package:evently/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _loadFonts() async {
  Future<ByteData> bd(String path) async {
    final bytes = await File(path).readAsBytes();
    return ByteData.sublistView(bytes);
  }

  final poppins = FontLoader('Poppins')
    ..addFont(bd('assets/fonts/Poppins-Regular.ttf'))
    ..addFont(bd('assets/fonts/Poppins-Medium.ttf'))
    ..addFont(bd('assets/fonts/Poppins-SemiBold.ttf'))
    ..addFont(bd('assets/fonts/Poppins-Bold.ttf'));
  await poppins.load();
  final inter = FontLoader('Inter')..addFont(bd('assets/fonts/Inter.ttf'));
  await inter.load();
}

Finder _icon(String name) => find.byWidgetPredicate(
      (w) =>
          w is Image &&
          w.image is AssetImage &&
          (w.image as AssetImage).assetName.endsWith('/$name.png'),
    );

Finder _bannerAsset(String name) => find.byWidgetPredicate((w) {
      if (w is! DecoratedBox) return false;
      final d = w.decoration;
      if (d is! BoxDecoration) return false;
      final img = d.image?.image;
      return img is AssetImage && img.assetName.endsWith('/$name.png');
    });

Future<void> _start(WidgetTester tester) async {
  await tester.pumpWidget(const EventlyApp());
  await tester.pump(const Duration(milliseconds: 1500));
  expect(find.textContaining('Supervised by Mohamed Nabil'), findsOneWidget);
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  expect(find.text('Personalize Your Experience'), findsOneWidget);
}

void main() {
  setUpAll(() async {
    await _loadFonts();
  });

  testWidgets('splash -> onboarding -> login -> forgot -> register flow',
      (tester) async {
    await _start(tester);

    // Onboarding language / theme chips are interactive.
    await tester.tap(find.text('Arabic'));
    await tester.pump();
    await tester.tap(find.text('Let’s start'));
    await tester.pumpAndSettle();
    expect(find.text('Find Events That Inspire You'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Effortless Event Planning'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Connect with Friends & Share Moments'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Login to your account'), findsOneWidget);

    // Forgot password round trip.
    await tester.tap(find.text('Forget Password?'));
    await tester.pumpAndSettle();
    expect(find.text('Forget Password'), findsOneWidget);
    await tester.tap(find.text('Reset password'));
    await tester.pumpAndSettle();
    expect(find.text('Login to your account'), findsOneWidget);

    // Signup -> Register, then "Login" link returns to Login.
    await tester.tap(find.textContaining('Signup', findRichText: true));
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Test User');
    await tester.pump();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();

    await tester.tap(find.textContaining('Login', findRichText: true));
    await tester.pumpAndSettle();
    expect(find.text('Login to your account'), findsOneWidget);

    // Login -> Register -> Sign up -> Home.
    await tester.tap(find.textContaining('Signup', findRichText: true));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome Back'), findsOneWidget);
  });

  testWidgets('home tabs, add/edit details and profile actions', (tester) async {
    await _start(tester);

    await tester.tap(find.text('Let’s start'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Login to your account'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome Back'), findsOneWidget);

    // Favourite tab.
    await tester.tap(find.text('Favorite'));
    await tester.pumpAndSettle();
    expect(find.text('Search for event'), findsOneWidget);

    // Add event via FAB, then close with Add event button.
    await tester.tap(_icon('ic_add'));
    await tester.pumpAndSettle();
    expect(find.text('Add event'), findsNWidgets(2));
    expect(_bannerAsset('banner_bookclub_light'), findsOneWidget);

    // Category chips switch between the two Add-event designs.
    await tester.tap(find.text('Sport').first);
    await tester.pumpAndSettle();
    expect(_bannerAsset('banner_sport_light'), findsOneWidget);
    await tester.tap(find.text('Book club'));
    await tester.pumpAndSettle();
    expect(_bannerAsset('banner_bookclub_light'), findsOneWidget);

    await tester.tap(find.widgetWithText(GestureDetector, 'Add event').last);
    await tester.pumpAndSettle();
    expect(find.text('Search for event'), findsOneWidget);

    // Home tab -> event card -> details -> edit -> update -> trash.
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('This is a Birthday Party'));
    await tester.pumpAndSettle();
    expect(find.text('Event details'), findsOneWidget);

    await tester.tap(_icon('ic_edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit event'), findsOneWidget);
    await tester.tap(find.widgetWithText(GestureDetector, 'Update event').last);
    await tester.pumpAndSettle();
    expect(find.text('Event details'), findsOneWidget);

    await tester.tap(_icon('ic_delete'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome Back'), findsOneWidget);

    // Profile: toggle dark mode, then logout.
    await tester.tap(find.text('profile'));
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsOneWidget);
    await tester.tap(find.text('Dark mode'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Login to your account'), findsOneWidget);

    // Login with Google -> Home.
    await tester.tap(find.text('Login with Google'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome Back'), findsOneWidget);
  });
}
