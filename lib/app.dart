import 'package:flutter/material.dart';

import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'pages/auth/forgot_password_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';
import 'pages/events/event_details_page.dart';
import 'pages/events/event_edit_page.dart';
import 'pages/events/events_home_page.dart';
import 'pages/onboarding/onboarding_page.dart';
import 'pages/splash/splash_page.dart';

/// App shell: routing, theme mode and locale only. Every screen lives in
/// `lib/pages` and owns its own widgets, so the pages can be lifted into
/// another Flutter app without carrying this file with them.
class EventlyApp extends StatefulWidget {
  const EventlyApp({super.key});

  @override
  State<EventlyApp> createState() => _EventlyAppState();
}

class _EventlyAppState extends State<EventlyApp> {
  final AppState _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      notifier: _state,
      child: AnimatedBuilder(
        animation: _state,
        builder: (context, _) {
          return MaterialApp(
            title: 'Evently',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _state.themeMode,
            onGenerateRoute: _onGenerateRoute,
            // A deep link such as /event-edit opens exactly that page instead
            // of stacking it on top of the splash screen.
            onGenerateInitialRoutes: (initialRoute) {
              final name = initialRoute.isEmpty || initialRoute == '/'
                  ? SplashPage.routeName
                  : initialRoute;
              final route = _onGenerateRoute(RouteSettings(name: name));
              return <Route<dynamic>>[
                route ?? MaterialPageRoute<void>(
                  settings: const RouteSettings(name: '/'),
                  builder: (context) => const SplashPage(),
                ),
              ];
            },
            builder: (context, child) {
              // The language switch in onboarding flips the whole app to RTL.
              return Directionality(
                textDirection:
                    _state.isArabic ? TextDirection.rtl : TextDirection.ltr,
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    final name = settings.name ?? SplashPage.routeName;
    Widget page;
    switch (name) {
      case OnboardingPage.routeName:
        page = const OnboardingPage();
      case LoginPage.routeName:
        page = const LoginPage();
      case RegisterPage.routeName:
        page = const RegisterPage();
      case ForgotPasswordPage.routeName:
        page = const ForgotPasswordPage();
      case EventsHomePage.routeName:
        page = const EventsHomePage();
      case EventDetailsPage.routeName:
        page = EventDetailsPage(event: _state.selectedEvent);
      case EventEditPage.routeName:
        page = EventEditPage(event: _state.selectedEvent);
      default:
        page = const SplashPage();
    }
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
