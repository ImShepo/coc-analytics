import 'package:coc/config/helpers/clan_report.dart';
import 'package:coc/config/helpers/clan_tag.dart';
import 'package:coc/config/helpers/player_tag.dart';
import 'package:coc/config/theme/app_fonts.dart';
import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/current_clan_war.dart';
import 'package:coc/domain/entities/member_list.dart';
import 'package:coc/l10n/category_unit_l10n.dart';
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/providers/clans/clan_info_provider.dart';
import 'package:coc/presentation/providers/clans/current_war_provider.dart';
import 'package:coc/presentation/providers/growth/growth_providers.dart';
import 'package:coc/presentation/share/share_actions.dart';
import 'package:coc/presentation/share/share_messages.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_background_variant.dart';
import 'package:coc/presentation/widgets/backgrounds/app_screen_stack.dart';
import 'package:coc/presentation/widgets/coc_network_image.dart';
import 'package:coc/presentation/widgets/liquid_glass.dart';
import 'package:coc/services/analytics_service.dart';
import 'package:coc/services/clan_presence_service.dart';
import 'package:coc/services/share_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Leader tools: who uses the app, war reminders, season report, recruiting.
class ClanHubScreen extends ConsumerStatefulWidget {
  final String clanTag;

  const ClanHubScreen({super.key, required this.clanTag});

  @override
  ConsumerState<ClanHubScreen> createState() => _ClanHubScreenState();
}

class _ClanHubScreenState extends ConsumerState<ClanHubScreen> {
  late final String _tag = normalizeClanTag(widget.clanTag);

