import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/widgets/reading_keys.dart';

/// D1 (docs/WINDOWS_DESKTOP_PLAN.md): keyboard and wheel page turning.
void main() {
  late int next, prev, search;

  setUp(() {
    next = 0;
    prev = 0;
    search = 0;
  });

  Widget host({ScrollController? controller, bool wheel = true, double contentHeight = 200}) => MaterialApp(
        home: Scaffold(
          body: ReadingKeys(
            onNextPage: () => next++,
            onPreviousPage: () => prev++,
            onSearch: () => search++,
            scrollController: controller,
            wheelTurnsPages: wheel,
            textSizeKeys: false,
            child: SingleChildScrollView(
              controller: controller,
              child: SizedBox(height: contentHeight, width: 400),
            ),
          ),
        ),
      );

  Future<void> wheel(WidgetTester tester, double dy) async {
    final center = tester.getCenter(find.byType(ReadingKeys));
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(pointer.hover(center));
    await tester.sendEventToBinding(pointer.scroll(Offset(0, dy)));
    await tester.pump();
  }

  testWidgets('arrows and Page keys turn pages, right-to-left', (tester) async {
    await tester.pumpWidget(host());
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(next, 2);
    expect(prev, 1);
  });

  testWidgets('Ctrl+F opens search', (tester) async {
    await tester.pumpWidget(host());
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    expect(search, 1);
  });

  testWidgets('a fixed page turns on each wheel notch, with a cooldown', (tester) async {
    await tester.pumpWidget(host());
    await wheel(tester, 100);
    await wheel(tester, 100); // inside the cooldown: ignored
    expect(next, 1);
    await tester.pump(ReadingKeys.wheelCooldown);
    await wheel(tester, -100);
    expect(prev, 1);
  });

  testWidgets('a long page scrolls first and turns only at its end', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(host(controller: controller, contentHeight: 3000));
    await wheel(tester, 100);
    expect(next, 0, reason: 'not at the end yet');
    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();
    await wheel(tester, 100);
    expect(next, 1);
  });

  testWidgets('wheelTurnsPages: false leaves the wheel alone', (tester) async {
    await tester.pumpWidget(host(wheel: false));
    await wheel(tester, 100);
    expect(next, 0);
  });
}
