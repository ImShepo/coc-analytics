import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

/// Thin wrapper so a missing Firebase setup never breaks a user action.
abstract final class AnalyticsService {
  static FirebaseAnalytics? get _analytics {
    try {
      return FirebaseAnalytics.instance;
    } catch (_) {
      return null;
    }
  }

  static FirebaseAnalyticsObserver? observer() {
    final analytics = _analytics;
    if (analytics == null) return null;
    return FirebaseAnalyticsObserver(analytics: analytics);
  }

  static Future<void> share({
    required String contentType,
    required String itemId,
    String method = 'system_sheet',
  }) {
    return _run((a) => a.logShare(
          contentType: contentType,
          itemId: itemId,
          method: method,
        ));
  }

  static Future<void> event(String name, [Map<String, Object>? params]) {
    return _run((a) => a.logEvent(name: name, parameters: params));
  }

  static Future<void> setUserProperty(String name, String? value) {
    return _run((a) => a.setUserProperty(name: name, value: value));
  }

  static Future<void> _run(Future<void> Function(FirebaseAnalytics) call) async {
    final analytics = _analytics;
    if (analytics == null) return;
    try {
      await call(analytics);
    } catch (e) {
      debugPrint('Analytics failed: $e');
    }
  }
}
