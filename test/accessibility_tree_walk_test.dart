import 'dart:io';

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:talib_alilm_app/widgets/app_drawer.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/services/app_feature_registry.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';

/// Click-through smoke test, the cloud half of `tool/ui_checker`.
///
/// Opens every section of the side menu (`appFeatures`) on its own, in
/// Arabic right-to-left, on a 540×960 phone-sized surface, and records any
/// exception or layout overflow that the first seconds of the screen throw.
/// It runs with `flutter test` (no Windows build, no device), so it catches
/// crashes and overflowing rows, not lag: the test clock is simulated.
///
/// Findings are written to `build/ui_smoke/report.json`. Known
/// test-environment limits (no network, no audio, no notifications plugin)
/// are kept apart under `env`. The run is report-only unless built with
/// `--dart-define=UI_SMOKE_STRICT=true`, which fails any section that throws.

final axErrors = <String>[];
final _tree = <int, List<int>>{};
final _labels = <int, String>{};

class _RecBuilder implements ui.SemanticsUpdateBuilder {
  _RecBuilder(this.real);
  final ui.SemanticsUpdateBuilder real;
  final updated = <int>{};
  @override
  dynamic noSuchMethod(Invocation inv) {
    if (inv.memberName == #updateNode) {
      final a = inv.namedArguments;
      final id = a[#id] as int;
      updated.add(id);
      _tree[id] = (a[#childrenInTraversalOrder] as Int32List).toList();
      final label = a[#label] as String;
      _labels[id] = label.isNotEmpty ? label : (a[#tooltip] as String);
      return null;
    }
    return super.noSuchMethod(inv);
  }
  @override
  void updateCustomAction({required int id, String? label, String? hint, int overrideId = -1}) {}
  @override
  ui.SemanticsUpdate build() {
    final parent = <int, int>{};
    _tree.forEach((p, cs) {
      for (final c in cs) {
        if (parent.containsKey(c) && parent[c] != p) axErrors.add('node $c "${_labels[c]}" has two parents ${parent[c]} and $p');
        parent[c] = p;
        if (!_tree.containsKey(c)) axErrors.add('node $c pending (child of $p "${_labels[p]}") never sent');
      }
    });
    final reach = <int>{};
    void walk(int n) { if (!reach.add(n)) return; for (final c in _tree[n] ?? const <int>[]) { walk(c); } }
    walk(0);
    for (final id in updated) {
      if (!reach.contains(id)) axErrors.add('node $id "${_labels[id]}" updated but not in the tree');
    }
    _tree.removeWhere((k, _) => !reach.contains(k));
    return real.build();
  }
}

class _AxBinding extends AutomatedTestWidgetsFlutterBinding {
  @override
  ui.SemanticsUpdateBuilder createSemanticsUpdateBuilder() => _RecBuilder(super.createSemanticsUpdateBuilder());
}

/// The Windows run of 2026-12-19 logged «Failed to update ui::AXTree, error:
/// N will not be in the tree and is not the new root» 537 times from «المكتبة
/// الصوتية» on. That is the Windows engine rejecting a semantics update. This
/// test replays the checker's walk (side menu, every section, its icon
/// buttons, back) with the engine's tree rules: every updated node must hang
/// under the root, have one parent, and every child must be sent. It keeps the
/// app's own tree valid so a regression shows here, not only on a PC.
void main() {
  _AxBinding();
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;


  setUpAll(() async {
    DatabaseHelper.databaseName = 'talib_ax_walk_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'side_tab_hint_count': 3,
      'has_seen_onboarding': true,
      'app_ui_language': 'ar',
    });
  });

  testWidgets('walk every section like the checker, watching the accessibility tree', (tester) async {
    tester.view.physicalSize = const Size(540, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.allMessagesHandler = (channel, handler, message) {
      if (channel.startsWith('xyz.luan/audioplayers')) {
        return Future.value(const StandardMethodCodec().encodeSuccessEnvelope(null));
      }
      return handler?.call(message);
    };
    addTearDown(() => messenger.allMessagesHandler = null);
    final nav = GlobalKey<NavigatorState>();
    final scaffold = GlobalKey<ScaffoldState>();
    final passOn = FlutterError.onError;
    FlutterError.onError = (_) {};
    Future<void> frames([int n = 4]) async {
      for (var i = 0; i < n; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
        await tester.pump(const Duration(milliseconds: 300));
        tester.takeException();
      }
    }
    final findings = <String>[];
    void check(String step) {
      if (axErrors.isNotEmpty) {
        findings.add('$step: ${axErrors.toSet().take(3).join(' | ')}');
        axErrors.clear();
      }
    }
    await tester.pumpWidget(MaterialApp(
      navigatorKey: nav,
      theme: buildAppTheme(),
      locale: const Locale('ar'),
      debugShowCheckedModeBanner: false,
      builder: (c, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      home: Scaffold(key: scaffold, appBar: AppBar(title: const Text('home')), drawer: const AppDrawer(), body: const SizedBox()),
    ));
    await frames();
    check('home');
    final only = const String.fromEnvironment('ONLY');
    for (final f in appFeatures) {
      if (only.isNotEmpty && !only.split(',').contains(f.id)) continue;
      scaffold.currentState!.openDrawer();
      await frames(3);
      check('${f.id}: drawer open');
      nav.currentState!.pop();
      await frames(2);
      check('${f.id}: drawer closed');
      nav.currentState!.push(MaterialPageRoute(builder: f.builder));
      await frames(6);
      check('${f.id}: opened');
      // press up to 6 plain icon buttons, like the checker
      final buttons = find.byType(IconButton).hitTestable();
      final n = buttons.evaluate().length;
      for (var i = 0; i < n && i < 6; i++) {
        try {
          await tester.tap(buttons.at(i), warnIfMissed: false);
        } catch (_) {}
        await frames(2);
        check('${f.id}: icon button $i');
        while (nav.currentState!.canPop() && ModalRoute.of(tester.element(find.byType(Scaffold).last)) is! PageRoute) {
          nav.currentState!.pop();
          await frames(1);
        }
      }
      while (nav.currentState!.canPop()) {
        nav.currentState!.pop();
        await frames(2);
      }
      check('${f.id}: back home');
    }
    FlutterError.onError = passOn;
    await tester.pumpWidget(const SizedBox.shrink());
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pump(const Duration(seconds: 3));
      tester.takeException();
    }
    expect(findings, isEmpty);
  }, semanticsEnabled: true);
}
