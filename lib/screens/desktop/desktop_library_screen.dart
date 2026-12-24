import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/basic_translations.dart';
import '../../services/language_preference_service.dart';
import '../../services/platform/platform_capabilities.dart';
import '../../theme/app_theme.dart';
import '../turath_library_screen.dart';
import '../turath_study_notebook_screen.dart';

/// Where «مكتبة التراث» opens: the multi-pane shell on a desktop, the
/// usual library screen on a phone.
Widget turathLibraryEntry() => PlatformCapabilities.current.isDesktop ? const DesktopLibraryScreen() : const TurathLibraryScreen();

/// The desktop library shell (docs/WINDOWS_DESKTOP_PLAN.md, D1).
///
/// - **Tabs**, like a browser: each tab is its own navigation stack that
///   starts at the Turath library, so search → book → page all stay in the
///   tab. Ctrl+T new, Ctrl+W close, Ctrl+Tab / Ctrl+Shift+Tab switch.
/// - **Two books side by side** (Ctrl+\\): two tabs at once, with a divider
///   you can drag.
/// - **Study notebook pane** (Ctrl+Shift+N), closable and resizable.
/// - Alt+← or Esc goes back inside the tab you last clicked.
///
/// Inside a book, `ReadingKeys` handles page turns, Ctrl+F and Ctrl+G.
/// The screens in the tabs are the phone's screens, unchanged: nothing is
/// duplicated for desktop.
class DesktopLibraryScreen extends StatefulWidget {
  const DesktopLibraryScreen({super.key});

  @override
  State<DesktopLibraryScreen> createState() => _DesktopLibraryScreenState();
}

/// One tab: a navigation stack plus the names of the books open in it
/// (the last one is the tab's title).
class DesktopTab {
  final navigatorKey = GlobalKey<NavigatorState>();
  final subtreeKey = GlobalKey();
  final bool autofocusSearch;
  final List<(Object, String)> _titles = [];

  DesktopTab({this.autofocusSearch = false});

  String? get title => _titles.isEmpty ? null : _titles.last.$2;
}

/// Lets a screen inside a tab name the tab ("زاد المعاد" instead of
/// «المكتبة»). The Turath reader calls [push] when it opens and [remove]
/// when it closes; outside the shell [maybeOf] is null and nothing happens.
class DesktopTabScope extends InheritedWidget {
  final DesktopTab tab;
  final VoidCallback onTitlesChanged;

  const DesktopTabScope({super.key, required this.tab, required this.onTitlesChanged, required super.child});

  static DesktopTabScope? maybeOf(BuildContext context) => context.getInheritedWidgetOfExactType<DesktopTabScope>();

  Object push(String title) {
    final token = Object();
    tab._titles.add((token, title));
    onTitlesChanged();
    return token;
  }

  void remove(Object token) {
    tab._titles.removeWhere((e) => identical(e.$1, token));
    onTitlesChanged();
  }

  @override
  bool updateShouldNotify(DesktopTabScope oldWidget) => false;
}

class _DesktopLibraryScreenState extends State<DesktopLibraryScreen> {
  static const _minPane = 320.0;
  static const _minNotebook = 260.0;
  static const _dividerWidth = 7.0;

  /// Two readers side by side only where each gets its minimum width.
  static bool _splitFits(double width) => width >= 2 * _minPane + _dividerWidth;

  /// Highlight for a toolbar toggle that is on (split, notebook).
  static const _activeIcon = Color(0xFFE9C46A);

  final List<DesktopTab> _tabs = [DesktopTab()];

  /// The tab shown in the main slot, and the one beside it in split view.
  int _primary = 0;
  int? _secondary;

  /// The tab the keyboard's tab-level keys act on: the one last clicked.
  int _focused = 0;

  double _splitRatio = 0.5;
  bool _notebookOpen = false;
  double _notebookWidth = 380;

