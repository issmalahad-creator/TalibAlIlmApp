import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../services/books/offline_book_store.dart';
import '../../theme/app_theme.dart';

/// Search results from the offline books (Phase D2): the passage with the
/// match highlighted, the printed ج/ص and its heading. Keyboard-friendly:
/// Tab walks the results, Enter opens one.
class OfflineHitList extends StatelessWidget {
  final List<OfflineSearchHit> hits;
  final String lang;
  final bool showBook;
  final ValueChanged<OfflineSearchHit> onOpen;

  const OfflineHitList({super.key, required this.hits, required this.lang, required this.onOpen, this.showBook = true});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: hits.length,
      itemBuilder: (context, i) {
        final h = hits[i];
        final ref = [
          if (showBook) h.book.shortTitle,
          if (h.volume != null) '${basicText('bk_vol_short', lang)} ${h.volume}',
          if (h.printedPage != null) '${basicText('bk_page_short', lang)} ${h.printedPage}',
        ].join(' · ');
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            onTap: () => onOpen(h),
            title: Text.rich(
              _highlighted(h),
              textDirection: TextDirection.rtl,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontFamily: 'Amiri', fontSize: 14, height: 1.8, color: AppColors.textDark),
            ),
            subtitle: Text(
              h.heading.isEmpty ? ref : '$ref — ${h.heading}',
              textDirection: TextDirection.rtl,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.primary, fontSize: 11.5, fontWeight: FontWeight.w700),
            ),
          ),
        );
      },
    );
  }

  static TextSpan _highlighted(OfflineSearchHit h) {
    final m = h.match;
    final s = h.snippet;
    if (m == null || m.$1 < 0 || m.$2 > s.length || m.$1 >= m.$2) return TextSpan(text: s);
    return TextSpan(children: [
      TextSpan(text: s.substring(0, m.$1)),
      TextSpan(
        text: s.substring(m.$1, m.$2),
        style: const TextStyle(backgroundColor: Color(0x55E9C46A), fontWeight: FontWeight.w800),
      ),
      TextSpan(text: s.substring(m.$2)),
    ]);
  }
}
