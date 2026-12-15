import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/daily_benefit_service.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import 'feedback/light_trail.dart';

/// Contextual loading state for a screen's initial async load — Ismail's
/// 2026-08-16 request ("الصفحة فارغة... اعمل واجهة تحميل كي يحس المستخدم أن
/// النظام يعمل وليس تالف"), upgraded in IF-2 (2026-09-27) to the timing
/// rules of docs/architecture/INTERACTION_FEEDBACK_ARCHITECTURE.md §3:
///
/// | elapsed | shown |
/// |---|---|
/// | < 300 ms | nothing (a fast load must never *look* like loading) |
/// | ≥ 300 ms | the screen's icon, breathing, + the gold light trail |
/// | ≥ 800 ms | the contextual [message] ("جاري فتح الكتاب…", never "Loading") |
/// | ≥ 2 s | «مرافق الانتظار» (§6): one short sourced benefit — hadith, dhikr, |
/// |  | ayah or faida — that vanishes the moment the load ends |
///
/// Same API as before, so every screen using it gets the new behaviour.
/// No spinner in the middle of an empty page: the light trail is the app's
/// one "working" mark, shared with the brand splash.
class AppLoadingView extends StatefulWidget {
  final IconData icon;
  final String message;

  /// Overridable for tests; production uses the §3 thresholds.
  final Duration revealAfter;
  final Duration messageAfter;
  final Duration companionAfter;

  /// Off where nothing may sit beside the content (e.g. over the mushaf).
  final bool companion;

  /// Longest benefit the companion shows — a long text is skipped, not cut.
  static const companionMaxChars = 220;

  const AppLoadingView({
    super.key,
    required this.icon,
    required this.message,
    this.revealAfter = const Duration(milliseconds: 300),
    this.messageAfter = const Duration(milliseconds: 800),
    this.companionAfter = const Duration(seconds: 2),
    this.companion = true,
  });

  @override
  State<AppLoadingView> createState() => _AppLoadingViewState();
}

class _AppLoadingViewState extends State<AppLoadingView> with SingleTickerProviderStateMixin {
  // Created only when we actually reveal — a fast load costs no animation.
  AnimationController? _loop;
  Timer? _revealTimer;
  Timer? _messageTimer;
  Timer? _companionTimer;
  bool _revealed = false;
  bool _showMessage = false;
  DailyBenefit? _benefit;

  @override
  void initState() {
    super.initState();
    _revealTimer = Timer(widget.revealAfter, () {
      if (!mounted) return;
      _loop = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat();
      setState(() => _revealed = true);
    });
    _messageTimer = Timer(widget.messageAfter, () {
      if (mounted) setState(() => _showMessage = true);
    });
    if (widget.companion) {
      // Only a wait this long costs anything: a fast load never asks.
      _companionTimer = Timer(widget.companionAfter, () async {
        try {
          final b = await DailyBenefitService.instance.next(maxChars: AppLoadingView.companionMaxChars);
          if (mounted) setState(() => _benefit = b);
        } catch (_) {
          // No benefit is fine — the wait still shows its message.
        }
      });
    }
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    _messageTimer?.cancel();
    _companionTimer?.cancel();
    _loop?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loop = _loop;
    if (!_revealed || loop == null) {
      // Occupies the space silently; semantics still announce the wait.
      return Semantics(label: widget.message, liveRegion: true, child: const SizedBox.expand());
    }
    return Semantics(
      label: widget.message,
      liveRegion: true,
      child: LayoutBuilder(
        builder: (context, box) {
          // A loader squeezed into a small slot keeps to its mark + message.
          final roomy = box.maxHeight >= 360 && box.maxWidth >= 260;
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 260),
                builder: (context, fade, child) => Opacity(opacity: fade, child: child),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: loop,
                      builder: (context, child) {
                        // One slow breath per loop (calm, not busy).
                        final v = 0.5 - 0.5 * math.cos(loop.value * 2 * math.pi);
                        return Opacity(
                          opacity: 0.6 + 0.4 * v,
                          child: Transform.scale(scale: 0.95 + 0.05 * v, child: child),
                        );
                      },
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                        child: Icon(widget.icon, size: 30, color: AppColors.primaryDark),
                      ),
                    ),
                    const SizedBox(height: 18),
                    LightTrail(animation: loop, passes: 2),
                    const SizedBox(height: 14),
                    AnimatedOpacity(
                      opacity: _showMessage ? 1 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        widget.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13, color: AppColors.textMuted, fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (_benefit != null && roomy) _WaitingCompanion(benefit: _benefit!),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// «مرافق الانتظار» — a long wait becomes a moment of benefit. Sourced
/// from the app's own `daily_benefits.json`; never repeats recent picks
/// (`DailyBenefitService`); gone the moment the load finishes.
class _WaitingCompanion extends StatelessWidget {
  final DailyBenefit benefit;
  const _WaitingCompanion({required this.benefit});

  @override
  Widget build(BuildContext context) {
    final b = benefit;
    final lang = LanguagePreferenceService.currentLanguage;
    return TweenAnimationBuilder<double>(
      key: const ValueKey('waiting_companion'),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 8 * (1 - t)), child: child),
      ),
      child: Container(
        margin: const EdgeInsets.only(top: 22),
        constraints: const BoxConstraints(maxWidth: 420),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kLightTrailGold.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_rounded, size: 15, color: kLightTrailGold),
                const SizedBox(width: 6),
                Text(
                  basicText('benefit_kind_${b.kind}', lang),
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              b.text,
              textDirection: TextDirection.rtl,
              textAlign: b.isAyah ? TextAlign.center : TextAlign.start,
              style: b.isAyah
                  ? AppTextStyles.quranBody.copyWith(fontSize: 18)
                  : const TextStyle(fontFamily: 'Amiri', fontSize: 15, height: 1.75, color: AppColors.textDark),
            ),
            const SizedBox(height: 6),
            Text(
              b.source,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
