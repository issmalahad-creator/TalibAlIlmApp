import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/basic_translations.dart';
import '../models/turath_models.dart';
import '../repositories/turath_repository.dart';
import '../services/screen_awake.dart';
import '../services/language_preference_service.dart';
import '../services/text_scale_preference_service.dart';
import '../services/tts/text_sources/turath_text_source.dart';
import '../services/tts/tts_voice_registry.dart';
import '../theme/app_theme.dart';
import '../utils/study_annotation_anchor.dart';
import '../widgets/annotated_page_text.dart';
import '../widgets/audio_reader_view.dart';
import '../widgets/reading_keys.dart';
import '../utils/open_link.dart';
import 'desktop/desktop_library_screen.dart';
import '../services/books/offline_book_store.dart';
import 'turath_book_search_screen.dart';
import '../utils/digits.dart';
import '../repositories/page_links_repository.dart';
import '../services/books/book_tree.dart';
import 'knowledge/fiqh_tree_screen.dart';
import 'knowledge/tashjeer_screen.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


/// The real reader (Phase 79.6/79.7) — RTL, real page text, page
/// navigation, font size (reuses `TextScalePreferenceService`, the exact
/// preference every other reading screen in this app already shares —
/// not a parallel system, per Ismail's own reuse discipline), and a
/// simple local night-mode toggle (same per-screen-local pattern
/// `quran_reading_screen.dart` already uses for the same concept).
class TurathReaderScreen extends StatefulWidget {
  final int bookId;
  final String bookName;
  final int pageNumber;

  /// From a notebook deep-link: after the page renders, scroll this
  /// annotation into view and pulse it (Phase 79 `79-sa-D`).
  final int? focusAnnotationId;

  /// From "أعد ربطها" on an orphan annotation (`79-sa-E`): open straight
  /// into re-select mode for this annotation.
  final int? editRangeAnnotationId;

  const TurathReaderScreen({
    super.key,
    required this.bookId,
    required this.bookName,
    required this.pageNumber,
    this.focusAnnotationId,
    this.editRangeAnnotationId,
  });

  @override
  State<TurathReaderScreen> createState() => _TurathReaderScreenState();
}

enum _PageStatus { loading, success, notFound, error }

class _TurathReaderScreenState extends State<TurathReaderScreen> {
  final _repo = TurathRepository();
  final _scrollController = ScrollController();
  final _textKey = GlobalKey();
  late int _pageNumber = widget.pageNumber;
  _PageStatus _status = _PageStatus.loading;
  TurathPage? _page;
  String _normText = '';
  List<ResolvedAnnotation> _resolved = const [];
  int? _pulseAnnotationId;
  late int? _editRangeId = widget.editRangeAnnotationId; // highlight whose range the user is re-selecting
  bool _nightMode = false;

  /// True while a non-collapsed text selection exists — freezes the page
  /// scroll so selection-handle drags stay smooth.
  bool _selectionActive = false;
  bool _isFavoritePage = false;

  /// «قلم التظليل»: a finger stroke paints a highlight (no long-press, no
  /// handles). Off by default — normal selection is what copying needs.
  bool _penMode = false;

  /// The colour a one-tap / pen highlight uses — the last one picked.
  String _penColor = StudyAnnotationColors.benefit;
  static const _penColorPref = 'turath_pen_color';

  @override
  void initState() {
    super.initState();
    ScreenAwake.acquire();
    SharedPreferences.getInstance().then((p) {
      final c = p.getString(_penColorPref);
      if (c != null && StudyAnnotationColors.all.contains(c) && mounted) setState(() => _penColor = c);
    }).catchError((Object _) {});
    _load();
    _repo.offlineBook(widget.bookId).then((b) {
      if (mounted && b != null) setState(() => _offline = b);
    });
  }

  /// D2: set when this book is an offline pack on this device (no network;
  /// page ids may have gaps; a Shamela link per page).
  OfflineBook? _offline;

  /// D3: the tree nodes that cite this page («في التشجيرات»).
  List<PageLink> _treeLinks = const [];