  String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);

  void _titlesChanged() {
    // Called from a child's initState/dispose: rebuild after this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  void _newTab() {
    setState(() {
      _tabs.add(DesktopTab(autofocusSearch: true));
      _showInFocusedSlot(_tabs.length - 1);
    });
  }

  void _closeTab(int i) {
    if (_tabs.length == 1) return;
    setState(() {
      _tabs.removeAt(i);
      int fix(int x) => x > i ? x - 1 : x;
      final wasSecondary = _secondary == i;
      final wasPrimary = _primary == i;
      _secondary = _secondary == null || wasSecondary ? null : fix(_secondary!);
      _primary = fix(_primary).clamp(0, _tabs.length - 1);
      if (wasPrimary && _secondary != null) {
        _primary = _secondary!;
        _secondary = null;
      }
      if (_secondary == _primary) _secondary = null;
      _focused = _primary;
    });
  }

  /// Puts tab [i] into the slot that has the keyboard; if it is already
  /// showing in the other slot, the two swap.
  void _showInFocusedSlot(int i) {
    final focusedIsSecondary = _secondary != null && _focused == _secondary;
    if (focusedIsSecondary) {
      if (i == _primary) _primary = _secondary!;
      _secondary = i;
    } else {
      if (i == _secondary) _secondary = _primary;
      _primary = i;
    }
    _focused = i;
  }

  void _cycleTab(int step) {
    if (_tabs.length < 2) return;
    setState(() => _showInFocusedSlot((_focused + step) % _tabs.length));
  }

  void _toggleSplit() {
    setState(() {
      if (_secondary != null) {
        _secondary = null;
        _focused = _primary;
        return;
      }
      if (_tabs.length == 1) _tabs.add(DesktopTab(autofocusSearch: true));
      // In a small window the notebook gives its place to the second reader.
      if (!_splitFits(MediaQuery.sizeOf(context).width - _minNotebook - _dividerWidth)) _notebookOpen = false;
      final other = _primary == 0 ? 1 : 0;
      _secondary = other;
      _focused = other;
    });
  }

  void _back() => _tabs[_focused].navigatorKey.currentState?.maybePop();

  void _showShortcuts() {
    final rows = [
      ('Ctrl+T', 'dl_sc_new_tab'),
      ('Ctrl+W', 'dl_sc_close_tab'),
      ('Ctrl+Tab', 'dl_sc_next_tab'),
      ('Ctrl+\\', 'dl_sc_split'),
      ('Ctrl+Shift+N', 'dl_sc_notebook'),
      ('Alt+← / Esc', 'dl_sc_back'),
      ('← / PgDn', 'dl_sc_next_page'),
      ('→ / PgUp', 'dl_sc_prev_page'),
      ('Ctrl+F', 'dl_sc_search_book'),
      ('Ctrl+G', 'dl_sc_go_page'),
      ('Ctrl+= / Ctrl+-', 'dl_sc_text_size'),
    ];
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t('dl_shortcuts')),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (keys, label) in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Expanded(child: Text(_t(label))),
                      const SizedBox(width: 12),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(keys, style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700, color: AppColors.primaryDark)),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(_t('dl_close')))],
      ),
    );
  }

  Widget _tabView(int i) {
    final tab = _tabs[i];
    return KeyedSubtree(
      key: tab.subtreeKey,
      child: DesktopTabScope(
        tab: tab,
        onTitlesChanged: _titlesChanged,
        child: Listener(
          onPointerDown: (_) {
            if (_focused != i) setState(() => _focused = i);
          },
          child: ClipRect(
            child: Navigator(
              key: tab.navigatorKey,
              onGenerateRoute: (_) => MaterialPageRoute<void>(builder: (_) => TurathLibraryScreen(autofocusSearch: tab.autofocusSearch)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _divider({required ValueChanged<double> onDrag}) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeColumn,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragUpdate: (d) => onDrag(d.delta.dx),
        child: Container(
          width: _dividerWidth,
          color: AppColors.background,
          alignment: Alignment.center,
          child: Container(width: 1, color: AppColors.textMuted.withValues(alpha: 0.35)),
        ),
      ),
    );
  }

  Widget _contentArea() {
    return LayoutBuilder(builder: (context, box) {
      final rtl = Directionality.of(context) == TextDirection.rtl;
      // Too narrow for two (a small window with the notebook open): the reader
      // in use fills the space, and the other returns when there is room.
      final split = _secondary != null && _splitFits(box.maxWidth);
      final visible = split ? {_primary, _secondary!} : {_focused};
      Widget main;
      if (!split) {
        main = _tabView(_focused);
      } else {
        final available = box.maxWidth - _dividerWidth;
        final first = (available * _splitRatio).clamp(_minPane, (available - _minPane).clamp(_minPane, double.infinity));
        main = Row(children: [
          SizedBox(width: first, child: _focusFrame(_primary, _tabView(_primary))),
          _divider(onDrag: (dx) {
            setState(() => _splitRatio = ((first + (rtl ? -dx : dx)) / available).clamp(0.2, 0.8));
          }),
          Expanded(child: _focusFrame(_secondary!, _tabView(_secondary!))),
        ]);
      }
      return Stack(children: [
        // Hidden tabs stay alive (their page, scroll and history), offstage.
        for (var i = 0; i < _tabs.length; i++)
          if (!visible.contains(i)) Offstage(child: _tabView(i)),
        Positioned.fill(child: main),
      ]);
    });
  }

  /// In split view, a thin line under the pane that has the keyboard.
  Widget _focusFrame(int i, Widget child) {
    return Column(children: [
      Container(height: 3, color: _focused == i ? AppColors.primary : Colors.transparent),
      Expanded(child: child),
    ]);
  }

  Widget _tabStrip() {
    final lang = LanguagePreferenceService.currentLanguage;
    return Material(
      color: AppColors.primaryDark,
      child: SizedBox(
        height: 46,
        child: Row(children: [
          IconButton(
            tooltip: _t('dl_exit'),
            color: Colors.white,
            icon: const BackButtonIcon(),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              itemBuilder: (context, i) {
                final shown = i == _primary || i == _secondary;
                final title = _tabs[i].title ?? basicText('dl_library_tab', lang);
                return Padding(
                  padding: const EdgeInsets.fromLTRB(2, 6, 2, 0),
                  child: Material(
                    color: shown ? AppColors.background : Colors.white.withValues(alpha: 0.12),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                    child: InkWell(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                      onTap: () => setState(() => _showInFocusedSlot(i)),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 230, minWidth: 110),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 4, 0),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(_tabs[i].title == null ? Icons.local_library_outlined : Icons.menu_book_rounded,
                                size: 16, color: shown ? AppColors.primary : Colors.white70),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13, fontWeight: i == _focused ? FontWeight.w800 : FontWeight.w500, color: shown ? AppColors.textDark : Colors.white)),
                            ),
                            if (_tabs.length > 1)
                              IconButton(
                                tooltip: _t('dl_sc_close_tab'),
                                visualDensity: VisualDensity.compact,
                                iconSize: 15,
                                color: shown ? AppColors.textMuted : Colors.white70,
                                icon: const Icon(Icons.close_rounded),
                                onPressed: () => _closeTab(i),
                              )
                            else
                              const SizedBox(width: 8),
                          ]),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          IconButton(tooltip: '${_t('dl_sc_new_tab')} (Ctrl+T)', color: Colors.white, icon: const Icon(Icons.add_rounded), onPressed: _newTab),
          IconButton(
            tooltip: '${_t('dl_sc_split')} (Ctrl+\\)',
            color: _secondary != null ? _activeIcon : Colors.white,
            icon: const Icon(Icons.vertical_split_outlined),
            onPressed: _toggleSplit,
          ),
          IconButton(
            tooltip: '${_t('dl_sc_notebook')} (Ctrl+Shift+N)',
            color: _notebookOpen ? _activeIcon : Colors.white,
            icon: const Icon(Icons.auto_stories_outlined),
            onPressed: () => setState(() => _notebookOpen = !_notebookOpen),
          ),
          IconButton(tooltip: _t('dl_shortcuts'), color: Colors.white, icon: const Icon(Icons.keyboard_outlined), onPressed: _showShortcuts),
          const SizedBox(width: 4),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyT, control: true): _newTab,
          const SingleActivator(LogicalKeyboardKey.keyW, control: true): () => _closeTab(_focused),
          const SingleActivator(LogicalKeyboardKey.tab, control: true): () => _cycleTab(1),
          const SingleActivator(LogicalKeyboardKey.tab, control: true, shift: true): () => _cycleTab(_tabs.length - 1),
          const SingleActivator(LogicalKeyboardKey.backslash, control: true): _toggleSplit,
          const SingleActivator(LogicalKeyboardKey.keyN, control: true, shift: true): () => setState(() => _notebookOpen = !_notebookOpen),
          const SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true): _back,
          const SingleActivator(LogicalKeyboardKey.escape): _back,
        },
        child: Focus(
          autofocus: true,
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(children: [
                _tabStrip(),
                Expanded(
                  child: LayoutBuilder(builder: (context, box) {
                    final rtl = Directionality.of(context) == TextDirection.rtl;
                    final maxNotebook = (box.maxWidth - _minPane - _dividerWidth).clamp(_minNotebook, 560.0);
                    final notebookWidth = _notebookWidth.clamp(_minNotebook, maxNotebook);
                    return Row(children: [
                      Expanded(child: _contentArea()),
                      if (_notebookOpen) ...[
                        _divider(onDrag: (dx) => setState(() => _notebookWidth = (notebookWidth + (rtl ? dx : -dx)).clamp(_minNotebook, maxNotebook))),
                        SizedBox(
                          width: notebookWidth,
                          child: ClipRect(
                            child: Navigator(
                              onGenerateRoute: (_) => MaterialPageRoute<void>(builder: (_) => const TurathStudyNotebookScreen()),
                            ),
                          ),
                        ),
                      ],
                    ]);
                  }),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
