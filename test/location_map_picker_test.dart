// The map picker for a manual location (prayer times, Qibla): opens where you are, the pin's place is shown and
// saved, tap moves the pin, words in Arabic and English, and the picker is reachable from the no-location screen.
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/screens/location_map_picker.dart';
import 'package:talib_alilm_app/services/location_service.dart';
import 'package:talib_alilm_app/widgets/location_problem_view.dart';

Future<ll.LatLng?> _open(WidgetTester t, {ll.LatLng? initial, Future<void> Function()? act}) async {
  ll.LatLng? result;
  await t.pumpWidget(MaterialApp(
    home: Builder(
      builder: (context) => Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () async => result = await Navigator.of(context).push<ll.LatLng>(
                MaterialPageRoute(builder: (_) => LocationMapPicker(initial: initial, showTiles: false))),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  ));
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
  if (act != null) await act();
  await t.tap(find.byKey(const ValueKey('map-picker-save')));
  await t.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('opens on the place in use and saves the pin\'s place', (t) async {
    const addis = ll.LatLng(9.0108, 38.7613);
    var coords = '';
    final got = await _open(t, initial: addis, act: () async {
      expect(find.byType(FlutterMap), findsOneWidget);
      expect(find.byKey(const ValueKey('map-picker-pin')), findsOneWidget);
      coords = t.widget<Text>(find.byKey(const ValueKey('map-picker-coords'))).data!;
    });
    expect(coords, '9.0108, 38.7613');
    expect(got, isNotNull);
    expect(got!.latitude, closeTo(addis.latitude, 1e-6));
    expect(got.longitude, closeTo(addis.longitude, 1e-6));
  });

  testWidgets('with no place yet it opens on the world view', (t) async {
    final got = await _open(t);
    expect(got!.latitude, closeTo(LocationMapPicker.worldCentre.latitude, 1e-6));
  });

  testWidgets('dragging the map moves the saved place', (t) async {
    const addis = ll.LatLng(9.0108, 38.7613);
    final got = await _open(t, initial: addis, act: () async {
      await t.drag(find.byType(FlutterMap), const Offset(-120, 80));
      await t.pumpAndSettle();
    });
    expect(got, isNotNull);
    expect(got!.longitude, greaterThan(addis.longitude)); // map moved left: the pin sits further east
    expect(got.latitude, greaterThan(addis.latitude)); // map moved down: the pin sits further north
  });

  testWidgets('the no-location screen offers the map next to the city list', (t) async {
    await t.pumpWidget(MaterialApp(
      home: Scaffold(body: LocationProblemView(problem: LocationProblem.noFix, service: LocationService(), onRetry: () {})),
    ));
    expect(find.byKey(const ValueKey('problem-pick-on-map')), findsOneWidget);
  });

  test('every new word exists in all 13 languages', () {
    const langs = ['ar', 'en', 'am', 'fr', 'sw', 'ur', 'tr', 'id', 'bn', 'ha', 'so', 'fa', 'ms'];
    for (final k in ['pick_on_map_action', 'map_picker_title', 'map_picker_hint', 'map_picker_offline_note', 'save_location_action']) {
      for (final l in langs) {
        expect(basicText(k, l), isNot(k), reason: '$k/$l');
      }
    }
    expect(basicText('pick_on_map_action', 'en'), 'Pick on the map');
  });
}