  /// Desktop shell (D1): names the tab after this book while it is open.
  DesktopTabScope? _tabScope;
  Object? _tabTitleToken;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_tabTitleToken == null) {
      _tabScope = DesktopTabScope.maybeOf(context);
      _tabTitleToken = _tabScope?.push(widget.bookName);
    }
  }

  @override
  void dispose() {
    final token = _tabTitleToken;
    if (token != null) _tabScope?.remove(token);
    ScreenAwake.release();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _status = _PageStatus.loading);
    final TurathPage page;
    try {
      page = await _repo.getPage(widget.bookId, _pageNumber);
    } catch (_) {
      if (mounted) setState(() => _status = _PageStatus.error);
      return;
    }
    if (!mounted) return;
    // Render the page NOW. Everything after this point is best-effort and
    // must never keep the reader on the spinner or discard the page
    // (favourites, study-annotation re-anchoring, last-read).
    setState(() {
      _page = page;
      _normText = normalizePageText(page.text);
      _resolved = const [];
      _pulseAnnotationId = null;
      _status = _PageStatus.success;
    });
    unawaited(_repo.saveLastRead(widget.bookId, widget.bookName, _pageNumber));
    _loadTreeLinks();
    _loadPageExtras();
  }

  Future<void> _loadTreeLinks() async {
    final pg = _pageNumber;
    try {
      final links = await PageLinksRepository().at(widget.bookId, pg);
      if (mounted && pg == _pageNumber) setState(() => _treeLinks = links);
    } catch (_) {
      if (mounted) setState(() => _treeLinks = const []);
    }
  }

  void _openTreeLink(PageLink l) {
    final Widget screen = switch (l.kind) {
      PageLinkKind.tashjeer => TashjeerScreen(asset: l.asset, focusId: l.open),
      PageLinkKind.fiqhChapter => FiqhTreeScreen(asset: l.asset, openChapterId: l.nodeId),
      PageLinkKind.fiqhMasala => FiqhTreeScreen(asset: l.asset, openChapterId: l.open, openMasalaId: l.nodeId),
    };
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  /// D3: the offline book's own contents as a tree, opened at the branch
  /// that holds this page.
  Future<void> _openBookTree() async {
    final book = _offline;
    if (book == null) return;
    final tree = await BookTree.load(book);
    if (tree == null || !mounted) return;
    final here = tree.root.children.lastWhere((n) => (n.pg ?? 0) <= _pageNumber, orElse: () => tree.root);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TashjeerScreen(asset: tree.id, tree: tree, focusId: here.children.isEmpty ? null : here.id)),
    );
  }

  Future<void> _loadPageExtras() async {
    try {
      final fav = await _repo.isFavoritePage(widget.bookId, _pageNumber);
      if (mounted) setState(() => _isFavoritePage = fav);
    } catch (_) {/* non-fatal */}
    await _reloadAnnotations();
    _maybeFocusAnnotation();
  }

  /// Notebook deep-link: once the target page's annotations are resolved,
  /// scroll the requested one into view and pulse it briefly. Best-effort —
  /// the scroll offset is estimated with a `TextPainter` at the real layout
  /// width (needs a real-device check, risk R3).
  void _maybeFocusAnnotation() {
    final id = widget.focusAnnotationId;
    if (id == null || _pulseAnnotationId != null) return;
    final match = _resolved.where((r) => r.annotation.id == id && r.resolved.drawable);
    if (match.isEmpty) return;
    final start = match.first.resolved.start!;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final textBox = _textKey.currentContext?.findRenderObject() as RenderBox?;
      if (textBox != null && _scrollController.hasClients) {
        final scrollBox = context.findRenderObject() as RenderBox?;
        final topInView = scrollBox == null ? 0.0 : textBox.localToGlobal(Offset.zero, ancestor: scrollBox).dy;
        final style = TextStyle(fontFamily: 'Amiri', fontFamilyFallback: kArabicFallbackFonts, fontSize: 16 * TextScalePreferenceService.scaleNotifier.value, height: 2.0);
        final tp = TextPainter(
          text: TextSpan(text: _normText, style: style),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
        )..layout(maxWidth: textBox.size.width);
        final caretDy = tp.getOffsetForCaret(TextPosition(offset: start.clamp(0, _normText.length)), Rect.zero).dy;
        final target = _scrollController.offset + topInView + caretDy - 140;
        _scrollController.animateTo(
          target.clamp(0.0, _scrollController.position.maxScrollExtent),
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
        );
      }
      setState(() => _pulseAnnotationId = id);
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (mounted) setState(() => _pulseAnnotationId = null);
      });
    });
  }

  Future<void> _reloadAnnotations() async {
    try {
      final resolved = await _repo.resolvedAnnotationsForPage(widget.bookId, _pageNumber, _normText);
      if (mounted) setState(() => _resolved = resolved);
    } catch (_) {/* highlights are optional — a failure here must not break the page */}
  }

  Future<void> _toggleFavoritePage() async {
    await _repo.toggleFavoritePage(widget.bookId, widget.bookName, _pageNumber);
    if (!mounted) return;
    setState(() => _isFavoritePage = !_isFavoritePage);
  }

  void _openBookSearch() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => TurathBookSearchScreen(bookId: widget.bookId, bookName: widget.bookName)));
  }

  /// Next/previous page: offline books skip the ids their edition lacks.
  Future<void> _step(int step) async {
    final target = await _repo.adjacentPage(widget.bookId, _pageNumber, step);
    if (target != null && mounted) _goToPage(target);
  }

  void _goToPage(int page) {
    if (page < 1) return;
    setState(() => _pageNumber = page);
    _load();
  }

  // ---- Study annotations (Phase 79 «علامات الدراسة» / Phase B + C) ----

  List<PageHighlight> _pageHighlights() => [
        for (final r in _resolved)
          if (r.resolved.drawable && !r.annotation.isPageLevel)
            PageHighlight(
              annotationId: r.annotation.id,
              start: r.resolved.start!,
              end: r.resolved.end!,
              colorKey: r.annotation.colorKey,
            ),
      ];

  /// Page notes on the current page (coloured notes attached to the whole
  /// page, not a text span). Derived from `_resolved` so it stays in sync.
  List<StudyAnnotation> get _pageNotes =>
      [for (final r in _resolved) if (r.annotation.isPageLevel) r.annotation];

  /// Create a new page note, or view/edit an existing one. The durable
  /// alternative to highlighting — a colour + a note, attached to the page.
  Future<void> _openPageNoteSheet(String lang, {StudyAnnotation? existing}) async {
    if (existing != null) {
      // an existing note reuses the shared annotation sheet (recolour /
      // edit note / delete) — identical affordances to a highlight.
      await _openAnnotationSheet(existing.id, lang);
      return;
    }
    final catalog = await _repo.catalogBook(widget.bookId);
    if (!mounted) return;
    final noteController = TextEditingController();
    var chosenColor = StudyAnnotationColors.benefit;
    var saving = false;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
            20, 4, 20, MediaQuery.of(sheetContext).viewInsets.bottom + 20),
        child: StatefulBuilder(
          builder: (sheetContext, setSheetState) => SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(basicText('turath_page_note_action', lang),
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(
                  '${widget.bookName} · ${basicText('turath_page_short', lang)} $_pageNumber',
                  style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                ),
                const SizedBox(height: 14),
                Text(basicText('turath_highlight_pick_color', lang),
                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final key in StudyAnnotationColors.all)
                      GestureDetector(
                        onTap: () => setSheetState(() => chosenColor = key),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppColors.studyAnnotation(key).$3,
                            shape: BoxShape.circle,
                            border: key == chosenColor
                                ? Border.all(color: AppColors.textDark, width: 2.5)
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(basicText('turath_page_note_body_label', lang),
                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                const SizedBox(height: 6),
                TextField(
                  controller: noteController,
                  textDirection: TextDirection.rtl,
                  autofocus: true,
                  maxLines: 5,
                  minLines: 3,
                  decoration: InputDecoration(hintText: basicText('turath_note_hint', lang)),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: saving ? null : () => Navigator.pop(sheetContext),
                        child: Text(basicText('cancel_action', lang)),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: saving
                            ? null
                            : () async {
                                if (noteController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(sheetContext).showSnackBar(SnackBar(
                                      content: Text(basicText('turath_page_note_empty', lang))));
                                  return;
                                }
                                setSheetState(() => saving = true);
                                await _repo.addPageNote(
                                  bookId: widget.bookId,
                                  pageNumber: _pageNumber,
                                  volume: _page?.volume,
                                  colorKey: chosenColor,
                                  noteBody: noteController.text.trim(),
                                  bookName: widget.bookName,
                                  authorName: catalog?.authorName,
                                );
                                if (sheetContext.mounted) Navigator.pop(sheetContext);
                                await _reloadAnnotations();
                              },
                        child: Text(basicText('save_action', lang)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Chips for `PageMarksBar` — a reliable way to open an annotation even
  /// where a tap on the highlighted text doesn't register (risk R2).
  List<(int, String, String)> _pageMarks(String lang) {
    final out = <(int, String, String)>[];
    for (final r in _resolved) {
      final a = r.annotation;
      final raw = (a.isPageLevel ? (a.noteBody ?? '') : (a.selectedText ?? '')).trim();
      final label = raw.isEmpty
          ? _annotationTypeLabel(a.noteType, lang)
          : (raw.length <= 24 ? raw : '${raw.substring(0, 24)}…');
      out.add((a.id, a.colorKey, label));
    }
    return out;
  }

  /// The create flow (Phase C). `selectedText` is the AUTHORITATIVE full
  /// string the user selected (from `selection.textInside(value.text)`, not
  /// re-sliced from an offset — that was losing everything after the first
  /// space). Pick a colour, optionally write a note, then ONE save — nothing
  /// is written until the user taps حفظ.
  Future<void> _setPenColor(String c) async {
    setState(() => _penColor = c);
    try {
      await (await SharedPreferences.getInstance()).setString(_penColorPref, c);
    } catch (_) {}
  }

  /// One tap = saved (Ismail 2026-10-22: «في جهد في التظليل… أصلح»): the
  /// highlight is stored straight away in [colorKey]; a snackbar offers
  /// «تراجع». [withNote] then opens the small note field on it.
  Future<void> _quickHighlight(String selectedText, int? charStartHint, String colorKey, String lang,
      {bool withNote = false}) async {
    final selected = selectedText.trim();
    if (selected.isEmpty) return;
    HapticFeedback.lightImpact();
    if (colorKey != _penColor) _setPenColor(colorKey);
    final catalog = await _repo.catalogBook(widget.bookId);
    final id = await _repo.addAnnotation(
      bookId: widget.bookId,
      pageNumber: _pageNumber,
      volume: _page?.volume,
      normalizedPageText: _normText,
      selectedText: selectedText,
      charStartHint: charStartHint,
      colorKey: colorKey,
      noteType: colorKey,
      noteBody: '',
      bookName: widget.bookName,
      authorName: catalog?.authorName,
    );
    await _reloadAnnotations();
    if (!mounted) return;
    if (withNote) {
      await _quickNote(id, colorKey, lang);
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        duration: const Duration(seconds: 3),
        content: Text(basicText('turath_highlight_saved', lang)),
        action: SnackBarAction(
          label: basicText('undo_action', lang),
          onPressed: () async {
            await _repo.deleteAnnotation(id);
            await _reloadAnnotations();
          },
        ),
      ));
  }

  /// A small note field on a fresh highlight — saved on its own when the
  /// sheet closes (no «حفظ» to remember).
  Future<void> _quickNote(int annotationId, String colorKey, String lang) async {
    final controller = TextEditingController();
    final accent = AppColors.studyAnnotation(colorKey).$3;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 16, MediaQuery.of(sheetContext).viewInsets.bottom + 14),
        child: TextField(
          controller: controller,
          autofocus: true,
          textDirection: TextDirection.rtl,
          minLines: 2,
          maxLines: 5,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            hintText: basicText('turath_note_hint', lang),
            prefixIcon: Icon(Icons.sticky_note_2_rounded, color: accent),
            suffixIcon: IconButton(
              icon: Icon(Icons.check_circle_rounded, color: accent),
              onPressed: () => Navigator.pop(sheetContext),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
    );
    final body = controller.text.trim();
    controller.dispose();
    if (body.isEmpty) return;
    await _repo.updateAnnotationNote(annotationId, noteType: colorKey, noteBody: body);
    await _reloadAnnotations();
  }

  String _annotationTypeLabel(String? type, String lang) {
    switch (type) {
      case 'explain':
        return basicText('turath_annotation_type_explain', lang);
      case 'memorize':
        return basicText('turath_annotation_type_memorize', lang);
      case 'important':
        return basicText('turath_annotation_type_important', lang);
      case 'question':
        return basicText('turath_annotation_type_question', lang);
      case 'correction':
        return basicText('turath_annotation_type_correction', lang);
      case 'benefit':
      default:
        return basicText('turath_annotation_type_benefit', lang);
    }
  }

  Future<void> _openAnnotationSheet(int id, String lang) async {
    final match = _resolved.where((r) => r.annotation.id == id);
    if (match.isEmpty) return;
    final ann = match.first.annotation;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) {
        final (_, _, accent) = AppColors.studyAnnotation(ann.colorKey);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(width: 12, height: 12, decoration: BoxDecoration(color: accent, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(
                      _annotationTypeLabel(ann.noteType, lang),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    Text(basicText('turath_annotation_sheet_title', lang), style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                if (!ann.isPageLevel)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      '"${ann.selectedText}"',
                      textDirection: TextDirection.rtl,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontFamily: 'Amiri', fontSize: 14, height: 1.7),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  ann.hasNote ? ann.noteBody! : basicText('turath_annotation_no_note', lang),
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: ann.hasNote ? AppColors.textDark : AppColors.textMuted,
                    fontStyle: ann.hasNote ? FontStyle.normal : FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 16),
                Text(basicText('turath_annotation_change_color', lang), style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final key in StudyAnnotationColors.all)
                      GestureDetector(
                        onTap: () async {
                          await _repo.recolorAnnotation(id, key);
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                          await _reloadAnnotations();
                        },
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: AppColors.studyAnnotation(key).$3,
                            shape: BoxShape.circle,
                            border: key == ann.colorKey ? Border.all(color: AppColors.textDark, width: 2) : null,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: Text(basicText('turath_annotation_edit_note', lang)),
                        onPressed: () async {
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                          await _editAnnotationNote(ann, lang);
                        },
                      ),
                    ),
                    // "edit range" only makes sense for a text highlight —
                    // a page note has no span to resize.
                    if (!ann.isPageLevel) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.straighten_rounded, size: 18),
                          label: Text(basicText('turath_annotation_edit_range', lang)),
                          onPressed: () {
                            if (sheetContext.mounted) Navigator.pop(sheetContext);
                            setState(() => _editRangeId = id);
                          },
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.textMuted),
                  label: Text(basicText('turath_annotation_delete', lang)),
                  onPressed: () async {
                    await _repo.deleteAnnotation(id);
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                    await _reloadAnnotations();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Confirm the new range for the highlight being edited (`_editRangeId`),
  /// from a fresh selection. Same authoritative-string rule as create.
  Future<void> _confirmEditRange(String selectedText, int? charStartHint, String lang) async {
    final id = _editRangeId;
    if (id == null || selectedText.trim().isEmpty) return;
    await _repo.updateAnnotationRange(id, normalizedPageText: _normText, selectedText: selectedText, charStartHint: charStartHint);
    if (!mounted) return;
    setState(() => _editRangeId = null);
    await _reloadAnnotations();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(basicText('turath_range_updated_toast', lang)), duration: const Duration(seconds: 2)),
      );
    }
  }

  Future<void> _editAnnotationNote(StudyAnnotation ann, String lang) async {
    final controller = TextEditingController(text: ann.noteBody ?? '');
    final newText = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(basicText('turath_annotation_edit_note', lang)),
        content: TextField(controller: controller, textDirection: TextDirection.rtl, autofocus: true, maxLines: 4, decoration: InputDecoration(hintText: basicText('turath_note_hint', lang))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(basicText('cancel_action', lang))),
          TextButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: Text(basicText('save_action', lang))),
        ],
      ),
    );
    if (newText == null) return;
    await _repo.updateAnnotationNote(ann.id, noteType: ann.noteType, noteBody: newText);
    await _reloadAnnotations();
  }

  Future<void> _pickPage(String lang) async {
    final controller = TextEditingController(text: '$_pageNumber');
    final picked = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(basicText('turath_go_to_page', lang)),
        content: TextField(controller: controller, keyboardType: TextInputType.number, textAlign: TextAlign.center),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(basicText('cancel_action', lang))),
          TextButton(onPressed: () => Navigator.pop(context, parseAnyDigits(controller.text)), child: Text(basicText('go_action', lang))),
        ],
      ),
    );
    if (picked != null && picked > 0) _goToPage(picked);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Scaffold(
        backgroundColor: _nightMode ? const Color(0xFF1A1A1A) : AppColors.background,
        appBar: AppBar(
          title: Text(widget.bookName, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 15)),
          actions: [
            // **خلل حقيقي وُجِد على جهاز إسماعيل الحقيقي (2026-09-18)**: 6
            // أيقونات مباشرة في actions تفيض عن عرض AppBar على شاشة هاتف حقيقي
            // أضيق من المحاكي — آخر أيقونة (استماع) كانت تُقصّ/تختفي بصمت (لا
            // تحذير overflow ظاهر لأن AppBar يضغط/يقصّ بدل رمي خطأ). نفس فئة
            // خلل Row-بلا-حماية-فيضان المُصلَحة سابقًا في audio_reader_view.dart
            // لكن في ملف مختلف لم يُشمَل بذاك الإصلاح.
            // الحل: الإبقاء على أهم 3 أيقونات مباشرة فقط (بحث، إشارة مرجعية،
            // استماع — الميزة الرئيسية لهذه الجلسة، لا يجوز أن تكون معرَّضة
            // للقصّ)، ونقل الباقي (ملاحظة، وضع ليلي، حجم الخط) لقائمة "⋮"
            // فرعية بعرض ثابت صغير لا يفيض أبدًا.
            IconButton(
              icon: const Icon(Icons.search_rounded),
              onPressed: _openBookSearch,
            ),
            if (_status == _PageStatus.success)
              IconButton(
                icon: Icon(_isFavoritePage ? Icons.bookmark : Icons.bookmark_outline),
                onPressed: _toggleFavoritePage,
              ),
            IconButton(
              tooltip: _t('bv_listen'),
              icon: const Icon(Icons.headphones_outlined),
              onPressed: () => AudioReaderView.open(
                context,
                source: TurathTextSource(widget.bookId, widget.bookName, repository: _repo),
                voiceId: TtsVoiceRegistry.defaultVoice.voiceId,
              ),
            ),
            PopupMenuButton<void>(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                if (_status == _PageStatus.success)
                  PopupMenuItem(
                    onTap: () => _openPageNoteSheet(lang),
                    child: Row(
                      children: [
                        Badge(
                          isLabelVisible: _pageNotes.isNotEmpty,
                          label: Text('${_pageNotes.length}'),
                          child: const Icon(Icons.note_add_outlined),
                        ),
                        const SizedBox(width: 12),
                        Text(basicText('turath_page_note_action', lang)),
                      ],
                    ),
                  ),
                PopupMenuItem(
                  onTap: () => setState(() => _nightMode = !_nightMode),
                  child: Row(
                    children: [
                      Icon(_nightMode ? Icons.wb_sunny : Icons.wb_sunny_outlined),
                      const SizedBox(width: 12),
                      Text(_nightMode ? _t('x_day_mode') : _t('night_mode')),
                    ],
                  ),
                ),
                if (_offline != null) ...[
                  PopupMenuItem(
                    key: const ValueKey('bk_book_tree'),
                    onTap: _openBookTree,
                    child: Row(
                      children: [
                        const Icon(Icons.account_tree_outlined),
                        const SizedBox(width: 12),
                        Text(basicText('bk_book_tree', lang)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () => _copyCitation(lang),
                    child: Row(
                      children: [
                        const Icon(Icons.format_quote_rounded),
                        const SizedBox(width: 12),
                        Text(basicText('bk_copy_citation', lang)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () => openLink(context, _offline!.shamelaUrl(_pageNumber)),
                    child: Row(
                      children: [
                        const Icon(Icons.open_in_new_rounded),
                        const SizedBox(width: 12),
                        Text(basicText('bk_open_in_shamela', lang)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () => _showProvenance(lang),
                    child: Row(
                      children: [
                        const Icon(Icons.verified_outlined),
                        const SizedBox(width: 12),
                        Text(basicText('bk_about_edition', lang)),
                      ],
                    ),
                  ),
                ],
                PopupMenuItem(
                  onTap: _pickFontSize,
                  child: Row(
                    children: [
                      Icon(Icons.text_fields_rounded),
                      SizedBox(width: 12),
                      Text(_t('font_size_tooltip')),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        // D1: keyboard (← next, → previous, PgDn/PgUp, Ctrl+F search,
        // Ctrl+G page, Ctrl+=/-) and wheel-at-the-edge page turns. Inert on
        // a phone. Lines stop at a readable width in a wide window.
        body: ReadingKeys(
          scrollController: _scrollController,
          onNextPage: _status == _PageStatus.success ? () => _step(1) : null,
          onPreviousPage: _status == _PageStatus.success && _pageNumber > 1 ? () => _step(-1) : null,
          onSearch: _openBookSearch,
          onGoToPage: _status == _PageStatus.success ? () => _pickPage(lang) : null,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 920),
              child: _buildBody(lang),
            ),
          ),
        ),
        // «قلم التظليل» — one tap in, then a stroke = a highlight.
        floatingActionButton: _status == _PageStatus.success && !_penMode && _editRangeId == null
            ? FloatingActionButton.small(
                heroTag: 'turath_pen',
                tooltip: basicText('turath_pen_mode', lang),
                backgroundColor: AppColors.studyAnnotation(_penColor).$3,
                foregroundColor: Colors.white,
                onPressed: () {
                  HapticFeedback.selectionClick();
                  setState(() => _penMode = true);
                },
                child: const Icon(Icons.border_color_rounded),
              )
            : null,
        bottomNavigationBar: _status == _PageStatus.success ? _buildNavBar(lang) : null,
      ),
    );
  }

  Widget _buildBody(String lang) {
    switch (_status) {
      case _PageStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case _PageStatus.notFound:
      case _PageStatus.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(basicText('turath_page_load_error', lang), textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _load, child: Text(basicText('retry_action', lang))),
            ],
          ),
        );
      case _PageStatus.success:
        final page = _page!;
        final textColor = _nightMode ? const Color(0xFFE0E0E0) : AppColors.textDark;
        return ValueListenableBuilder<double>(
          valueListenable: TextScalePreferenceService.scaleNotifier,
          builder: (context, scale, _) => SingleChildScrollView(
            controller: _scrollController,
            // While a selection handle is being dragged, freeze the page
            // scroll so the handle drag doesn't lose the gesture-arena fight
            // to the scroll view (the "left handle is very tiring" report).
            physics: _selectionActive
                ? const NeverScrollableScrollPhysics()
                : null,
            // Trimmed side padding (was 20) so dragging the left selection
            // handle sideways doesn't run out of the text's hit-test box.
            padding: const EdgeInsets.fromLTRB(12, 20, 12, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (page.headings.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      page.headings.last,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w800, fontSize: 15 * scale, color: AppColors.primaryDark),
                    ),
                  ),
                if (_editRangeId != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        const Icon(Icons.straighten_rounded, size: 18, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(basicText('turath_edit_range_banner', lang), style: const TextStyle(fontSize: 12))),
                        TextButton(onPressed: () => setState(() => _editRangeId = null), child: Text(basicText('cancel_action', lang))),
                      ],
                    ),
                  ),
                if (_penMode)
                  _PenBar(
                    color: _penColor,
                    hint: basicText('turath_pen_hint', lang),
                    onColor: _setPenColor,
                    onClose: () => setState(() => _penMode = false),
                  ),
                if (_treeLinks.isNotEmpty)
                  _TreeLinksBar(links: _treeLinks, label: basicText('pl_cited_in_trees', lang), onTap: _openTreeLink),
                PageMarksBar(marks: _pageMarks(lang), onTap: (id) => _openAnnotationSheet(id, lang)),
                if (_penMode)
                  PenPageText(
                    text: _normText,
                    highlights: _pageHighlights(),
                    style: TextStyle(fontFamily: 'Amiri', fontFamilyFallback: kArabicFallbackFonts, fontSize: 16 * scale, height: 2.0, color: textColor),
                    night: _nightMode,
                    colorKey: _penColor,
                    onPaint: (start, end) => _quickHighlight(_normText.substring(start, end), start, _penColor, lang),
                    onTapHighlight: (id) => _openAnnotationSheet(id, lang),
                  )
                else
                AnnotatedPageText(
                  key: _textKey,
                  focusHighlightId: _editRangeId ?? _pulseAnnotationId,
                  onSelectionActive: (a) {
                    if (a != _selectionActive) {
                      setState(() => _selectionActive = a);
                    }
                  },
                  // `normalizePageText` (not the old `_stripHtml`) so the
                  // string shown here is byte-identical to the one study
                  // annotations are anchored against.
                  text: _normText,
                  highlights: _pageHighlights(),
                  // 'Amiri' -- not the theme default -- because it is built
                  // for this kind of classical typesetting. It has no glyph
                  // for the honorific signs U+FD40-FD4F (empty boxes on real
                  // book pages); kArabicFallbackFonts supplies those.
                  style: TextStyle(fontFamily: 'Amiri', fontFamilyFallback: kArabicFallbackFonts, fontSize: 16 * scale, height: 2.0, color: textColor),
                  night: _nightMode,
                  onTapHighlight: (id) => _openAnnotationSheet(id, lang),
                  contextMenuBuilder: (context, editableTextState) {
                    final value = editableTextState.textEditingValue;
                    final selection = value.selection;
                    final selectedText = selection.textInside(value.text);
                    if (selectedText.trim().isEmpty) {
                      return AdaptiveTextSelectionToolbar.editableText(editableTextState: editableTextState);
                    }
                    if (_editRangeId != null) {
                      return AdaptiveTextSelectionToolbar.buttonItems(
                        anchors: editableTextState.contextMenuAnchors,
                        buttonItems: [
                          ...editableTextState.contextMenuButtonItems,
                          ContextMenuButtonItem(
                            label: basicText('turath_update_range_action', lang),
                            onPressed: () {
                              editableTextState.hideToolbar();
                              _confirmEditRange(selectedText, selection.start, lang);
                            },
                          ),
                        ],
                      );
                    }
                    // One-tap highlighting: the colours ARE the buttons.
                    // The selected string is the source of truth (offsets
                    // re-sliced from `_normText` once dropped everything
                    // after the first space); `selection.start` is a hint.
                    void close() => editableTextState.hideToolbar();
                    return AdaptiveTextSelectionToolbar(
                      anchors: editableTextState.contextMenuAnchors,
                      children: [
                        _QuickHighlightBar(
                          selectedColor: _penColor,
                          onColor: (c) {
                            close();
                            _quickHighlight(selectedText, selection.start, c, lang);
                          },
                          onNote: () {
                            close();
                            _quickHighlight(selectedText, selection.start, _penColor, lang, withNote: true);
                          },
                          onCopy: () {
                            close();
                            Clipboard.setData(ClipboardData(text: selectedText));
                          },
                          onShare: () {
                            close();
                            Share.share('$selectedText\n\n— ${widget.bookName}، ص $_pageNumber');
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
    }
  }

  Widget _buildNavBar(String lang) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        color: _nightMode ? const Color(0xFF242424) : AppColors.surface,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: _pageNumber > 1 ? () => _step(-1) : null,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(basicText('previous_page_action', lang)),
            ),
            GestureDetector(
              onTap: () => _pickPage(lang),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$_pageNumber', style: TextStyle(fontWeight: FontWeight.w800, color: _nightMode ? Colors.white : AppColors.textDark)),
                  // The printed volume/page, for citing (D2): never derived from the page id.
                  if ((_page?.volume ?? '').isNotEmpty && (_page?.pageNumber ?? 0) > 0)
                    Text(
                      '${basicText('bk_vol_short', lang)} ${_page!.volume} · ${basicText('bk_page_short', lang)} ${_page!.pageNumber}',
                      style: TextStyle(fontSize: 11, color: _nightMode ? Colors.white70 : AppColors.textMuted),
                    ),
                ],
              ),
            ),
            TextButton.icon(
              onPressed: () => _step(1),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(basicText('next_page_action', lang)),
              iconAlignment: IconAlignment.end,
            ),
          ],
        ),
      ),
    );
  }

  /// «الكتاب، المؤلف، ج/ص» from the printed volume/page (D2), never the id.
  Future<void> _copyCitation(String lang) async {
    final b = _offline, page = _page;
    if (b == null || page == null) return;
    final ref = [
      if (page.volume.isNotEmpty) '${basicText('bk_vol_short', lang)}${page.volume}',
      if (page.pageNumber > 0) '${basicText('bk_page_short', lang)}${page.pageNumber}',
    ].join('/');
    await Clipboard.setData(ClipboardData(text: '${b.title}، ${b.author}، ${b.edition}، $ref'));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(basicText('bk_citation_copied', lang))));
  }

  void _showProvenance(String lang) {
    final b = _offline;
    if (b == null) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(b.title, textDirection: TextDirection.rtl),
        content: Text(
          '${b.author}${b.deathHijri == null ? '' : ' (ت ${b.deathHijri}هـ)'}\n\n${b.provenance}\n\n${basicText('bk_offline_note', lang)}',
          textDirection: TextDirection.rtl,
          style: const TextStyle(height: 1.7),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(basicText('dl_close', lang)))],
      ),
    );
  }

  Future<void> _pickFontSize() async {
    await showModalBottomSheet(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 8,
            children: TextScalePreferenceService.presets.map((scale) {
              final selected = TextScalePreferenceService.scaleNotifier.value == scale;
              return ChoiceChip(
                label: Text(TextScalePreferenceService.label(scale)),
                selected: selected,
                onSelected: (_) {
                  TextScalePreferenceService.setScale(scale);
                  setSheetState(() {});
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

/// The selection toolbar: five colour dots (one tap = highlighted & saved),
/// then note · copy · share. Replaces the long system menu where «ظلّل»
/// came last and opened a whole sheet.
class _QuickHighlightBar extends StatelessWidget {
  final String selectedColor;
  final ValueChanged<String> onColor;
  final VoidCallback onNote;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  const _QuickHighlightBar({
    required this.selectedColor,
    required this.onColor,
    required this.onNote,
    required this.onCopy,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          for (final c in StudyAnnotationColors.all)
            InkResponse(
              onTap: () => onColor(c),
              radius: 20,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.studyAnnotation(c).$3,
                    shape: BoxShape.circle,
                    border: Border.all(color: c == selectedColor ? Colors.white : Colors.transparent, width: 2.5),
                    boxShadow: c == selectedColor
                        ? [BoxShadow(color: AppColors.studyAnnotation(c).$3.withValues(alpha: 0.6), blurRadius: 6)]
                        : null,
                  ),
                ),
              ),
            ),
          Container(width: 1, height: 22, margin: const EdgeInsets.symmetric(horizontal: 4), color: Colors.black12),
          IconButton(
            tooltip: _t('turath_add_note_action'),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.sticky_note_2_outlined, size: 21),
            onPressed: onNote,
          ),
          IconButton(
            tooltip: _t('copy_action'),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.copy_rounded, size: 20),
            onPressed: onCopy,
          ),
          IconButton(
            tooltip: _t('share_action'),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.ios_share_rounded, size: 20),
            onPressed: onShare,
          ),
        ]),
      );
}

