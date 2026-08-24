/// Week 4: Data model for a single motivational quote.
///
/// Kept deliberately small and framework-agnostic (no Flutter imports)
/// so it can be constructed either from a live API response or from the
/// local offline fallback list in [QuoteService], and used the same way
/// by the UI either way.
class QuoteModel {
  final String text;
  final String author;

  const QuoteModel({required this.text, required this.author});

  /// Builds a [QuoteModel] from a single object in the JSON array
  /// returned by ZenQuotes, e.g.:
  /// ```json
  /// [{ "q": "The only way to do great work is to love what you do.",
  ///    "a": "Steve Jobs", "h": "<blockquote>...</blockquote>" }]
  /// ```
  /// The API always uses the short keys "q" (quote) and "a" (author).
  /// Both are read defensively — if either key is ever missing or the
  /// wrong type, we fall back to a safe default instead of throwing,
  /// so a partial/odd response still renders something sensible.
  factory QuoteModel.fromZenQuotesJson(Map<String, dynamic> json) {
    final rawText = json['q'];
    final rawAuthor = json['a'];

    final text = (rawText is String && rawText.trim().isNotEmpty)
        ? rawText.trim()
        : 'Stay focused and keep learning, one step at a time.';

    final author = (rawAuthor is String && rawAuthor.trim().isNotEmpty)
        ? rawAuthor.trim()
        : 'Unknown';

    return QuoteModel(text: text, author: author);
  }
}
