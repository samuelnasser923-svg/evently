import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/event_item.dart';

/// App-wide state: theme mode, language and the in-memory event list.
///
/// Kept deliberately small so the pages stay liftable: a page only needs
/// [AppScope.of] for theme/language and the event it was handed.
class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  String _languageCode = 'en';
  String _selectedEventId = 'book-club';

  final List<EventItem> _events = <EventItem>[
    EventItem(
      id: 'book-club',
      title: 'Reading book club',
      description:
          'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus.',
      heroAsset: 'assets/images/hero_bookclub.png',
      date: DateTime(2026, 1, 30),
      time: '11:22 PM',
      category: 'chipBook',
    ),
    EventItem(
      id: 'football',
      title: "We're going to play football",
      description:
          'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus.',
      heroAsset: 'assets/images/hero_sport.png',
      date: DateTime(2026, 1, 21),
      time: '12:12 PM',
      category: 'chipSport',
    ),
  ];

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;
  String get languageCode => _languageCode;
  bool get isArabic => _languageCode == 'ar';
  AppStrings get strings => AppStrings.of(_languageCode);
  List<EventItem> get events => List<EventItem>.unmodifiable(_events);

  EventItem get selectedEvent {
    return _events.firstWhere(
      (event) => event.id == _selectedEventId,
      orElse: () => _events.first,
    );
  }

  void setDark(bool dark) {
    final next = dark ? ThemeMode.dark : ThemeMode.light;
    if (next == _themeMode) return;
    _themeMode = next;
    notifyListeners();
  }

  void setLanguage(String code) {
    if (code == _languageCode) return;
    _languageCode = code;
    notifyListeners();
  }

  void selectEvent(String id) {
    if (id == _selectedEventId) return;
    _selectedEventId = id;
    notifyListeners();
  }

  void updateEvent(EventItem updated) {
    final index = _events.indexWhere((event) => event.id == updated.id);
    if (index == -1) return;
    _events[index] = updated;
    notifyListeners();
  }

  void deleteEvent(String id) {
    _events.removeWhere((event) => event.id == id);
    notifyListeners();
  }
}

/// Makes [AppState] reachable from any page without a package dependency.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope?.notifier != null, 'AppScope is missing above this widget');
    return scope!.notifier!;
  }
}
