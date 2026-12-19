import 'dart:async';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';
import 'package:flutter_rotation_sensor/flutter_rotation_sensor.dart';

import '../theme/app_theme.dart';
import 'qibla_map_view.dart' show haversineDistanceKm;
import 'qibla_screen.dart' show kaabaLatitude, kaabaLongitude;
import '../widgets/loading_view.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


/// Assumed horizontal field of view of a typical rear phone camera — the
/// `camera` package doesn't expose the real per-device FOV, so this is a
/// documented approximation (same one comparable Qibla-AR apps effectively
/// use), not a guessed-and-forgotten magic number.
const _assumedFovDeg = 60.0;

/// How far to turn to face the qibla: −180..180 degrees, positive = right.
/// Null when the device gives no heading, so "unknown" can't pass for "facing".
double? qiblaTurnDegrees({required double qiblaBearing, required double? heading}) =>
    heading == null ? null : ((qiblaBearing - heading + 540) % 360) - 180;

/// "الواقع المعزز" — camera-background Qibla view (Ismail's request
/// 2026-08-16, strengthened same day, then fixed again same day after he
/// reported two concrete regressions on-device: had to tilt the phone back
/// toward flat/"raise the camera up" for the reading to settle, and the
/// direction was reversed).
///
/// Root cause of both, found by working through the actual rotation math
/// rather than guessing: `flutter_rotation_sensor`'s default `azimuth` is
/// the compass bearing of the phone's TOP edge (its body Y-axis) — correct
/// for the flat-held compass dial (`QiblaScreen`'s `_CompassView`), but
/// wrong for this view. Held vertically like a camera, the top-of-phone
/// axis points mostly toward the sky, so its horizontal component shrinks
/// toward zero — a near-gimbal-lock condition where tiny sensor noise
/// swings the reported azimuth wildly, which only settles once the phone is
/// tilted back toward flat (exactly Ismail's "أرفع الكاميرا" symptom); and
/// using the wrong body axis for "which way the lens points" also explains
/// a heading that reads rotated/reversed from what the user expects.
///
/// The fix: this view computes its own bearing directly from the
/// orientation event's rotation matrix, using the body **-Z axis** (the
/// direction the back camera actually looks) instead of the Y axis. Column
/// 2 of the rotation matrix (`c`, `f`, `i`) is the world-frame
/// representation of the body Z axis — `atan2(-c, -f)` is therefore the
/// compass bearing of the back camera's line of sight. Verified by
/// reproducing the package's own documented default-azimuth formula
/// algebraically from the same matrix before trusting this derivation.
/// Held-vertically, that axis is naturally close to horizontal, so it
/// avoids the gimbal-lock zone entirely instead of requiring the user to
/// compensate by tilting the phone. Falls back to `widget.heading` (the
/// flat-oriented heading `QiblaScreen` computes for the compass tab) if the
/// rotation sensor errors out on a device without a gyroscope — imperfect
/// in this posture, but better than nothing.
///
/// Also from that same research pass:
/// - The marker's screen position is a real FOV-based projection (assumed
///   ~60° horizontal FOV) instead of a linear `diff/90` hack — once the
///   Qibla direction leaves that field of view the glyph is replaced by an
///   edge arrow telling the student which way to turn and by how much,
///   instead of a marker awkwardly clamped at the screen edge.
/// - A low-accuracy banner (reusing the same accuracy tiering as the compass
///   tab) prompts the "figure-8" magnetometer recalibration real compass
///   apps rely on, instead of silently showing a possibly-wrong direction.
class QiblaArView extends StatefulWidget {
  final double latitude;
  final double longitude;
  final double? heading;
  final double? headingAccuracy;
  final double qiblaBearing;

  /// Magnetic declination (degrees east) added to the camera bearing — the
  /// rotation sensor measures from magnetic north. [heading] is already
  /// corrected by `QiblaScreen`.
  final double declination;

  const QiblaArView({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.heading,
    required this.qiblaBearing,
    this.headingAccuracy,
    this.declination = 0,
  });

  @override
  State<QiblaArView> createState() => _QiblaArViewState();
}

class _QiblaArViewState extends State<QiblaArView> with WidgetsBindingObserver {
  CameraController? _controller;
  bool _permissionDenied = false;
  bool _noCamera = false;

  /// True while the camera is starting. Android's permission dialog also
  /// pauses and resumes the app, and that must not start a second camera.
  bool _startingCamera = false;

