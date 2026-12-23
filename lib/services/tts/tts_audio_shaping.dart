/// Shapes each generated chunk so that chunks played back to back sound like
/// one continuous reading (2026-12-17, «القراءة سلسة»).
///
/// Before: every chunk kept 80 ms of silence at each end whatever came next,
/// so a comma, a full stop and a cut between two words all got the same
/// 160 ms gap, plus the player's own start-up delay. Now each chunk keeps a
/// short natural edge, fades in and out over a few milliseconds (no click at
/// the joins), and ends with a pause sized by its last mark — the way a
/// human reader breathes longer after a full stop than after a comma.
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// Silence after a chunk, by how the chunk ends.
int trailingPauseMs(String chunk) {
  final t = chunk.trimRight();
  if (t.isEmpty) return 0;
  final last = t[t.length - 1];
  switch (last) {
    case '.':
    case '!':
    case '؟':
    case '?':
      return 420;
    case '؛':
    case ':':
      return 300;
    case ')':
      return 250;
    case '،':
    case ',':
      return 200;
    default:
      return 120;
  }
}

/// Trims leading/trailing silence (RMS over 20 ms windows), keeps a short
/// natural edge, fades the edges and appends [pauseMs] of silence.
Float32List shapeChunkAudio(
  Float32List samples, {
  required int sampleRate,
  int pauseMs = 0,
  double threshold = 0.01,
  int keepLeadMs = 30,
  int keepTailMs = 40,
  int fadeMs = 6,
}) {
  if (samples.isEmpty) return samples;

  final windowSize = (0.020 * sampleRate).round().clamp(1, samples.length);

  double windowRms(int windowStart) {
    final windowEnd = math.min(windowStart + windowSize, samples.length);
    if (windowEnd <= windowStart) return 0;
    var sumSquares = 0.0;
    for (var i = windowStart; i < windowEnd; i++) {
      sumSquares += samples[i] * samples[i];
    }
    return math.sqrt(sumSquares / (windowEnd - windowStart));
  }

  var start = 0;
  while (start < samples.length && windowRms(start) < threshold) {
    start += windowSize;
  }
  start = math.min(start, samples.length);

  var end = samples.length;
  while (end > start && windowRms(math.max(0, end - windowSize)) < threshold) {
    end -= windowSize;
  }
  end = end.clamp(start, samples.length);

  // Completely silent: keep the original rather than an empty file.
  if (start >= end) return samples;

  final from = math.max(0, start - (keepLeadMs / 1000 * sampleRate).round());
  final to = math.min(
    samples.length,
    end + (keepTailMs / 1000 * sampleRate).round(),
  );
  final voiced = to - from;
  final pause = math.max(0, (pauseMs / 1000 * sampleRate).round());

  final out = Float32List(voiced + pause);
  out.setRange(0, voiced, samples, from);

  final fade = math.min((fadeMs / 1000 * sampleRate).round(), voiced ~/ 2);
  for (var i = 0; i < fade; i++) {
    final g = i / fade;
    out[i] *= g;
    out[voiced - 1 - i] *= g;
  }
  return out;
}
