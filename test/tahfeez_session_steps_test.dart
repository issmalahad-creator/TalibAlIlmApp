import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/tahfeez_session_config.dart';
import 'package:talib_alilm_app/services/quran_audio_engine.dart';

/// FIX_PLAN QTL-P1/QTL-P2: the order of a تحفيظ session and where a
/// stopped session continues.
void main() {
  const config = TahfeezSessionConfig(
    reciterId: 'x',
    surahFrom: 1,
    ayahFrom: 6,
    surahTo: 2,
    ayahTo: 2,
    rangeRepeatCount: 2,
    singleAyahRepeatCount: 2,
  );

  test('a fresh session walks every pass, ayah and repeat in order', () {
    final steps = tahfeezSessionSteps(config);
    // 1:6, 1:7, 2:1, 2:2 → 4 ayat × 2 repeats × 2 passes
    expect(steps, hasLength(16));
    expect(steps.first, (1, 1, 6, 1));
    expect(steps[1], (1, 1, 6, 2));
    expect(steps[2], (1, 1, 7, 1));
    expect(steps[8], (2, 1, 6, 1));
    expect(steps.last, (2, 2, 2, 2));
  });

  test('resume continues at the saved ayah and keeps the passes still to come', () {
    final steps = tahfeezSessionSteps(config, startPass: 1, startAt: (2, 1));
    expect(steps.first, (1, 2, 1, 1));
    // rest of pass 1 (2:1, 2:2) then the whole of pass 2
    expect(steps, hasLength(4 + 8));
    expect(steps[4], (2, 1, 6, 1));
  });

  test('resume in the last pass does not start over', () {
    final steps = tahfeezSessionSteps(config, startPass: 2, startAt: (2, 2));
    expect(steps, [(2, 2, 2, 1), (2, 2, 2, 2)]);
  });

  test('a saved position outside the range plays the whole pass', () {
    final steps = tahfeezSessionSteps(config, startPass: 2, startAt: (50, 1));
    expect(steps, hasLength(8));
    expect(steps.first, (2, 1, 6, 1));
  });

  test('no single-ayah repeat means each ayah once per pass', () {
    const once = TahfeezSessionConfig(reciterId: 'x', surahFrom: 114, ayahFrom: 1, surahTo: 114, ayahTo: 6);
    expect(tahfeezSessionSteps(once).map((s) => s.$3), [1, 2, 3, 4, 5, 6]);
  });
}
