import 'package:coc/config/helpers/errors.dart';
import 'package:coc/config/helpers/player_tag.dart';
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/navigation.dart';
import 'package:coc/presentation/providers/auth/auth_provider.dart';
import 'package:coc/presentation/providers/players/player_provider.dart';
import 'package:coc/presentation/screens/compare_screen.dart';
import 'package:coc/presentation/screens/stats_screen.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_background_variant.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_stack.dart';
import 'package:coc/presentation/widgets/liquid_glass.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Landing for `/p/:tag` links shared from the app.
class SharedPlayerScreen extends ConsumerStatefulWidget {
  static const name = 'shared-player-screen';

  final String playerTag;

  const SharedPlayerScreen({super.key, required this.playerTag});

  @override
  ConsumerState<SharedPlayerScreen> createState() => _SharedPlayerScreenState();
}

class _SharedPlayerScreenState extends ConsumerState<SharedPlayerScreen> {
  String get _tag => normalizePlayerTag(widget.playerTag);

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(playerProvider.notifier).loadPlayer(_tag);
      final linked = ref.read(linkedPlayerTagProvider).valueOrNull;
      if (linked != null && linked.isNotEmpty) {
        ref.read(playerProvider.notifier).loadPlayer(linked);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final session = ref.watch(playerProvider);
    final playerAsync = session.byTag[_tag];
    final linkedTag = ref.watch(linkedPlayerTagProvider).valueOrNull;
    final me = linkedTag == null || linkedTag.isEmpty
        ? null
        : session.byTag[normalizePlayerTag(linkedTag)]?.valueOrNull;

    final player = playerAsync?.valueOrNull;
    if (player != null) {
      final canCompare = me != null && normalizePlayerTag(me.tag) != _tag;
      return Stack(
        children: [
          StatsScreen(player: player, onBack: () => popOrGoHome(context)),
          if (canCompare)
            Positioned(
              left: 24,
              right: 24,
              bottom: 24 + MediaQuery.paddingOf(context).bottom,
              child: GlassButton(
                label: l10n.sharedPlayerCompareWithMe,
                icon: Icons.compare_arrows_rounded,
                expanded: true,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CompareScreen(
                      me: me,
                      initialOpponentTag: player.tag,
                      initialOpponentName: player.name,
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    }

    final error = playerAsync?.hasError == true ? playerAsync!.error : null;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppScreenStack(
        variant: AppScreenBackgroundVariant.stats,
        primary: colorScheme.onPrimary,
        secondary: colorScheme.secondary,
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: 6,
                top: 8,
                child: GlassBackButton(onPressed: () => popOrGoHome(context)),
              ),
              Center(
                child: error == null
                    ? const CircularProgressIndicator(strokeWidth: 2)
                    : Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.error_outline, size: 48, color: Colors.red),
                            const SizedBox(height: 16),
                            Text(
                              localizedApiError(error, l10n),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            GlassButton(
                              label: l10n.retry,
                              onPressed: () => ref
                                  .read(playerProvider.notifier)
                                  .loadPlayer(_tag, force: true),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
