import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/completion_goal_session.dart';
import 'package:talib_alilm_app/widgets/completion_goal_session_editor.dart';

/// FIX_PLAN QTL-P6: changing the duration, range or preset used to reset the
/// session editor while the wizard kept the old list, and «إنشاء» was then
/// blocked by a mismatch the person couldn't see.
int _sum(List<CompletionGoalSession> s) => s.fold<int>(0, (a, e) => a + e.units);

void main() {
  group('rebalanceSessionsToTarget', () {
    test('a higher target goes to the last session', () {
      final next = rebalanceSessionsToTarget(equalSessionPattern(14), 20);
      expect(_sum(next), 20);
      expect(next.length, 7);
      expect(next.last.units, equalSessionPattern(14).last.units + 6);
    });

    test('a lower target comes off the last sessions, never below zero', () {
      final next = rebalanceSessionsToTarget(equalSessionPattern(14), 3);
      expect(_sum(next), 3);
      expect(next.every((s) => s.units >= 0), isTrue);
      expect(next.first.units, equalSessionPattern(14).first.units);
    });

    test('an empty list stays empty', () {
      expect(rebalanceSessionsToTarget(const [], 10), isEmpty);
    });
  });

  testWidgets('the editor keeps its sessions and reports the new sum when the target changes', (tester) async {
    var target = 14;
    List<CompletionGoalSession> reported = const [];
    late StateSetter setOuter;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: StatefulBuilder(builder: (context, setState) {
            setOuter = setState;
            return CompletionGoalSessionEditor(dailyTarget: target, onChanged: (s) => reported = s);
          }),
        ),
      ),
    ));
    // choose the first ready-made pattern
    await tester.tap(find.byType(InkWell).first);
    await tester.pump();
    expect(_sum(reported), 14);
    final count = reported.length;

    setOuter(() => target = 20);
    await tester.pump();
    expect(reported.length, count);
    expect(_sum(reported), 20);

    setOuter(() => target = 5);
    await tester.pump();
    expect(_sum(reported), 5);
  });
}