  StreamSubscription<OrientationEvent>? _orientationSub;
  double? _cameraBearingDeg;
  double? _smoothedPitchDeg;
  double? _pitchBaselineDeg;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
    _initOrientationTracking();
  }

  Future<void> _initCamera() async {
    if (_startingCamera) return;
    _startingCamera = true;
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) setState(() => _noCamera = true);
        return;
      }
      final back = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cameras.first);
      final controller = CameraController(back, ResolutionPreset.medium, enableAudio: false);
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      if (!mounted) return;
      setState(() => _controller = controller);
    } catch (_) {
      if (mounted) setState(() => _permissionDenied = true);
    } finally {
      _startingCamera = false;
    }
  }

  /// Local subscription, deliberately separate from `QiblaScreen`'s own —
  /// that one is tuned for the flat-held compass dial and would carry the
  /// gimbal-lock/wrong-axis problem into this view if reused. Computes both
  /// the camera-facing bearing (see class doc comment for the derivation)
  /// and pitch (for the small vertical nudge) from the same event stream.
  void _initOrientationTracking() {
    try {
      RotationSensor.samplingPeriod = SensorInterval.gameInterval;
      _orientationSub = RotationSensor.orientationStream.listen(
        (event) {
          if (!mounted) return;
          final m = event.rotationMatrix;
          final rawBearingDeg = (atan2(-m.c, -m.f) * 180 / pi + widget.declination) % 360;
          final rawPitchDeg = event.eulerAngles.pitch * 180 / pi;
          setState(() {
            _cameraBearingDeg = _smoothHeading(_cameraBearingDeg, rawBearingDeg, 0.18);
            _pitchBaselineDeg ??= rawPitchDeg;
            _smoothedPitchDeg = (_smoothedPitchDeg ?? rawPitchDeg) + (rawPitchDeg - (_smoothedPitchDeg ?? rawPitchDeg)) * 0.18;
          });
        },
        onError: (_) {
          // Device without a gyroscope/rotation-vector sensor — falls back
          // to widget.heading below; the vertical nudge stays at 0.
        },
      );
    } catch (_) {
      // Package unavailable on this platform build — same fallback.
    }
  }

  /// Exponential smoothing aware that headings wrap at 360°/0° — a naive
  /// average of e.g. 359° and 1° would wrongly produce 180° instead of 0°.
  double _smoothHeading(double? previous, double target, double alpha) {
    if (previous == null) return target;
    final delta = ((target - previous + 540) % 360) - 180;
    var result = (previous + delta * alpha) % 360;
    if (result < 0) result += 360;
    return result;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      final controller = _controller;
      if (controller == null) return;
      setState(() => _controller = null); // stop drawing it before it closes
      controller.dispose();
      _orientationSub?.cancel();
      _orientationSub = null;
    } else if (state == AppLifecycleState.resumed) {
      // The controller is null here: it was closed on the way out.
      if (_controller == null && !_permissionDenied && !_noCamera) _initCamera();
      if (_orientationSub == null) _initOrientationTracking();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _orientationSub?.cancel();
    super.dispose();
  }

  /// Same accuracy tiering `_CompassView` uses on the compass tab — kept
  /// local rather than shared since it only needs a pass/fail banner here.
  String? get _lowAccuracyWarning {
    final acc = widget.headingAccuracy;
    if (acc == null) return null;
    final accDegrees = acc * 180 / pi;
    if (accDegrees < 40) return null;
    return _t('ar2_weak');
  }

  @override
  Widget build(BuildContext context) {
    if (_permissionDenied) {
      return _ArMessage(icon: Icons.no_photography_outlined, text: _t('ar2_need_camera'));
    }
    if (_noCamera) {
      return _ArMessage(icon: Icons.camera_alt_outlined, text: _t('ar2_no_camera'));
    }
    final controller = _controller;
    if (controller == null) {
      return AppLoadingView(icon: Icons.camera_alt_outlined, message: _t('ar2_starting'));
    }

    final distanceKm = haversineDistanceKm(widget.latitude, widget.longitude, kaabaLatitude, kaabaLongitude);
    final effectiveHeading = _cameraBearingDeg ?? widget.heading;
    final turn = qiblaTurnDegrees(qiblaBearing: widget.qiblaBearing, heading: effectiveHeading);
    // No heading means the direction is unknown: say so and draw no direction,
    // never "facing the qibla".
    final hasHeading = turn != null;
    final diff = turn ?? 0.0;
    final facingQibla = hasHeading && diff.abs() < 8;
    final withinFov = diff.abs() <= _assumedFovDeg / 2;

    final pitchDelta = (_smoothedPitchDeg != null && _pitchBaselineDeg != null) ? (_smoothedPitchDeg! - _pitchBaselineDeg!).clamp(-40.0, 40.0) : 0.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final xFraction = (diff / (_assumedFovDeg / 2)).clamp(-1.0, 1.0);
        final offsetX = xFraction * (constraints.maxWidth / 2);
        final offsetY = (pitchDelta / 40.0) * (constraints.maxHeight * 0.12);

        return Stack(
          fit: StackFit.expand,
          children: [
            CameraPreview(controller),
            // "فرش السجادة" (Ismail's 2026-08-21 request) — an original
            // hand-drawn prayer-rug glyph (not a bundled/licensed image,
            // same discipline as every other Qibla graphic in this app),
            // sitting where the ground would be and rotated by [diff] so
            // its mihrab arch always points toward the Kaaba direction —
            // a visual "lay your rug facing this way" cue. Deliberately a
            // flat rotated 2D overlay, not a true ground-plane-anchored
            // 3D placement (this view intentionally avoids ARCore, see the
            // class doc comment), so it doesn't claim more precision than
            // the underlying compass bearing actually has.
            if (hasHeading) Positioned(
              bottom: 92,
              left: constraints.maxWidth / 2 - 46,
              child: Transform.rotate(
                angle: diff * pi / 180,
                child: CustomPaint(size: const Size(92, 92), painter: _PrayerRugPainter(color: facingQibla ? AppColors.primary : const Color(0xFFD9A441))),
              ),
            ),
            if (hasHeading && withinFov)
              Positioned(
                top: constraints.maxHeight * 0.35 - offsetY,
                left: constraints.maxWidth / 2 + offsetX - 32,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.85),
                    border: Border.all(color: facingQibla ? Colors.white : const Color(0xFFD9A441), width: 3),
                    boxShadow: [BoxShadow(color: (facingQibla ? AppColors.primary : const Color(0xFFD9A441)).withValues(alpha: 0.6), blurRadius: 14, spreadRadius: 2)],
                  ),
                  child: const Icon(Icons.mosque, color: Colors.white, size: 30),
                ),
              )
            else if (hasHeading)
              Positioned(
                top: constraints.maxHeight * 0.35 - 26,
                left: diff > 0 ? constraints.maxWidth - 60 : 12,
                child: _TurnArrow(turnRight: diff > 0, degrees: diff.abs().round()),
              ),
            if (_lowAccuracyWarning != null)
              Positioned(
                top: 12,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(color: Colors.redAccent.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(12)),
                  child: Text(_lowAccuracyWarning!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
                ),
              ),
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  children: [
                    Text(
                      !hasHeading
                          ? _t('qb_no_compass')
                          : facingQibla
                          ? _t('qb_facing')
                          : withinFov
                              ? _t('ar2_center')
                              : _t('ar2_turn').replaceAll('{side}', _t(diff > 0 ? 'ar2_right' : 'ar2_left')),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: facingQibla ? AppColors.primaryLight : Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(_t('ar2_distance').replaceAll('{km}', distanceKm.toStringAsFixed(0)), style: const TextStyle(fontSize: 11, color: Colors.white70)),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Off-screen guidance shown once the Qibla direction leaves the assumed
/// camera field of view — tells the student which way to turn and by how
/// much, instead of a marker awkwardly pinned to the screen edge.
class _TurnArrow extends StatelessWidget {
  final bool turnRight;
  final int degrees;
  const _TurnArrow({required this.turnRight, required this.degrees});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(14)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(turnRight ? Icons.chevron_right : Icons.chevron_left, color: const Color(0xFFD9A441), size: 34),
          Text('$degrees°', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
        ],
      ),
    );
  }
}

