import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';

import '../repositories/madarij_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/books/full_book_link.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


class MadarijChapterScreen extends StatefulWidget {
  final MadarijSection section;
  const MadarijChapterScreen({super.key, required this.section});

  @override
  State<MadarijChapterScreen> createState() => _MadarijChapterScreenState();
}

class _MadarijChapterScreenState extends State<MadarijChapterScreen> {
  final _repo = MadarijRepository();
  late bool _readDone;

  @override
  void initState() {
    super.initState();
    _readDone = widget.section.readDone;
  }

  Future<void> _markRead() async {
    await _repo.markRead(widget.section.id);
    if (!mounted) return;
    setState(() => _readDone = true);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.section;
    return Scaffold(
      appBar: AppBar(title: Text(s.title, style: const TextStyle(fontSize: 14))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(s.text, textAlign: TextAlign.right, style: const TextStyle(fontSize: 15, height: 1.9)),
          FullBookLink(bookKey: 'madarij', sectionOrder: s.order),
          const SizedBox(height: 20),
          if (!_readDone)
            FilledButton.icon(onPressed: _markRead, icon: const Icon(Icons.check), label: Text(_t('x_read_it')))
          else
            Text(_t('x_read_section'), textAlign: TextAlign.center, style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
