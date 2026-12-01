import 'package:coc/config/helpers/player_tag.dart';

/// Public links that open the app (or the Play Store when it is not installed).
///
/// They go through `docs/open.html` on GitHub Pages because a custom scheme
/// is not clickable in most chat apps.
abstract final class ShareLinks {
  static const site = 'https://imshepo.github.io/coc-analytics';
  static const packageId = 'com.imshepo.coc';
  static const scheme = 'cocanalytics';

  static Uri player(String tag, {String? ref}) =>
      _open('p/${normalizePlayerTag(tag)}', ref: ref);

  static Uri clan(String tag, {String? ref}) =>
      _open('clan/${_bareTag(tag)}', ref: ref);

  static Uri invite(String code) => _open('invite/$code', ref: code);

  static Uri playStore({String? ref}) {
    final referrer = [
      'utm_source=share',
      'utm_medium=app',
      if (ref != null && ref.isNotEmpty) 'ref=$ref',
    ].join('&');
    return Uri.https('play.google.com', '/store/apps/details', {
      'id': packageId,
      'referrer': referrer,
    });
  }

  /// Reads `ref=CODE` from a Play install referrer string.
  static String? refFromInstallReferrer(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final decoded = Uri.decodeComponent(raw);
    final params = Uri.splitQueryString(decoded);
    final code = params['ref'];
    if (code == null || code.isEmpty) return null;
    return code;
  }

  static Uri _open(String to, {String? ref}) {
    return Uri.parse('$site/open.html').replace(queryParameters: {
      'to': to,
      if (ref != null && ref.isNotEmpty) 'ref': ref,
    });
  }

  static String _bareTag(String tag) =>
      tag.trim().replaceAll('%23', '').replaceAll('#', '').toUpperCase();
}