/// Shown while «قلم التظليل» is on: pen colour + how to use it + close.
class _PenBar extends StatelessWidget {
  final String color;
  final String hint;
  final ValueChanged<String> onColor;
  final VoidCallback onClose;
  const _PenBar({required this.color, required this.hint, required this.onColor, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.studyAnnotation(color).$3;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(Icons.border_color_rounded, color: accent, size: 20),
          const SizedBox(width: 8),
          for (final c in StudyAnnotationColors.all)
            GestureDetector(
              onTap: () => onColor(c),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: c == color ? 28 : 22,
                height: c == color ? 28 : 22,
                decoration: BoxDecoration(
                  color: AppColors.studyAnnotation(c).$3,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: c == color ? 3 : 0),
                  boxShadow: c == color ? [BoxShadow(color: accent.withValues(alpha: 0.5), blurRadius: 8)] : null,
                ),
              ),
            ),
          const Spacer(),
          IconButton(
            tooltip: _t('turath_highlight_done'),
            icon: const Icon(Icons.close_rounded),
            onPressed: onClose,
          ),
        ]),
        Text(hint, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
      ]),
    );
  }
}

/// D3: «في التشجيرات» — the tree nodes that cite this page, each opening its
/// tree at that node.
class _TreeLinksBar extends StatelessWidget {
  const _TreeLinksBar({required this.links, required this.label, required this.onTap});
  final List<PageLink> links;
  final String label;
  final void Function(PageLink) onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: const ValueKey('tree_links_bar'),
      padding: const EdgeInsets.only(bottom: 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.textMuted)),
          for (final l in links.take(6))
            ActionChip(
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              avatar: const Icon(Icons.account_tree_outlined, size: 15, color: AppColors.primary),
              label: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 260),
                child: Text(
                  '${l.treeTitle} › ${l.label}',
                  textDirection: TextDirection.rtl,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
              onPressed: () => onTap(l),
            ),
          if (links.length > 6)
            ActionChip(
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              label: Text('+${links.length - 6}', style: const TextStyle(fontSize: 11)),
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                showDragHandle: true,
                builder: (ctx) => ListView(
                  children: [
                    for (final l in links)
                      ListTile(
                        leading: const Icon(Icons.account_tree_outlined),
                        title: Text(l.label, textDirection: TextDirection.rtl),
                        subtitle: Text(l.treeTitle, textDirection: TextDirection.rtl),
                        onTap: () {
                          Navigator.pop(ctx);
                          onTap(l);
                        },
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
