import 'package:coc/config/theme/app_fonts.dart';
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/widgets/liquid_glass.dart';
import 'package:coc/services/share_service.dart';
import 'package:flutter/material.dart';

/// Preview of a share card with "share image", "share text" and "copy link".
Future<void> showShareSheet(
  BuildContext context, {
  required Widget card,
  required String text,
  required String link,
  required String contentType,
  required String itemId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ShareSheet(
      card: card,
      text: text,
      link: link,
      contentType: contentType,
      itemId: itemId,
    ),
  );
}

class _ShareSheet extends StatefulWidget {
  final Widget card;
  final String text;
  final String link;
  final String contentType;
  final String itemId;

  const _ShareSheet({
    required this.card,
    required this.text,
    required this.link,
    required this.contentType,
    required this.itemId,
  });

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  final _boundaryKey = GlobalKey();
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              Text(l10n.shareAction, style: AppFonts.sectionTitle(fontSize: 14)),
              const SizedBox(height: 12),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: RepaintBoundary(
                  key: _boundaryKey,
                  child: widget.card,
                ),
              ),
              const SizedBox(height: 16),
              GlassButton(
                label: l10n.shareImage,
                icon: Icons.image_rounded,
                expanded: true,
                onPressed: _busy
                    ? null
                    : () => _run(() async {
                          final shared = await ShareService.shareBoundaryImage(
                            context,
                            boundaryKey: _boundaryKey,
                            text: widget.text,
                            contentType: widget.contentType,
                            itemId: widget.itemId,
                          );
                          if (shared && context.mounted) Navigator.pop(context);
                        }),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      label: l10n.shareLink,
                      icon: Icons.share_rounded,
                      style: GlassButtonStyle.light,
                      expanded: true,
                      onPressed: _busy
                          ? null
                          : () => _run(() async {
                                final shared = await ShareService.shareText(
                                  context,
                                  text: widget.text,
                                  contentType: widget.contentType,
                                  itemId: widget.itemId,
                                );
                                if (shared && context.mounted) {
                                  Navigator.pop(context);
                                }
                              }),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GlassButton(
                      label: l10n.copyLink,
                      icon: Icons.link_rounded,
                      style: GlassButtonStyle.light,
                      expanded: true,
                      onPressed: () async {
                        await ShareService.copy(widget.link);
                        if (!context.mounted) return;
                        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                          SnackBar(
                            content: Text(l10n.linkCopied),
                            backgroundColor: colorScheme.onPrimary,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
