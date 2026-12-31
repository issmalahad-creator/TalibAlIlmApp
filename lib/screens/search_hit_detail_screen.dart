import 'package:flutter/material.dart';

import '../search/search_engine.dart';

/// Fallback reader for a search hit whose [SearchKind] has no dedicated
/// screen (fatwa; or an ayah/turath hit missing its ref) — shows the full
/// indexed text, read-only. Never the primary path.
class SearchHitDetailScreen extends StatelessWidget {
  const SearchHitDetailScreen({
    super.key,
    required this.title,
    required this.docKey,
    required this.engine,
  });

  final String title;
  final String docKey;
  final SearchEngine engine;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(title, style: const TextStyle(fontSize: 16))),
        body: FutureBuilder<String?>(
          future: engine.bodyOf(docKey),
          builder: (context, snap) {
            if (!snap.hasData && snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final body = snap.data ?? '';
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: SelectableText(
                body,
                style: const TextStyle(fontSize: 16, height: 1.9),
                textAlign: TextAlign.right,
              ),
            );
          },
        ),
      ),
    );
  }
}
