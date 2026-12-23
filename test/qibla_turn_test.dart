import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/screens/qibla_ar_view.dart';

void main() {
  test('no compass reading is "unknown", never "facing the qibla"', () {
    expect(qiblaTurnDegrees(qiblaBearing: 20, heading: null), isNull);
  });

  test('turn is the short way round, right positive', () {
    expect(qiblaTurnDegrees(qiblaBearing: 20, heading: 20), 0);
    expect(qiblaTurnDegrees(qiblaBearing: 10, heading: 350), 20);
    expect(qiblaTurnDegrees(qiblaBearing: 350, heading: 10), -20);
  });
}
