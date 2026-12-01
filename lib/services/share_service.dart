import 'dart:ui' as ui;

import 'package:coc/services/analytics_service.dart';
import 'package:coc/services/review_prompter.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';

abstract final class ShareService {
  static Future<bool> shareText(
    BuildContext context, {
    required String text,
    required String contentType,
    required String itemId,
    String? subject,
  }) async {
    final origin = _origin(context);
    try {
      final result = await SharePlus.instance.share(
        ShareParams(text: text, subject: subject, sharePositionOrigin: origin),
      );
      return await _after(result, contentType: contentType, itemId: itemId);
    } catch (e) {
      debugPrint('Share text failed: $e');
      return false;
    }
  }

  /// Captures the [RepaintBoundary] behind [boundaryKey] and shares it as PNG.
  static Future<bool> shareBoundaryImage(
    BuildContext context, {
    required GlobalKey boundaryKey,
    required String text,
    required String contentType,
    required String itemId,
    String fileName = 'coc-analytics.png',
  }) async {
    final origin = _origin(context);
    try {
      final boundary = boundaryKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return false;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) return false;
      final file = XFile.fromData(
        data.buffer.asUint8List(),
        mimeType: 'image/png',
        name: fileName,
      );
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [file],
          fileNameOverrides: [fileName],
          text: text,
          sharePositionOrigin: origin,
        ),
      );
      return await _after(result, contentType: contentType, itemId: itemId);
    } catch (e) {
      debugPrint('Share image failed: $e');
      return false;
    }
  }

  static Future<void> copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  static Future<bool> _after(
    ShareResult result, {
    required String contentType,
    required String itemId,
  }) async {
    if (result.status == ShareResultStatus.dismissed) return false;
    await AnalyticsService.share(
      contentType: contentType,
      itemId: itemId,
      method: result.raw.isEmpty ? 'system_sheet' : result.raw,
    );
    await ReviewPrompter.recordPositiveMoment();
    return true;
  }

  static Rect? _origin(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }
}
