import 'package:flutter/material.dart';

import '../models/quote_model.dart';
import '../services/quote_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Week 4: "Daily Motivation" card — the app's public API integration.
///
/// On mount, this widget asynchronously calls [QuoteService] to fetch a
/// random quote from the ZenQuotes API. While the request is in flight
/// it shows a loading state; on success it shows the quote; on failure
/// it falls back to a local offline quote and shows a small notice
/// instead of leaving the user with a blank/broken card. A refresh
/// button lets the user re-run the async fetch on demand.
///
/// [compact] renders a smaller variant (used inside the Progress tab's
/// "Productivity Score" card) that reuses the same fetch/error logic
/// but with tighter padding and no section header.
class DailyQuoteCard extends StatefulWidget {
  final bool compact;

  const DailyQuoteCard({super.key, this.compact = false});

  @override
  State<DailyQuoteCard> createState() => _DailyQuoteCardState();
}

enum _LoadStatus { loading, success, offline }

class _DailyQuoteCardState extends State<DailyQuoteCard> {
  final QuoteService _quoteService = QuoteService();

  _LoadStatus _status = _LoadStatus.loading;
  QuoteModel? _quote;
  String? _offlineReason;

  @override
  void initState() {
    super.initState();
    _fetchQuote();
  }

  @override
  void dispose() {
    _quoteService.dispose();
    super.dispose();
  }

  /// Runs the async network call and updates UI state from the result.
  /// Every branch (success, handled API error, unexpected error) ends
  /// in a `setState` so the widget never gets stuck spinning forever.
  Future<void> _fetchQuote() async {
    setState(() => _status = _LoadStatus.loading);

    try {
      final quote = await _quoteService.fetchRandomQuote();
      if (!mounted) return; // widget may be gone by the time this resolves
      setState(() {
        _quote = quote;
        _offlineReason = null;
        _status = _LoadStatus.success;
      });
    } on QuoteApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _quote = QuoteService.offlineFallback();
        _offlineReason = e.message;
        _status = _LoadStatus.offline;
      });
    } catch (e) {
      // Safety net for anything QuoteService didn't already wrap.
      if (!mounted) return;
      setState(() {
        _quote = QuoteService.offlineFallback();
        _offlineReason = 'Something went wrong. Showing a saved quote.';
        _status = _LoadStatus.offline;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.compact) return _buildCompact();
    return _buildFull();
  }

  // ---------------- FULL CARD (Home Dashboard) ----------------

  Widget _buildFull() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.pastelLavender,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.auto_awesome_rounded,
                    size: 16, color: AppColors.primaryDark),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Daily Motivation',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _RefreshButton(
                loading: _status == _LoadStatus.loading,
                onPressed: _fetchQuote,
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildBody(),
        ],
      ),
    );
  }

  // ---------------- COMPACT CARD (Progress tab) ----------------

  Widget _buildCompact() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.pastelMint,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Productivity Score',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          const Text('92/100',
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          _buildBody(compact: true),
        ],
      ),
    );
  }

  // ---------------- SHARED BODY (loading / success / offline) ----------------

  Widget _buildBody({bool compact = false}) {
    switch (_status) {
      case _LoadStatus.loading:
        return Row(
          children: [
            SizedBox(
              width: compact ? 12 : 14,
              height: compact ? 12 : 14,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Fetching today\'s quote…',
              style: TextStyle(
                fontSize: compact ? 11 : 12,
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        );

      case _LoadStatus.success:
      case _LoadStatus.offline:
        final quote = _quote!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"${quote.text}"',
              style: TextStyle(
                fontSize: compact ? 11 : 13,
                color: AppColors.textPrimary,
                fontStyle: FontStyle.italic,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '— ${quote.author}',
              style: TextStyle(
                fontSize: compact ? 10 : 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            if (_status == _LoadStatus.offline) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.cloud_off_rounded,
                      size: 13, color: AppColors.textHint),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      _offlineReason ?? 'Offline quote shown.',
                      style: const TextStyle(
                        fontSize: 9.5,
                        color: AppColors.textHint,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
    }
  }
}

/// Small tappable refresh icon that disables itself and spins briefly
/// while a fetch is already in progress, to avoid stacking requests.
class _RefreshButton extends StatelessWidget {
  final bool loading;
  final VoidCallback onPressed;

  const _RefreshButton({required this.loading, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading ? null : onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(
          Icons.refresh_rounded,
          size: 18,
          color: loading ? AppColors.textHint : AppColors.primaryDark,
        ),
      ),
    );
  }
}
