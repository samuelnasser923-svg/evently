import 'package:evently/core/l10n/app_strings.dart';
import 'package:evently/core/utils/app_date_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('date and time match the design copy', () {
    expect(AppDateFormat.date(DateTime(2026, 1, 30)), 'Jan 30, 2026');
    expect(AppDateFormat.shortDate(DateTime(2026, 1, 21)), '21 January');
    expect(AppDateFormat.time(DateTime(2026, 1, 1, 23, 22)), '11:22 PM');
    expect(AppDateFormat.time(DateTime(2026, 1, 1, 12, 12)), '12:12 PM');
    expect(AppDateFormat.time(DateTime(2026, 1, 1, 0, 5)), '12:05 AM');
  });

  test('both languages carry every key', () {
    expect(AppStrings.en['loginTitle'], 'Login to your account');
    expect(AppStrings.ar['loginTitle'], 'تسجيل الدخول لحسابك');
    expect(AppStrings.ar['code'], 'ar');
    for (final key in AppStrings.keys) {
      expect(AppStrings.ar[key], isNotNull, reason: 'missing $key in Arabic');
    }
  });
}
