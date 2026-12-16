import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/text_scale_preference_service.dart';

/// Keyboard and mouse-wheel page turning for a reading screen
/// (docs/WINDOWS_DESKTOP_PLAN.md, D1). It works wherever a hardware
/// keyboard or mouse exists (Windows, a tablet with a keyboard) and is
/// inert on a phone: no key events, no pointer-scroll events.
///
/// Books read right to left, so ← is the *next* page and → the previous one,
/// as in a printed Arabic book. Page Down / Page Up do the same.
///
/// Mouse wheel: with [scrollController], the page first scrolls as usual;
/// only a wheel turn *at the end* of the page moves to the next page (and at
/// the top to the previous one), like Shamela. Without one (a fixed page
/// such as the mushaf), each wheel notch turns a page.
class ReadingKeys extends StatefulWidget {
  final Widget child;
  final VoidCallback? onNextPage;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onSearch;
  final VoidCallback? onGoToPage;
  final ScrollController? scrollController;

  /// Ctrl + = / Ctrl + - change the shared reading text size.
  final bool textSizeKeys;

  /// False where the wheel already scrolls the content and must not also
  /// turn pages (the mushaf's continuous vertical view).
  final bool wheelTurnsPages;

  const ReadingKeys({
    super.key,
    required this.child,
    this.onNextPage,
    this.onPreviousPage,
    this.onSearch,
    this.onGoToPage,
    this.scrollController,
    this.textSizeKeys = true,
    this.wheelTurnsPages = true,
  });

  /// One wheel notch per page turn: later notches within this window are
  /// ignored, so a fast flick doesn't skip ten pages.
  static const wheelCooldown = Duration(milliseconds: 450);

  @override
  State<ReadingKeys> createState() => _ReadingKeysState();
}

class _ReadingKeysState extends State<ReadingKeys> {
  final _focus = FocusNode(debugLabel: 'ReadingKeys');
  Timer? _wheelCooldown;

  @override
  void dispose() {
    _wheelCooldown?.cancel();
    _focus.dispose();
    super.dispose();
  }

  void _stepTextSize(int delta) {
    const presets = TextScalePreferenceService.presets;
    final current = presets.indexOf(TextScalePreferenceService.scaleNotifier.value);
    final next = ((current < 0 ? 1 : current) + delta).clamp(0, presets.length - 1);
    TextScalePreferenceService.setScale(presets[next]);
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !widget.wheelTurnsPages) return;
    final dy = event.scrollDelta.dy;
    if (dy == 0) return;
    if (_wheelCooldown?.isActive ?? false) return;
    final c = widget.scrollController;
    if (c != null && c.hasClients) {
      final p = c.position;
      final atEnd = p.pixels >= p.maxScrollExtent - 1;
      final atStart = p.pixels <= p.minScrollExtent + 1;
      if (dy > 0 && !atEnd) return;
      if (dy < 0 && !atStart) return;
    }
    final turn = dy > 0 ? widget.onNextPage : widget.onPreviousPage;
    if (turn == null) return;
    _wheelCooldown = Timer(ReadingKeys.wheelCooldown, () {});
    turn();
  }

  @override
  Widget build(BuildContext context) {
    final next = widget.onNextPage, prev = widget.onPreviousPage;
    final bindings = <ShortcutActivator, VoidCallback>{
      if (next != null) ...{
        const SingleActivator(LogicalKeyboardKey.pageDown): next,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): next,
      },
      if (prev != null) ...{
        const SingleActivator(LogicalKeyboardKey.pageUp): prev,
        const SingleActivator(LogicalKeyboardKey.arrowRight): prev,
      },
      if (widget.onSearch != null) const SingleActivator(LogicalKeyboardKey.keyF, control: true): widget.onSearch!,
      if (widget.onGoToPage != null) const SingleActivator(LogicalKeyboardKey.keyG, control: true): widget.onGoToPage!,
      if (widget.textSizeKeys) ...{
        const SingleActivator(LogicalKeyboardKey.equal, control: true): () => _stepTextSize(1),
        const SingleActivator(LogicalKeyboardKey.numpadAdd, control: true): () => _stepTextSize(1),
        const SingleActivator(LogicalKeyboardKey.minus, control: true): () => _stepTextSize(-1),
        const SingleActivator(LogicalKeyboardKey.numpadSubtract, control: true): () => _stepTextSize(-1),
      },
    };
    return CallbackShortcuts(
      bindings: bindings,
      child: Focus(
        focusNode: _focus,
        autofocus: true,
        // A click anywhere in this reading pane gives it the keyboard, so in
        // a split view the keys go to the book you last touched.
        child: Listener(
          onPointerDown: (_) {
            if (!_focus.hasFocus) _focus.requestFocus();
          },
          onPointerSignal: _onPointerSignal,
          child: widget.child,
        ),
      ),
    );
  }
}
