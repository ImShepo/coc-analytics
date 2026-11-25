import 'package:coc/config/helpers/clan_report.dart';
import 'package:coc/config/helpers/player_tag.dart';
import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/current_clan_war.dart';
import 'package:coc/domain/entities/player.dart' show Player;
import 'package:coc/l10n/app_localizations.dart';
import 'package:coc/services/share_links.dart';

/// Ready-to-paste texts for WhatsApp, Discord, Reddit, and the in-game chat.
abstract final class ShareMessages {
  static String player(AppLocalizations l10n, Player player, {String? ref}) {
    return l10n.sharePlayerText(
      player.name,
      playerTagToDisplay(player.tag),
      '${player.townHallLevel}',
      '${player.trophies}',
      ShareLinks.player(player.tag, ref: ref).toString(),
    );
  }

  static String clan(AppLocalizations l10n, Clan clan, {String? ref}) {
    return l10n.shareClanText(
      clan.name,
      clan.tag,
      '${clan.members}',
      ShareLinks.clan(clan.tag, ref: ref).toString(),
    );
  }

  static String recruit(AppLocalizations l10n, Clan clan, {String? ref}) {
    return l10n.shareRecruitText(
      clan.name,
      clan.tag,
      '${clan.clanLevel}',
      '${clan.members}',
      '${clan.requiredTownhallLevel}',
      '${clan.requiredTrophies}',
      l10n.warFrequencyLabel(clan.warFrequency),
      ShareLinks.clan(clan.tag, ref: ref).toString(),
    );
  }

  static String report(
    AppLocalizations l10n,
    Clan clan,
    ClanReport report, {
    String? ref,
  }) {
    final lines = <String>[
      l10n.shareReportHeader(clan.name),
      l10n.shareReportTotals(
        '${report.totalDonations}',
        '${report.totalReceived}',
        '${report.averageTrophies}',
      ),
    ];
    if (report.topDonors.isNotEmpty) {
      lines
        ..add('')
        ..add(l10n.shareReportTopDonors);
      for (var i = 0; i < report.topDonors.length; i++) {
        final member = report.topDonors[i];
        lines.add('${i + 1}. ${member.name} — ${member.donations}');
      }
    }
    if (report.noDonations.isNotEmpty) {
      lines
        ..add('')
        ..add(l10n.shareReportNoDonations(report.noDonations.length));
    }
    lines
      ..add('')
      ..add(l10n.shareReportFooter(ShareLinks.clan(clan.tag, ref: ref).toString()));
    return lines.join('\n');
  }

  static String warReminder(
    AppLocalizations l10n,
    CurrentClanWar war,
    WarReminder reminder, {
    String? ref,
  }) {
    final clan = war.clan!;
    final lines = <String>[
      l10n.shareWarReminderHeader(war.opponent?.name ?? '?'),
      '${clan.stars} ★ ${clan.destructionPercentage.toStringAsFixed(1)}%  —  '
          '${war.opponent?.stars ?? 0} ★ '
          '${(war.opponent?.destructionPercentage ?? 0).toStringAsFixed(1)}%',
    ];
    if (reminder.timeLeft != null) {
      lines.add(l10n.shareWarReminderTime(formatDuration(reminder.timeLeft!)));
    }
    lines.add('');
    if (reminder.isEmpty) {
      lines.add(l10n.shareWarReminderAllDone);
    } else {
      lines.add(l10n.shareWarReminderPending(reminder.attacksLeft));
      for (final member in reminder.pending) {
        lines.add(l10n.shareWarReminderLine(
          member.name,
          '${member.attacksUsed}',
          '${reminder.attacksPerMember}',
        ));
      }
    }
    lines
      ..add('')
      ..add(l10n.shareWarReminderFooter(
        ShareLinks.clan(clan.tag, ref: ref).toString(),
      ));
    return lines.join('\n');
  }

  static String invite(AppLocalizations l10n, String code) {
    return l10n.shareInviteText(code, ShareLinks.invite(code).toString());
  }

  static String inviteClan(AppLocalizations l10n, String clanName, String? code) {
    final link = code == null
        ? ShareLinks.playStore().toString()
        : ShareLinks.invite(code).toString();
    return l10n.shareInviteClanText(clanName, link);
  }

  static String formatDuration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    if (hours <= 0) return '${minutes}m';
    return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
  }
}
