import 'package:adhan_dart/adhan_dart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talib_alilm_app/repositories/prayer_times_repository.dart';
import 'package:talib_alilm_app/services/location_service.dart';

void main() {
  // Addis Ababa: no high-latitude rule in play.
  const addis = AppCoordinates(latitude: 9.03, longitude: 38.74);
  final day = DateTime(2026, 12, 23, 12);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('no adjustments by default', () async {
    final repo = PrayerTimesRepository();
    final adj = await repo.adjustments();
    expect(adj.values.every((m) => m == 0), isTrue);
    expect(adj.keys, containsAll(PrayerTimesRepository.adjustablePrayers));
  });

  test('a hand adjustment moves only that prayer, by exactly those minutes', () async {
    final repo = PrayerTimesRepository();
    final before = await repo.prayerTimesFor(addis, date: day);
    await repo.setAdjustment(Prayer.fajr, 3);
    await repo.setAdjustment(Prayer.isha, -5);
    final after = await repo.prayerTimesFor(addis, date: day);
    expect(after.fajr.difference(before.fajr).inMinutes, 3);
    expect(after.isha.difference(before.isha).inMinutes, -5);
    expect(after.dhuhr, before.dhuhr);
    expect(after.asr, before.asr);
    expect(after.maghrib, before.maghrib);
  });

  test("the student's minutes add to the method's own, never replace them", () async {
    final repo = PrayerTimesRepository();
    // Dubai's method has its own built-in shifts (methodAdjustments).
    await repo.setMethod('dubai');
    final params = repo.paramsFor('dubai', Madhab.shafi, 'auto', Coordinates(addis.latitude, addis.longitude),
        adjustments: {Prayer.maghrib: 2});
    expect(params.adjustments[Prayer.maghrib], 2);
    expect(params.methodAdjustments, isNotEmpty);
  });

  test('adjustments are clamped and zero removes the saved value', () async {
    final repo = PrayerTimesRepository();
    await repo.setAdjustment(Prayer.asr, 99);
    expect((await repo.adjustments())[Prayer.asr], PrayerTimesRepository.maxAdjustmentMinutes);
    await repo.setAdjustment(Prayer.asr, -99);
    expect((await repo.adjustments())[Prayer.asr], -PrayerTimesRepository.maxAdjustmentMinutes);
    await repo.setAdjustment(Prayer.asr, 0);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((k) => k.startsWith('prayer_adjust_min_')), isEmpty);
  });

  test('reset puts every prayer back to zero', () async {
    final repo = PrayerTimesRepository();
    await repo.setAdjustment(Prayer.fajr, 4);
    await repo.setAdjustment(Prayer.dhuhr, 2);
    await repo.resetAdjustments();
    expect((await repo.adjustments()).values.every((m) => m == 0), isTrue);
  });
}
