import 'package:coc/services/analytics_service.dart';
import 'package:coc/services/referral_service.dart';

/// Keeps a shared link alive while the user signs in or links a player.
abstract final class DeepLinkMemory {
  static String? _pending;
  static final Set<String> _seenRefs = {};

  static bool isShareTarget(String location) =>
      location.startsWith('/p/') || location.startsWith('/clan/');

  static void remember(String location) {
    _pending = location;
  }

  static String? take() {
    final value = _pending;
    _pending = null;
    return value;
  }

  /// Any shared link may carry `?ref=CODE`; keep it for redemption after sign-up.
  static void captureRef(Uri uri) {
    final ref = uri.queryParameters['ref'];
    if (ref == null || ref.isEmpty || !_seenRefs.add(ref)) return;
    ReferralService.savePendingCode(ref);
    AnalyticsService.event('deep_link_open', {
      'path': uri.path.split('/').where((s) => s.isNotEmpty).firstOrNull ?? '',
      'has_ref': 'yes',
    });
  }
}
