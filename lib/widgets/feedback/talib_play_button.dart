import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../services/language_preference_service.dart';
import '../../theme/app_theme.dart';

/// What an audio control is doing right now.
enum TalibPlayState { idle, loading, playing }

/// The play button with its three states (INTERACTION_FEEDBACK_ARCHITECTURE
/// §7): ▶ → ◌ the moment it is pressed → ⏸ once sound actually plays.
/// While preparing it never looks dead: the ring shows at once, and after
/// 800 ms «جاري تجهيز الصوت…» says why (tooltip + screen reader, and a small
/// caption under it when [showHint]). A press while preparing does nothing —
/// no second start.
class TalibPlayButton extends StatefulWidget {
  const TalibPlayButton({
    super.key,
    required this.state,
    required this.onPressed,
    this.size = 32,
    this.color = AppColors.primary,
    this.showHint = false,
    this.hintAfter = const Duration(milliseconds: 800),
  });

  final TalibPlayState state;

  /// Play when idle, pause when playing. Null = disabled.
  final VoidCallback? onPressed;
  final double size;
  final Color color;

  /// Show «جاري تجهيز الصوت…» as a caption under the button (for players
  /// with room; small inline buttons keep it to the tooltip).
  final bool showHint;
  final Duration hintAfter;

  @override
  State<TalibPlayButton> createState() => _TalibPlayButtonState();
}

class _TalibPlayButtonState extends State<TalibPlayButton> {
  Timer? _hintTimer;
  bool _hint = false;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(TalibPlayButton old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state) _sync();
  }

  void _sync() {
    _hintTimer?.cancel();
    _hint = false;
    if (widget.state == TalibPlayState.loading) {
      _hintTimer = Timer(widget.hintAfter, () {
        if (mounted) setState(() => _hint = true);
      });
    }
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = LanguagePreferenceService.currentLanguage;
    final loading = widget.state == TalibPlayState.loading;
    final s = widget.size;
    final Widget face = loading
        ? SizedBox(
            key: const ValueKey('talib_play_loading'),
            width: s,
            height: s,
            child: Padding(
              padding: EdgeInsets.all(s * 0.14),
              child: CircularProgressIndicator(strokeWidth: s / 12, color: widget.color),
            ),
          )
        : Icon(
            widget.state == TalibPlayState.playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
            key: ValueKey(widget.state),
            size: s,
            color: widget.color,
          );
    final button = IconButton(
      iconSize: s,
      tooltip: loading && _hint ? basicText('loading_audio', lang) : null,
      onPressed: loading ? () {} : widget.onPressed,
      icon: AnimatedSwitcher(duration: const Duration(milliseconds: 160), child: face),
    );
    return Semantics(
      liveRegion: loading,
      label: loading ? basicText('loading_audio', lang) : null,
      child: !widget.showHint
          ? button
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                button,
                AnimatedOpacity(
                  opacity: loading && _hint ? 1 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    basicText('loading_audio', lang),
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
    );
  }
}