  @override
  void initState() {
    super.initState();
    AnalyticsService.event('clan_hub_open');
    Future.microtask(() {
      if (!mounted) return;
      ref.read(clanInfoProvider.notifier).loadClan(_tag);
      ref.read(currentWarProvider.notifier).load(_tag);
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(clanAppUsersProvider(_tag));
    await Future.wait([
      ref.read(clanInfoProvider.notifier).refreshClan(_tag),
      ref.read(currentWarProvider.notifier).load(_tag, force: true),
    ]);
  }

  String? get _code => ref.read(myReferralCodeProvider).valueOrNull;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final clan = ref.watch(clanInfoProvider.select((s) => s.byTag[_tag]));
    final warAsync = ref.watch(currentWarProvider.select((s) => s.byTag[_tag]));
    final appUsersAsync = ref.watch(clanAppUsersProvider(_tag));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppScreenStack(
        variant: AppScreenBackgroundVariant.clan,
        primary: colorScheme.onPrimary,
        secondary: colorScheme.secondary,
        child: RefreshIndicator(
          onRefresh: _refresh,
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
                title: AppBarScreenTitle(clan?.name ?? l10n.clanHubTitle),
                actions: [
                  if (clan != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GlassIconButton(
                        icon: Icons.ios_share_rounded,
                        tooltip: l10n.shareAction,
                        style: GlassButtonStyle.ghostOnDark,
                        onPressed: () => shareClan(context, ref, clan),
                      ),
                    ),
                ],
              ),
              if (clan == null)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 32),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _AppUsersCard(
                        clan: clan,
                        appUsersAsync: appUsersAsync,
                        onInvite: () => ShareService.shareText(
                          context,
                          text: ShareMessages.inviteClan(l10n, clan.name, _code),
                          contentType: 'clan_invite',
                          itemId: clan.tag,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _WarCard(
                        warAsync: warAsync,
                        onShare: (war, reminder) => ShareService.shareText(
                          context,
                          text: ShareMessages.warReminder(l10n, war, reminder, ref: _code),
                          contentType: 'war_reminder',
                          itemId: clan.tag,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _ReportCard(
                        clan: clan,
                        onShare: (report) => ShareService.shareText(
                          context,
                          text: ShareMessages.report(l10n, clan, report, ref: _code),
                          contentType: 'clan_report',
                          itemId: clan.tag,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _HubCard(
                        title: l10n.clanHubRecruitSection,
                        icon: Icons.campaign_rounded,
                        children: [
                          Text(l10n.clanHubRecruitHint, style: AppFonts.cardLabel(fontSize: 12)),
                          const SizedBox(height: 12),
                          GlassButton(
                            label: l10n.clanHubShareRecruit,
                            icon: Icons.campaign_rounded,
                            expanded: true,
                            onPressed: () => ShareService.shareText(
                              context,
                              text: ShareMessages.recruit(l10n, clan, ref: _code),
                              contentType: 'recruit',
                              itemId: clan.tag,
                            ),
                          ),
                        ],
                      ),
                    ]),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HubCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _HubCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontSize: 12,
                    letterSpacing: 0.4,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _AppUsersCard extends StatelessWidget {
  final Clan clan;
  final AsyncValue<List<ClanAppUser>> appUsersAsync;
  final VoidCallback onInvite;

  const _AppUsersCard({
    required this.clan,
    required this.appUsersAsync,
    required this.onInvite,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final memberTags = {
      for (final m in clan.memberList) normalizePlayerTag(m.tag): m,
    };
    final users = (appUsersAsync.valueOrNull ?? const <ClanAppUser>[])
        .where((u) => memberTags.containsKey(normalizePlayerTag(u.playerTag)))
        .toList();
    final total = clan.memberList.isEmpty ? clan.members : clan.memberList.length;
    final ratio = total == 0 ? 0.0 : (users.length / total).clamp(0.0, 1.0);

    return _HubCard(
      title: l10n.clanHubAppUsersTitle,
      icon: Icons.groups_rounded,
      children: [
        if (appUsersAsync.isLoading && !appUsersAsync.hasValue)
          const Center(child: CircularProgressIndicator(strokeWidth: 2))
        else ...[
          Text(
            l10n.clanHubAppUsers(users.length, total),
            style: TextStyle(
              fontFamily: AppFonts.primary,
              fontSize: 15,
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: colorScheme.secondary.withValues(alpha: 0.3),
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            users.length <= 1 ? l10n.clanHubNoneYet : l10n.clanHubAppUsersHint,
            style: AppFonts.cardLabel(fontSize: 11),
          ),
          if (users.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final user in users)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    avatar: Icon(Icons.check_circle_rounded, size: 16, color: colorScheme.primary),
                    label: Text(
                      memberTags[normalizePlayerTag(user.playerTag)]?.name ?? user.name,
                      style: const TextStyle(fontSize: 11),
                    ),
                    backgroundColor: colorScheme.secondary.withValues(alpha: 0.35),
                    side: BorderSide.none,
                  ),
              ],
            ),
          ],
        ],
        const SizedBox(height: 12),
        GlassButton(
          label: l10n.clanHubInviteClan,
          icon: Icons.person_add_alt_1_rounded,
          expanded: true,
          onPressed: onInvite,
        ),
      ],
    );
  }
}

class _WarCard extends StatelessWidget {
  final AsyncValue<CurrentClanWar>? warAsync;
  final void Function(CurrentClanWar war, WarReminder reminder) onShare;

  const _WarCard({required this.warAsync, required this.onShare});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final war = warAsync?.valueOrNull;

    final List<Widget> body;
    if (warAsync == null || (warAsync!.isLoading && war == null)) {
      body = [const Center(child: CircularProgressIndicator(strokeWidth: 2))];
    } else if (war == null) {
      body = [Text(l10n.clanHubWarUnavailable, style: AppFonts.cardLabel(fontSize: 12))];
    } else {
      final reminder = warReminder(war);
      if (reminder == null) {
        body = [
          Text(
            war.state == ClanWarState.preparation
                ? l10n.clanHubWarPreparation(war.opponent?.name ?? '?')
                : l10n.clanHubWarNone,
            style: AppFonts.cardLabel(fontSize: 12),
          ),
        ];
      } else {
        body = [
          Row(
            children: [
              if ((war.opponent?.badgeUrl ?? '').isNotEmpty) ...[
                CocNetworkImage(url: war.opponent!.badgeUrl, width: 28, height: 28),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  l10n.clanHubWarVs(war.opponent?.name ?? '?'),
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontSize: 14,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
              Text(
                '${war.clan?.stars ?? 0} - ${war.opponent?.stars ?? 0} ★',
                style: AppFonts.cardLabel(fontSize: 13),
              ),
            ],
          ),
          if (reminder.timeLeft != null) ...[
            const SizedBox(height: 4),
            Text(
              l10n.shareWarReminderTime(ShareMessages.formatDuration(reminder.timeLeft!)),
              style: AppFonts.cardLabel(fontSize: 11),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            reminder.isEmpty
                ? l10n.clanHubWarAllDone
                : l10n.clanHubWarPending(reminder.attacksLeft),
            style: TextStyle(
              fontFamily: AppFonts.primary,
              fontSize: 13,
              color: reminder.isEmpty ? colorScheme.primary : Colors.orange.shade800,
            ),
          ),
          const SizedBox(height: 6),
          for (final member in reminder.pending.take(12))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    child: Text('${member.mapPosition}.', style: AppFonts.cardLabel(fontSize: 11)),
                  ),
                  Expanded(
                    child: Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.cardLabel(fontSize: 12),
                    ),
                  ),
                  Text(
                    '${member.attacksUsed}/${reminder.attacksPerMember}',
                    style: AppFonts.cardLabel(fontSize: 12),
                  ),
                ],
              ),
            ),
          if (reminder.pending.length > 12)
            Text('+${reminder.pending.length - 12}', style: AppFonts.cardLabel(fontSize: 11)),
          const SizedBox(height: 12),
          GlassButton(
            label: l10n.clanHubShareReminder,
            icon: Icons.notifications_active_rounded,
            expanded: true,
            onPressed: () => onShare(war, reminder),
          ),
        ];
      }
    }

    return _HubCard(
      title: l10n.clanHubWarSection,
      icon: Icons.local_fire_department_rounded,
      children: body,
    );
  }
}

class _ReportCard extends StatelessWidget {
  final Clan clan;
  final void Function(ClanReport report) onShare;

