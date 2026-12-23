import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/quran_audio/everyayah_provider.dart';
import 'package:talib_alilm_app/widgets/khatm/khatm_goal_card_3d.dart';

/// FIX_PLAN RDR-P1 and RDR-P2.
void main() {
  group('Warsh reciter (RDR-P1)', () {
    final provider = EveryAyahProvider();

    test('points at a real EveryAyah sub-folder, not data/warsh/', () {
      final warsh = provider.reciters().where((r) => r.id.startsWith('warsh')).toList();
      expect(warsh, hasLength(1));
      expect(
        provider.ayahAudioUrl(reciterId: warsh.single.id, surah: 1, ayah: 1),
        'https://everyayah.com/data/warsh/warsh_ibrahim_aldosary_128kbps/001001.mp3',
      );
      expect(warsh.single.nameAr, contains('ورش'));
    });

    test('the id is one folder name, so downloads stay one folder per reciter', () {
      for (final r in provider.reciters()) {
        expect(r.id.contains('/'), isFalse, reason: r.id);
      }
    });

    test('other reciters keep their URL', () {
      expect(
        provider.ayahAudioUrl(reciterId: 'Alafasy_128kbps', surah: 2, ayah: 255),
        'https://everyayah.com/data/Alafasy_128kbps/002255.mp3',
      );
    });
  });

  group('khatmHintIsRecordable (RDR-P2)', () {
    // juzʼ 1–5 ≈ pages 1–101, recorded up to page 40
    bool can(int page) => khatmHintIsRecordable(start: 1, end: 101, recorded: 40, page: page);

    test('a page outside the khatma is not offered', () => expect(can(500), isFalse));
    test('a page behind the recorded one is not offered', () => expect(can(30), isFalse));
    test('the recorded page itself is not offered', () => expect(can(40), isFalse));
    test('a page ahead inside the khatma is offered', () => expect(can(55), isTrue));
    test('the last page is offered', () => expect(can(101), isTrue));
    test('a khatma that starts mid-mushaf', () {
      expect(khatmHintIsRecordable(start: 302, end: 401, recorded: 301, page: 302), isTrue);
      expect(khatmHintIsRecordable(start: 302, end: 401, recorded: 301, page: 300), isFalse);
    });
  });
}
