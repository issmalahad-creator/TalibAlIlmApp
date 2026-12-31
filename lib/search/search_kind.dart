/// The document families in the unified search index
/// (`search_documents.kind`, see `docs/search/S1_BUILD_PLAN.md` §1).
///
/// The [name] of each value is the **stable string** written to the `kind`
/// column — never rename a value without a data migration. Declaration order
/// is the default result-group display order.
enum SearchKind {
  ayah, // quran_ayat
  tafsir, // tafsir_entries
  hadith, // nawawi_hadiths
  asbab, // quran_asbab — أسباب النزول
  irab, // quran_irab_prose — إعراب
  benefit, // quran_note — فوائد / وقفات
  saying, // quran_saying — آثار السلف
  wordMeaning, // quran_word_meaning — غريب القرآن
  similar, // quran_similar — المتشابهات
  nasekh, // quran_nasekh — الناسخ والمنسوخ
  fatwa, // quran_fatwa
  topic, // quran_topic — labels only
  concept, // knowledge_concepts
  userNote, // turath_annotations.note_body
  ayahStudy, // ayah_study_entries
  turathNote, // turath_notes
  turathQuote, // turath_quotes
  turathBenefit, // turath_benefits
}

/// Groupings the UI filter chips map onto (S1_BUILD_PLAN §4.2).
enum SearchScope { all, quran, tafsir, hadith, corpus, fatwa, myNotes }

extension SearchKindX on SearchKind {
  /// The value stored in / read from `search_documents.kind`.
  String get key => name;

  /// `basicText()` key for the group header / chip label (see
  /// `basic_translations.dart`; keys added in S1-h, ar+en with ar-fallback).
  String get labelKey => 'search_kind_$name';

  /// Content the searcher authored (or that is personal to them) — gets the
  /// personalisation boost in ranking and lands in the "ملاحظاتي" group.
  bool get isUserContent => switch (this) {
        SearchKind.userNote ||
        SearchKind.ayahStudy ||
        SearchKind.turathNote ||
        SearchKind.turathQuote ||
        SearchKind.turathBenefit =>
          true,
        _ => false,
      };

  /// The chip/scope this kind shows under.
  SearchScope get scope => switch (this) {
        SearchKind.ayah => SearchScope.quran,
        SearchKind.tafsir => SearchScope.tafsir,
        SearchKind.hadith => SearchScope.hadith,
        SearchKind.fatwa => SearchScope.fatwa,
        SearchKind.userNote ||
        SearchKind.ayahStudy ||
        SearchKind.turathNote ||
        SearchKind.turathQuote ||
        SearchKind.turathBenefit =>
          SearchScope.myNotes,
        _ => SearchScope.corpus,
      };
}

extension SearchScopeX on SearchScope {
  String get labelKey => 'search_scope_$name';

  /// The kinds this scope selects. `all` → null (no filter).
  Set<SearchKind>? get kinds => switch (this) {
        SearchScope.all => null,
        _ => {for (final k in SearchKind.values) if (k.scope == this) k},
      };
}

/// Parse a stored `kind` string back to the enum; null if unknown (a row
/// written by a newer app version).
SearchKind? searchKindFromKey(String key) {
  for (final k in SearchKind.values) {
    if (k.name == key) return k;
  }
  return null;
}
