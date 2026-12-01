import 'package:coc/config/theme/app_fonts.dart';
import 'package:coc/l10n/app_localizations.dart';
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/providers/auth/auth_provider.dart';
import 'package:coc/presentation/providers/growth/growth_providers.dart';
import 'package:coc/presentation/share/share_messages.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_background_variant.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_stack.dart';
import 'package:coc/presentation/widgets/liquid_glass.dart';
import 'package:coc/services/analytics_service.dart';
import 'package:coc/services/referral_service.dart';
import 'package:coc/services/share_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

String recruiterTierName(AppLocalizations l10n, RecruiterTier tier) {
  return switch (tier.index) {
    1 => l10n.recruiterTier1,
    2 => l10n.recruiterTier2,
    3 => l10n.recruiterTier3,
    4 => l10n.recruiterTier4,
    5 => l10n.recruiterTier5,
    _ => l10n.recruiterTier0,
  };
}

const _tierIcons = [
  Icons.person_outline_rounded,
  Icons.military_tech_outlined,
  Icons.military_tech_rounded,
  Icons.shield_rounded,
  Icons.workspace_premium_rounded,
  Icons.emoji_events_rounded,
];

class InviteScreen extends ConsumerStatefulWidget {
  const InviteScreen({super.key});

  @override
  ConsumerState<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends ConsumerState<InviteScreen> {
  final _codeController = TextEditingController();
  bool _redeeming = false;

  @override
  void initState() {
    super.initState();
    AnalyticsService.event('invite_screen_open');
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _redeem() async {
    final l10n = context.l10n;
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null || _redeeming) return;
    setState(() => _redeeming = true);
    final result = await ref.read(referralServiceProvider).redeem(
          uid: user.uid,
          rawCode: _codeController.text,
          accountCreatedAt: user.metadata.creationTime,
          playerTag: ref.read(linkedPlayerTagProvider).valueOrNull,
        );
    if (!mounted) return;
    setState(() => _redeeming = false);
    final message = switch (result) {
      RedeemResult.success => l10n.inviteSuccess,
      RedeemResult.invalidCode => l10n.inviteErrorInvalid,
      RedeemResult.ownCode => l10n.inviteErrorOwn,
      RedeemResult.alreadyRedeemed => l10n.inviteErrorAlready,
      RedeemResult.tooOld => l10n.inviteErrorTooOld,
      RedeemResult.failed => l10n.inviteErrorFailed,
    };
    if (result == RedeemResult.success) {
      await ReferralService.clearPendingCode();
      AnalyticsService.event('referral_redeemed', {'source': 'manual'});
      ref.invalidate(referralStatsProvider);
      _codeController.clear();
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final codeAsync = ref.watch(myReferralCodeProvider);
    final statsAsync = ref.watch(referralStatsProvider);
    final user = ref.watch(authStateProvider).valueOrNull;
    final created = user?.metadata.creationTime;
    final canRedeem = created == null ||
        DateTime.now().difference(created) <= kReferralRedeemWindow;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppScreenStack(
        variant: AppScreenBackgroundVariant.stats,
        primary: colorScheme.onPrimary,
        secondary: colorScheme.secondary,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: colorScheme.onPrimary,
              leadingWidth: 42,
              leading: const GlassBackLeading(),
              centerTitle: false,
              title: AppBarScreenTitle(l10n.inviteTitle),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Text(l10n.inviteHeadline, style: AppFonts.sectionTitle(fontSize: 18)),
                  const SizedBox(height: 6),
                  Text(l10n.inviteBody, style: AppFonts.scrimBody()),
                  const SizedBox(height: 16),
                  _Card(
                    child: codeAsync.when(
                      loading: () => const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                      ),
                      error: (_, __) => Column(
                        children: [
                          Text(l10n.inviteLoadError, textAlign: TextAlign.center, style: AppFonts.cardLabel(fontSize: 12)),
                          const SizedBox(height: 12),
                          GlassButton(
                            label: l10n.retry,
                            onPressed: () => ref.invalidate(myReferralCodeProvider),
                          ),
                        ],
                      ),
                      data: (code) => code == null
                          ? const SizedBox.shrink()
                          : _CodeBlock(code: code),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Card(
                    child: statsAsync.when(
                      loading: () => const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                      ),
                      error: (_, __) => Text(l10n.inviteLoadError, style: AppFonts.cardLabel()),
                      data: (stats) => _TierBlock(stats: stats),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(l10n.inviteHowItWorks, style: AppFonts.sectionTitle(fontSize: 13)),
                  const SizedBox(height: 8),
                  _Step(number: 1, text: l10n.inviteStep1),
                  _Step(number: 2, text: l10n.inviteStep2),
                  _Step(number: 3, text: l10n.inviteStep3),
                  if (canRedeem && statsAsync.valueOrNull?.redeemedCode == null) ...[
                    const SizedBox(height: 20),
                    Text(l10n.inviteHaveCode, style: AppFonts.sectionTitle(fontSize: 13)),
                    const SizedBox(height: 8),
                    _Card(
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _codeController,
                              textCapitalization: TextCapitalization.characters,
                              maxLength: 6,
                              decoration: InputDecoration(
                                hintText: l10n.inviteEnterCode,
                                counterText: '',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GlassButton.compact(
                            label: l10n.inviteRedeemButton,
                            onPressed: _redeeming ? null : _redeem,
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (statsAsync.valueOrNull?.redeemedCode != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      l10n.inviteRedeemed(statsAsync.valueOrNull!.redeemedCode!),
                      style: AppFonts.scrimCaption(fontSize: 11),
                    ),
                  ],
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _CodeBlock extends StatelessWidget {
  final String code;

  const _CodeBlock({required this.code});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Text(l10n.inviteYourCode, style: AppFonts.cardLabel(fontSize: 11)),
        const SizedBox(height: 6),
        SelectableText(
          code,
          style: TextStyle(
            fontFamily: AppFonts.primary,
            fontSize: 34,
            letterSpacing: 6,
            color: colorScheme.onPrimary,
          ),
        ),
        const SizedBox(height: 14),
        GlassButton(
          label: l10n.inviteShareButton,
          icon: Icons.share_rounded,
          expanded: true,
          onPressed: () async {
            await ShareService.shareText(
              context,
              text: ShareMessages.invite(l10n, code),
              contentType: 'invite',
              itemId: code,
            );
          },
        ),
        const SizedBox(height: 8),
        GlassButton(
          label: l10n.inviteCopyCode,
          icon: Icons.copy_rounded,
          style: GlassButtonStyle.light,
          expanded: true,
          onPressed: () async {
            await ShareService.copy(code);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.inviteCodeCopied)),
            );
          },
        ),
      ],
    );
  }
}

class _TierBlock extends StatelessWidget {
  final ReferralStats stats;

  const _TierBlock({required this.stats});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final tier = stats.tier;
    final next = tier.next;
    final progress = next == null
        ? 1.0
        : ((stats.invited - tier.minInvites) / (next.minInvites - tier.minInvites))
            .clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colorScheme.secondary.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(_tierIcons[tier.index], color: colorScheme.onPrimary, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recruiterTierName(l10n, tier),
                    style: TextStyle(
                      fontFamily: AppFonts.primary,
                      fontSize: 18,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  Text(l10n.inviteRecruits(stats.invited), style: AppFonts.cardLabel(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colorScheme.secondary.withValues(alpha: 0.3),
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          next == null
              ? l10n.inviteMaxTier
              : l10n.inviteNextTier(
                  next.minInvites - stats.invited,
                  recruiterTierName(l10n, next),
                ),
          style: AppFonts.cardLabel(fontSize: 11),
        ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final int number;
  final String text;

  const _Step({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor: colorScheme.primary,
            child: Text(
              '$number',
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AppFonts.scrimBody())),
        ],
      ),
    );
  }
}