/// Public wrapper around `_PrayerRugPainter` so `QiblaScreen`'s AR-help
/// dialog can show the same original glyph it explains, instead of
/// duplicating the drawing code.
class PrayerRugGlyph extends StatelessWidget {
  final Color color;
  final double size;
  const PrayerRugGlyph({super.key, required this.color, this.size = 92});

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size(size, size), painter: _PrayerRugPainter(color: color));
}

/// Original prayer-rug glyph, hand-drawn with `Canvas` — a rounded
/// rectangle body with a decorative double border and a mihrab-arch niche
/// at the top (the pointed shape a real prayer rug's design faces toward
/// the qibla), so its orientation reads clearly once rotated.
class _PrayerRugPainter extends CustomPainter {
  final Color color;
  const _PrayerRugPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final bodyRect = Rect.fromLTWH(w * 0.12, h * 0.28, w * 0.76, h * 0.68);
    final bodyRRect = RRect.fromRectAndRadius(bodyRect, const Radius.circular(6));

    final fill = Paint()..color = color.withValues(alpha: 0.22);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..color = color;
    final innerStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = color.withValues(alpha: 0.7);

    canvas.drawRRect(bodyRRect, fill);
    canvas.drawRRect(bodyRRect, stroke);
    canvas.drawRRect(bodyRRect.deflate(6), innerStroke);

    // Mihrab arch — a rounded-top niche at the rug's head end, pointing
    // toward whichever way the whole glyph is rotated.
    final archWidth = w * 0.4;
    final archLeft = (w - archWidth) / 2;
    final archTop = h * 0.02;
    final archBottom = h * 0.3;
    final archPath = Path()
      ..moveTo(archLeft, archBottom)
      ..lineTo(archLeft, archTop + archWidth / 2)
      ..arcToPoint(Offset(archLeft + archWidth, archTop + archWidth / 2), radius: Radius.circular(archWidth / 2), clockwise: true)
      ..lineTo(archLeft + archWidth, archBottom);
    canvas.drawPath(archPath, fill);
    canvas.drawPath(archPath, stroke);
  }

  @override
  bool shouldRepaint(covariant _PrayerRugPainter oldDelegate) => oldDelegate.color != color;
}

class _ArMessage extends StatelessWidget {
  final IconData icon;
  final String text;
  const _ArMessage({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: AppColors.textMuted),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}
