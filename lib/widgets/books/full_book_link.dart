import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../screens/turath_reader_screen.dart';
import '../../services/books/offline_book_store.dart';
import '../../services/language_preference_service.dart';

/// Under an excerpt section the app already had (Madarij part 1, Zad vol. 1):
/// «اقرأ هذا الموضع في الكتاب كاملًا», opening the full book at the page where
/// the section starts (Phase D2: the excerpts become anchors into the full
/// book, no second copy). Hidden when no exact anchor was found.
///
/// The reader reads the offline pack when it is on the device, and turath.io
/// otherwise; the page id is the same.
class FullBookLink extends StatelessWidget {
  final String bookKey;

  /// 1-based position of the section in its excerpt.
  final int sectionOrder;

  const FullBookLink({super.key, required this.bookKey, required this.sectionOrder});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<OfflineBook?>(
      future: OfflineBookStore.instance.byKey(bookKey),
      builder: (context, snap) {
        final book = snap.data;
        final i = sectionOrder - 1;
        final pg = book == null || i < 0 || i >= book.excerptAnchors.length ? null : book.excerptAnchors[i];
        if (book == null || pg == null) return const SizedBox.shrink();
        final lang = LanguagePreferenceService.currentLanguage;
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TurathReaderScreen(bookId: book.bookId, bookName: book.shortTitle, pageNumber: pg)),
            ),
            icon: const Icon(Icons.menu_book_rounded),
            label: Text(basicText('bk_read_full_book', lang)),
          ),
        );
      },
    );
  }
}
