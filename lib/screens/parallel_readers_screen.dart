import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import 'turath_reader_screen.dart';

/// One book and page to open in a pane.
class ReaderPlace {
  const ReaderPlace({required this.bookId, required this.bookName, required this.page});
  final int bookId;
  final String bookName;
  final int page;
}

/// D3 (docs/WINDOWS_DESKTOP_PLAN.md): two passages side by side — a ruling
/// in Zad al-Mustaqni' beside its explanation in al-Rawd. Each pane is the
/// usual Turath reader with its own navigation, so turning a page on one side
/// leaves the other where it is. Side by side on a wide window, one above the
/// other on a phone; the divider can be dragged.
class ParallelReadersScreen extends StatefulWidget {
  const ParallelReadersScreen({super.key, required this.first, required this.second, this.title});

  final ReaderPlace first;
  final ReaderPlace second;
  final String? title;

  @override
  State<ParallelReadersScreen> createState() => _ParallelReadersScreenState();
}

class _ParallelReadersScreenState extends State<ParallelReadersScreen> {
  static const _wide = 720.0;
  static const _minPane = 220.0;
  double _ratio = 0.5;

  Widget _pane(ReaderPlace p) => ClipRect(
        child: Navigator(
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => TurathReaderScreen(bookId: p.bookId, bookName: p.bookName, pageNumber: p.page),
          ),
        ),
      );

  Widget _divider(bool horizontal, ValueChanged<double> onDrag) => MouseRegion(
        cursor: horizontal ? SystemMouseCursors.resizeColumn : SystemMouseCursors.resizeRow,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: horizontal ? (d) => onDrag(d.delta.dx) : null,
          onVerticalDragUpdate: horizontal ? null : (d) => onDrag(d.delta.dy),
          child: Container(
            width: horizontal ? 7 : double.infinity,
            height: horizontal ? double.infinity : 7,
            color: AppColors.background,
            alignment: Alignment.center,
            child: Container(
              width: horizontal ? 1 : 40,
              height: horizontal ? 40 : 1,
              color: AppColors.textMuted.withValues(alpha: 0.45),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final lang = LanguagePreferenceService.currentLanguage;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? basicText('ps_title', lang), maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SafeArea(
        child: LayoutBuilder(builder: (context, box) {
          final horizontal = box.maxWidth >= _wide;
          final extent = (horizontal ? box.maxWidth : box.maxHeight) - 7;
          final first = (extent * _ratio).clamp(_minPane, (extent - _minPane).clamp(_minPane, double.infinity));
          final rtl = Directionality.of(context) == TextDirection.rtl;
          void drag(double d) => setState(() => _ratio = ((first + (horizontal && rtl ? -d : d)) / extent).clamp(0.2, 0.8));
          final a = SizedBox(width: horizontal ? first : null, height: horizontal ? null : first, child: _pane(widget.first));
          final b = Expanded(child: _pane(widget.second));
          return horizontal
              ? Row(children: [a, _divider(true, drag), b])
              : Column(children: [a, _divider(false, drag), b]);
        }),
      ),
    );
  }
}
