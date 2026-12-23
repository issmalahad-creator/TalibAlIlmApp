import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// «انسخ مع المصدر»: copies [text] and confirms right where the finger or
/// mouse is, by turning the icon into a green tick for a moment.
///
/// Replaces a SnackBar: the bar slid in from the bottom and covered the
/// list for two seconds, which the Windows click-through checker measured
/// as a 1.5–1.8 s "slow" step (2026-12-19) although the copy itself is
/// instant. Screen readers still hear [copiedLabel].
class CopySourceButton extends StatefulWidget {
  final String Function() text;
  final String tooltip;
  final String copiedLabel;
  const CopySourceButton({super.key, required this.text, required this.tooltip, required this.copiedLabel});

  @override
  State<CopySourceButton> createState() => _CopySourceButtonState();
}

class _CopySourceButtonState extends State<CopySourceButton> {
  bool _done = false;
  Timer? _reset;

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    setState(() => _done = true);
    _reset?.cancel();
    _reset = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _done = false);
    });
    await Clipboard.setData(ClipboardData(text: widget.text()));
    if (!mounted) return;
    // ignore: deprecated_member_use
    SemanticsService.announce(widget.copiedLabel, Directionality.of(context));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _done ? widget.copiedLabel : widget.tooltip,
      visualDensity: VisualDensity.compact,
      onPressed: _copy,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 120),
        child: _done
            ? const Icon(Icons.check_circle_rounded, key: ValueKey('done'), size: 18, color: AppColors.primary)
            : const Icon(Icons.copy_rounded, key: ValueKey('copy'), size: 18, color: AppColors.textMuted),
      ),
    );
  }
}
