import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;

import '../models/quote_model.dart';

/// Week 4: Thrown by [QuoteService] whenever a quote could not be
/// fetched from the network, with a short, user-friendly [message]
/// that the UI can show directly instead of a raw exception string.
class QuoteApiException implements Exception {
  final String message;
  const QuoteApiException(this.message);

  @override
  String toString() => message;
}

/// Week 4: Handles the app's only external API integration — fetching a
/// random motivational quote from the free, keyless ZenQuotes REST API
/// for the "Daily Motivation" card on the Home Dashboard.
///
/// API used: ZenQuotes (https://zenquotes.io)
///   GET https://zenquotes.io/api/random
///   -> 200 OK, JSON array with one object: [{ "q": "...", "a": "..." }]
///   No API key required. Free-tier requests are rate-limited to 5 per
///   30 seconds per IP address (see docs.zenquotes.io) — handled below
///   as a specific "too many requests" (HTTP 429) case.
class QuoteService {
  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _endpoint = 'https://zenquotes.io/api/random';

  // Network calls never hang indefinitely — if the API doesn't respond
  // within this window we give up and let the caller fall back.
  static const Duration _timeout = Duration(seconds: 8);

  /// Fetches one random quote asynchronously.
  ///
  /// Throws a [QuoteApiException] with a human-readable message on any
  /// failure (no connectivity, timeout, bad status code, or malformed
  /// response) so the calling widget can decide how to react — in this
  /// app, by falling back to [offlineFallback].
  Future<QuoteModel> fetchRandomQuote() async {
    final uri = Uri.parse(_endpoint);

    try {
      final response = await _client.get(uri).timeout(_timeout);

      if (response.statusCode == 200) {
        // ZenQuotes returns a JSON *array* containing a single quote
        // object for the /random endpoint.
        final decoded = jsonDecode(response.body);

        if (decoded is List &&
            decoded.isNotEmpty &&
            decoded.first is Map<String, dynamic>) {
          return QuoteModel.fromZenQuotesJson(
            decoded.first as Map<String, dynamic>,
          );
        }

        throw const QuoteApiException(
          'The quote service returned an unexpected response format.',
        );
      }

      if (response.statusCode == 429) {
        throw const QuoteApiException(
          'Too many requests right now — please try again in a moment.',
        );
      }

      throw QuoteApiException(
        'The quote service is temporarily unavailable '
        '(error ${response.statusCode}).',
      );
    } on SocketException {
      // No network / DNS failure — most common on a real device with
      // Wi-Fi/mobile data off or airplane mode on.
      throw const QuoteApiException(
        'No internet connection. Showing a saved quote instead.',
      );
    } on TimeoutException {
      throw const QuoteApiException(
        'The request took too long to respond. Showing a saved quote instead.',
      );
    } on FormatException {
      // jsonDecode() failed — the server sent something that isn't
      // valid JSON (e.g. an HTML error page from a proxy/CDN).
      throw const QuoteApiException(
        'Received malformed data from the quote service.',
      );
    } on http.ClientException catch (e) {
      throw QuoteApiException('Network error: ${e.message}');
    } on QuoteApiException {
      rethrow;
    } catch (e) {
      // Catch-all so a truly unexpected error still surfaces as a
      // friendly message rather than crashing the widget tree.
      throw QuoteApiException('Something went wrong: $e');
    }
  }

  /// Local, curated quotes used whenever the live API call fails.
  ///
  /// Limitation (see documentation): the free ZenQuotes tier has no
  /// official uptime guarantee and is rate-limited, so a small offline
  /// set keeps the "Daily Motivation" card useful even without a
  /// network connection or if the API is temporarily down.
  static const List<QuoteModel> _offlineQuotes = [
    QuoteModel(
      text: 'Consistency beats perfection. Keep learning every day.',
      author: 'StudyMate',
    ),
    QuoteModel(
      text: 'The secret of getting ahead is getting started.',
      author: 'Mark Twain',
    ),
    QuoteModel(
      text: 'Small daily improvements are the key to staggering '
          'long-term results.',
      author: 'James Clear',
    ),
    QuoteModel(
      text: "Success is the sum of small efforts repeated day in and "
          "day out.",
      author: 'Robert Collier',
    ),
    QuoteModel(
      text: 'Focus on progress, not perfection.',
      author: 'StudyMate',
    ),
  ];

  static final Random _random = Random();

  /// Returns a random offline quote, used as a graceful fallback.
  static QuoteModel offlineFallback() {
    return _offlineQuotes[_random.nextInt(_offlineQuotes.length)];
  }

  void dispose() => _client.close();
}