  const _ReportCard({required this.clan, required this.onShare});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final report = ClanReport.from(clan);

    Widget metric(String label, String value) => Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: AppFonts.primary,
                    fontSize: 16,
                    color: colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(label, style: AppFonts.cardLabel(fontSize: 9)),
              ],
            ),
          ),
        );

    Widget memberLine(MemberList member, String value) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppFonts.cardLabel(fontSize: 12),
                ),
              ),
              Text(
                context.l10n.memberRoleLabel(member.role),
                style: AppFonts.cardLabel(fontSize: 9),
              ),
              const SizedBox(width: 10),
              Text(value, style: AppFonts.cardLabel(fontSize: 12)),
            ],
          ),
        );

    return _HubCard(
      title: l10n.clanHubReportSection,
      icon: Icons.insights_rounded,
      children: [
        Row(
          children: [
            metric(l10n.clanHubTotalDonations, '${report.totalDonations}'),
            const SizedBox(width: 6),
            metric(l10n.clanHubTotalReceived, '${report.totalReceived}'),
            const SizedBox(width: 6),
            metric(l10n.clanHubAvgTrophies, '${report.averageTrophies}'),
          ],
        ),
        if (report.townHalls.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.clanHubTownHalls, style: AppFonts.sectionTitle(fontSize: 11)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final entry in report.townHalls)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${l10n.townHallShort(entry.key)} × ${entry.value}',
                    style: AppFonts.cardLabel(fontSize: 11),
                  ),
                ),
            ],
          ),
        ],
        if (report.topDonors.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.clanHubTopDonors, style: AppFonts.sectionTitle(fontSize: 11)),
          const SizedBox(height: 4),
          for (final member in report.topDonors) memberLine(member, '${member.donations}'),
        ],
        if (report.lowRatio.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.clanHubLowRatio, style: AppFonts.sectionTitle(fontSize: 11)),
          const SizedBox(height: 4),
          for (final member in report.lowRatio)
            memberLine(member, '${member.donations} / ${member.donationsReceived}'),
        ],
        if (report.noDonations.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            l10n.clanHubNoDonations(report.noDonations.length),
            style: AppFonts.sectionTitle(fontSize: 11),
          ),
          const SizedBox(height: 4),
          for (final member in report.noDonations.take(8))
            memberLine(member, '${member.donationsReceived} ↓'),
          if (report.noDonations.length > 8)
            Text('+${report.noDonations.length - 8}', style: AppFonts.cardLabel(fontSize: 11)),
        ],
        const SizedBox(height: 8),
        Text(l10n.clanHubSeasonNote, style: AppFonts.cardLabel(fontSize: 10)),
        const SizedBox(height: 12),
        GlassButton(
          label: l10n.clanHubShareReport,
          icon: Icons.ios_share_rounded,
          expanded: true,
          onPressed: () => onShare(report),
        ),
      ],
    );
  }
}
