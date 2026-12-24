import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core.dart';
import 'screens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const EventlyApp());
}

class EventlyApp extends StatefulWidget {
  const EventlyApp({super.key});

  @override
  State<EventlyApp> createState() => _EventlyAppState();
}

class _EventlyAppState extends State<EventlyApp> {
  bool _isDark = false;

  void _setDark(bool value) {
    if (_isDark == value) return;
    setState(() => _isDark = value);
  }

  void _toggleTheme() => _setDark(!_isDark);

  @override
  Widget build(BuildContext context) {
    return AppScope(
      isDark: _isDark,
      setDark: _setDark,
      toggleTheme: _toggleTheme,
      child: MaterialApp(
        title: 'Evently',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Poppins',
          scaffoldBackgroundColor: const Color(0xFFF4F7FF),
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
        ),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: child ?? const SizedBox.shrink(),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
