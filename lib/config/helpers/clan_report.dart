import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/current_clan_war.dart';
import 'package:coc/domain/entities/member_list.dart';

/// Season snapshot leaders use to decide promotions, kicks, and recruiting.
/// Donation counters reset every season, so zeros early in a season are normal.
class ClanReport {
  final int memberCount;
  final int totalDonations;
  final int totalReceived;
  final int averageTrophies;
  final List<MapEntry<int, int>> townHalls;
  final List<MemberList> topDonors;
  final List<MemberList> noDonations;
  final List<MemberList> lowRatio;

  const ClanReport({
    required this.memberCount,
    required this.totalDonations,
    required this.totalReceived,
    required this.averageTrophies,
    required this.townHalls,
    required this.topDonors,
    required this.noDonations,
    required this.lowRatio,
  });

  static const _lowRatioMinReceived = 300;

  factory ClanReport.from(Clan clan) {
    final members = clan.memberList;
    final totalDonations = members.fold<int>(0, (sum, m) => sum + m.donations);
    final totalReceived =
        members.fold<int>(0, (sum, m) => sum + m.donationsReceived);
    final averageTrophies = members.isEmpty
        ? 0
        : members.fold<int>(0, (sum, m) => sum + m.trophies) ~/ members.length;

    final thCounts = <int, int>{};
    for (final member in members) {
      if (member.townHallLevel <= 0) continue;
      thCounts[member.townHallLevel] = (thCounts[member.townHallLevel] ?? 0) + 1;
    }
    final townHalls = thCounts.entries.toList()
      ..sort((a, b) => b.key.compareTo(a.key));

    final topDonors = members.where((m) => m.donations > 0).toList()
      ..sort((a, b) => b.donations.compareTo(a.donations));

    final noDonations = members.where((m) => m.donations == 0).toList()
      ..sort((a, b) => b.donationsReceived.compareTo(a.donationsReceived));

    final lowRatio = members
        .where((m) =>
            m.donations > 0 &&
            m.donationsReceived >= _lowRatioMinReceived &&
            m.donations * 3 < m.donationsReceived)
        .toList()
      ..sort((a, b) => (b.donationsReceived - b.donations)
          .compareTo(a.donationsReceived - a.donations));

    return ClanReport(
      memberCount: members.length,
      totalDonations: totalDonations,
      totalReceived: totalReceived,
      averageTrophies: averageTrophies,
      townHalls: townHalls,
      topDonors: topDonors.take(5).toList(),
      noDonations: noDonations,
      lowRatio: lowRatio.take(5).toList(),
    );
  }
}

class WarReminder {
  final List<CurrentWarMember> pending;
  final int attacksLeft;
  final int attacksPerMember;
  final Duration? timeLeft;

  const WarReminder({
    required this.pending,
    required this.attacksLeft,
    required this.attacksPerMember,
    required this.timeLeft,
  });

  bool get isEmpty => pending.isEmpty;
}

/// Members of the viewer's side who still have attacks to use.
WarReminder? warReminder(CurrentClanWar war, {DateTime? now}) {
  final clan = war.clan;
  if (clan == null || war.state != ClanWarState.inWar) return null;
  final perMember = war.attacksPerMember <= 0 ? 1 : war.attacksPerMember;
  final pending = clan.members
      .where((m) => m.attacksUsed < perMember)
      .toList()
    ..sort((a, b) => a.mapPosition.compareTo(b.mapPosition));
  final attacksLeft =
      pending.fold<int>(0, (sum, m) => sum + (perMember - m.attacksUsed));
  final end = war.endTime;
  final left = end?.difference((now ?? DateTime.now()).toUtc());
  return WarReminder(
    pending: pending,
    attacksLeft: attacksLeft,
    attacksPerMember: perMember,
    timeLeft: left == null || left.isNegative ? null : left,
  );
}
