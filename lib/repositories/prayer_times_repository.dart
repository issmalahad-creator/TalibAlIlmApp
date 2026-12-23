import 'package:adhan_dart/adhan_dart.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/location_service.dart';

/// Wraps `adhan_dart` (MIT-licensed, published/audited astronomical
/// formulas — see QURAN_COMPANION_ROADMAP.md's Phase 9 decision record for
/// why this app uses a verified library core instead of hand-derived
/// astronomy) as the Prayer Calculation Engine. Calculation method and
/// madhab are configurable and persisted — different regions/schools
/// genuinely disagree on Fajr/Isha angles and Asr timing, so there is no
/// single "correct" default to silently assume.
class PrayerTimesRepository {
  static const _methodKey = 'prayer_calculation_method';
  static const _madhabKey = 'prayer_madhab';
  static const _highLatitudeRuleKey = 'prayer_high_latitude_rule';
  static const _adjustmentKeyPrefix = 'prayer_adjust_min_';

  /// The prayers a student can shift by hand, in the order the screen
  /// shows them. Sunrise is included: some calendars print it a minute or
  /// two off the astronomical value, and the duha/ishraq times follow it.
  static const adjustablePrayers = [
    Prayer.fajr,
    Prayer.sunrise,
    Prayer.dhuhr,
    Prayer.asr,
    Prayer.maghrib,
    Prayer.isha,
  ];

  /// How far one prayer may be moved, in minutes, either way. Enough to
  /// match a local mosque's printed calendar or a precautionary margin
  /// (تمكين), not enough to turn one prayer into another.
  static const maxAdjustmentMinutes = 30;

  /// Minutes added to (or taken from) each prayer's calculated time, so the
  /// app can follow the timetable of the student's own mosque — the most
  /// common correction prayer apps are asked for. Missing = 0.
  Future<Map<Prayer, int>> adjustments() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      for (final p in adjustablePrayers) p: prefs.getInt('$_adjustmentKeyPrefix${p.name}') ?? 0,
    };
  }

  Future<void> setAdjustment(Prayer prayer, int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    final clamped = minutes.clamp(-maxAdjustmentMinutes, maxAdjustmentMinutes);
    if (clamped == 0) {
      await prefs.remove('$_adjustmentKeyPrefix${prayer.name}');
    } else {
      await prefs.setInt('$_adjustmentKeyPrefix${prayer.name}', clamped);
    }
  }

  Future<void> resetAdjustments() async {
    final prefs = await SharedPreferences.getInstance();
    for (final p in adjustablePrayers) {
      await prefs.remove('$_adjustmentKeyPrefix${p.name}');
    }
  }

  /// 'auto' uses adhan_dart's own `HighLatitudeRule.recommended(coordinates)`
  /// — the library picks the right rule based on the student's actual
  /// latitude, since a fixed default would be wrong for most locations
  /// (this only matters at all above ~48° latitude, where twilight never
  /// gets dark enough for normal Fajr/Isha angle calculations).
  static const highLatitudeRuleNames = ['auto', 'middleOfTheNight', 'seventhOfTheNight', 'twilightAngle'];

  Future<String> selectedHighLatitudeRule() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_highLatitudeRuleKey) ?? 'auto';
  }

  Future<void> setHighLatitudeRule(String rule) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_highLatitudeRuleKey, rule);
  }

  static const methodNames = [
    'muslimWorldLeague',
    'egyptian',
    'karachi',
    'ummAlQura',
    'dubai',
    'qatar',
    'kuwait',
    'moonsightingCommittee',
    'singapore',
    'turkiye',
    'tehran',
    'northAmerica',
    'morocco',
  ];

  Future<String> selectedMethod() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_methodKey) ?? 'muslimWorldLeague';
  }

  Future<void> setMethod(String method) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_methodKey, method);
  }

  Future<Madhab> selectedMadhab() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString(_madhabKey) ?? 'shafi') == 'hanafi' ? Madhab.hanafi : Madhab.shafi;
  }

  Future<void> setMadhab(Madhab madhab) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_madhabKey, madhab == Madhab.hanafi ? 'hanafi' : 'shafi');
  }

  @visibleForTesting
  CalculationParameters paramsFor(
    String method,
    Madhab madhab,
    String highLatitudeRule,
    Coordinates coordinates, {
    Map<Prayer, int> adjustments = const {},
  }) {
    final params = switch (method) {
      'egyptian' => CalculationMethodParameters.egyptian(),
      'karachi' => CalculationMethodParameters.karachi(),
      'ummAlQura' => CalculationMethodParameters.ummAlQura(),
      'dubai' => CalculationMethodParameters.dubai(),
      'qatar' => CalculationMethodParameters.qatar(),
      'kuwait' => CalculationMethodParameters.kuwait(),
      'moonsightingCommittee' => CalculationMethodParameters.moonsightingCommittee(),
      'singapore' => CalculationMethodParameters.singapore(),
      'turkiye' => CalculationMethodParameters.turkiye(),
      'tehran' => CalculationMethodParameters.tehran(),
      'northAmerica' => CalculationMethodParameters.northAmerica(),
      'morocco' => CalculationMethodParameters.morocco(),
      _ => CalculationMethodParameters.muslimWorldLeague(),
    };
    params.madhab = madhab;
    params.highLatitudeRule = switch (highLatitudeRule) {
      'middleOfTheNight' => HighLatitudeRule.middleOfTheNight,
      'seventhOfTheNight' => HighLatitudeRule.seventhOfTheNight,
      'twilightAngle' => HighLatitudeRule.twilightAngle,
      _ => HighLatitudeRule.recommended(coordinates),
    };
    // The student's own minutes sit in `adjustments`, separate from the
    // method's built-in `methodAdjustments` (e.g. dhuhr +1): adhan_dart adds
    // both, so a hand correction never erases the method's own.
    params.adjustments = {
      for (final p in adjustablePrayers) p: adjustments[p] ?? 0,
    };
    return params;
  }

  /// Computes today's (or [date]'s) prayer times for [coordinates] using
  /// the student's saved method/madhab/high-latitude-rule preference.
  Future<PrayerTimes> prayerTimesFor(AppCoordinates coordinates, {DateTime? date}) async {
    final method = await selectedMethod();
    final madhab = await selectedMadhab();
    final highLatitudeRule = await selectedHighLatitudeRule();
    final coords = Coordinates(coordinates.latitude, coordinates.longitude);
    final params = paramsFor(method, madhab, highLatitudeRule, coords, adjustments: await adjustments());
    return PrayerTimes(
      coordinates: coords,
      date: date ?? DateTime.now(),
      calculationParameters: params,
      precision: true,
    );
  }

  double qiblaBearing(AppCoordinates coordinates) {
    return Qibla.qibla(Coordinates(coordinates.latitude, coordinates.longitude));
  }
}
