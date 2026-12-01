import 'package:coc/services/analytics_service.dart';
import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Asks for a Play rating only after the user has had a few good sessions.
abstract final class ReviewPrompter {
  static const _sessionsKey = 'review_sessions';
  static const _firstOpenKey = 'review_first_open';
  static const _positiveKey = 'review_positive_moments';
  static const _lastPromptKey = 'review_last_prompt';

  static const _minSessions = 5;
  static const _minDaysInstalled = 2;
  static const _minPositiveMoments = 2;
  static const _cooldown = Duration(days: 90);

  static bool _sessionCounted = false;

  static Future<void> recordSession() async {
    if (_sessionCounted) return;
    _sessionCounted = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_sessionsKey, (prefs.getInt(_sessionsKey) ?? 0) + 1);
    if (prefs.getString(_firstOpenKey) == null) {
      await prefs.setString(_firstOpenKey, DateTime.now().toIso8601String());
    }
  }

  /// Call after something the user values (share, comparison, report).
  static Future<void> recordPositiveMoment() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_positiveKey, (prefs.getInt(_positiveKey) ?? 0) + 1);
    await maybePrompt();
  }

  static Future<void> maybePrompt() async {
    if (kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessions = prefs.getInt(_sessionsKey) ?? 0;
      final positives = prefs.getInt(_positiveKey) ?? 0;
      final firstOpen = DateTime.tryParse(prefs.getString(_firstOpenKey) ?? '');
      final lastPrompt = DateTime.tryParse(prefs.getString(_lastPromptKey) ?? '');
      final now = DateTime.now();
      if (sessions < _minSessions || positives < _minPositiveMoments) return;
      if (firstOpen == null ||
          now.difference(firstOpen).inDays < _minDaysInstalled) {
        return;
      }
      if (lastPrompt != null && now.difference(lastPrompt) < _cooldown) return;

      final review = InAppReview.instance;
      if (!await review.isAvailable()) return;
      await prefs.setString(_lastPromptKey, now.toIso8601String());
      await review.requestReview();
      await AnalyticsService.event('review_prompted');
    } catch (e) {
      debugPrint('Review prompt failed: $e');
    }
  }

  static Future<void> openStoreListing() async {
    try {
      await InAppReview.instance.openStoreListing();
      await AnalyticsService.event('review_store_opened');
    } catch (e) {
      debugPrint('Open store listing failed: $e');
    }
  }
}
