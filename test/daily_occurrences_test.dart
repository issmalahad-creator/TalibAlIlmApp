import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/notification_service.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Windows cannot repeat a reminder, so the coming days are queued one by one.
void main() {
  setUpAll(tz.initializeTimeZones);

  test('Android: one entry, the OS repeats it', () {
    final first = tz.TZDateTime(tz.getLocation('Africa/Addis_Ababa'), 2026, 12, 30, 5);
    expect(dailyOccurrences(first, repeatsNatively: true), [first]);
  });

  test('Windows: one entry per coming day, across the new year', () {
    final first = tz.TZDateTime(tz.getLocation('Africa/Addis_Ababa'), 2026, 12, 30, 5, 30);
    final days = dailyOccurrences(first, repeatsNatively: false);
    expect(days.length, kDesktopDailyDaysAhead);
    expect(days.first, first);
    expect([days[2].year, days[2].month, days[2].day, days[2].hour, days[2].minute], [2027, 1, 1, 5, 30]);
  });

  test('Windows: a clock change keeps the same hour', () {
    // Berlin goes to summer time on 2026-03-29.
    final first = tz.TZDateTime(tz.getLocation('Europe/Berlin'), 2026, 3, 27, 21);
    expect(dailyOccurrences(first, repeatsNatively: false).map((d) => d.hour).toSet(), {21});
  });
}
