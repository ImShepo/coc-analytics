import 'package:coc/config/helpers/clan_report.dart';
import 'package:coc/domain/entities/badge_urls.dart';
import 'package:coc/domain/entities/chat_language.dart';
import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/clan_capital.dart';
import 'package:coc/domain/entities/current_clan_war.dart';
import 'package:coc/domain/entities/league.dart';
import 'package:coc/domain/entities/league_class.dart';
import 'package:coc/domain/entities/league_icon_urls.dart';
import 'package:coc/domain/entities/location.dart';
import 'package:coc/domain/entities/member_list.dart';
import 'package:coc/services/referral_service.dart';
import 'package:coc/services/share_links.dart';
import 'package:flutter_test/flutter_test.dart';

MemberList _member(String name, {int th = 15, int donations = 0, int received = 0}) {
  return MemberList(
    tag: '#$name',
    name: name,
    role: 'member',
    townHallLevel: th,
    expLevel: 200,
    league: LeagueClass(
      id: 1,
      name: 'Legend',
      iconUrls: LeagueIconUrls(small: '', tiny: '', medium: ''),
    ),
    trophies: 5000,
    builderBaseTrophies: 0,
    clanRank: 1,
    previousClanRank: 1,
    donations: donations,
    donationsReceived: received,
    builderBaseLeague: League(id: 0, name: ''),
  );
}

Clan _clan(List<MemberList> members) {
  return Clan(
    tag: '#2GQYGPLOC',
    name: 'Test',
    type: 'open',
    description: '',
    location: Location(id: 0, name: '', isCountry: false, countryCode: ''),
    isFamilyFriendly: false,
    badgeUrls: BadgeUrls(small: '', large: '', medium: ''),
    clanLevel: 10,
    clanPoints: 0,
    clanBuilderBasePoints: 0,
    clanCapitalPoints: 0,
    capitalLeague: League(id: 0, name: ''),
    requiredTrophies: 0,
    warFrequency: 'always',
    warWinStreak: 0,
    warWins: 0,
    warTies: 0,
    warLosses: 0,
    isWarLogPublic: true,
    warLeague: League(id: 0, name: ''),
    members: members.length,
    memberList: members,
    labels: const [],
    requiredBuilderBaseTrophies: 0,
    requiredTownhallLevel: 0,
    clanCapital: const ClanCapital(),
    chatLanguage: ChatLanguage(id: 0, name: '', languageCode: ''),
  );
}

CurrentWarMember _warMember(String name, int position, int attacks) {
  return CurrentWarMember(
    tag: '#$name',
    name: name,
    townHallLevel: 15,
    mapPosition: position,
    opponentAttacks: 0,
    attacks: [
      for (var i = 0; i < attacks; i++)
        CurrentWarAttack(
          attackerTag: '#$name',
          defenderTag: '#D$i',
          stars: 3,
          destructionPercentage: 100,
          order: i,
        ),
    ],
  );
}

void main() {
  group('ShareLinks', () {
    test('player link goes through open.html with the bare tag and ref', () {
      final uri = ShareLinks.player('#abc123', ref: 'XYZ234');
      expect(uri.path, '/coc-analytics/open.html');
      expect(uri.queryParameters['to'], 'p/ABC123');
      expect(uri.queryParameters['ref'], 'XYZ234');
    });

    test('clan link accepts encoded tags', () {
      final uri = ShareLinks.clan('%232GQYGPLOC');
      expect(uri.queryParameters['to'], 'clan/2GQYGPLOC');
      expect(uri.queryParameters.containsKey('ref'), isFalse);
    });

    test('install referrer ref is extracted from encoded and plain strings', () {
      expect(
        ShareLinks.refFromInstallReferrer('utm_source=share&ref=ABC234'),
        'ABC234',
      );
      expect(
        ShareLinks.refFromInstallReferrer('utm_source%3Dshare%26ref%3DABC234'),
        'ABC234',
      );
      expect(ShareLinks.refFromInstallReferrer('utm_source=google-play'), isNull);
      expect(ShareLinks.refFromInstallReferrer(null), isNull);
    });
  });

  group('ReferralService codes', () {
    test('normalizes and validates codes', () {
      expect(ReferralService.normalizeCode(' ab-c 23x '), 'ABC23X');
      expect(ReferralService.isValidCode('ABC23X'), isTrue);
      expect(ReferralService.isValidCode('ABC23'), isFalse);
    });

    test('recruiter tiers follow invite counts', () {
      expect(RecruiterTier.forCount(0).index, 0);
      expect(RecruiterTier.forCount(1).index, 1);
      expect(RecruiterTier.forCount(4).index, 2);
      expect(RecruiterTier.forCount(10).index, 4);
      expect(RecruiterTier.forCount(99).next, isNull);
    });
  });

  group('ClanReport', () {
    test('ranks donors and flags non-donors and low ratio', () {
      final report = ClanReport.from(_clan([
        _member('A', donations: 900, received: 100),
        _member('B', th: 14, donations: 50, received: 600),
        _member('C', th: 14, received: 200),
        _member('D', th: 13),
      ]));
      expect(report.totalDonations, 950);
      expect(report.topDonors.map((m) => m.name), ['A', 'B']);
      expect(report.noDonations.map((m) => m.name), ['C', 'D']);
      expect(report.lowRatio.map((m) => m.name), ['B']);
      expect(report.townHalls.first.key, 15);
      expect(report.townHalls[1].value, 2);
    });
  });

  group('warReminder', () {
    CurrentClanWar war(ClanWarState state, List<CurrentWarMember> members) {
      return CurrentClanWar(
        state: state,
        teamSize: members.length,
        attacksPerMember: 2,
        preparationStartTime: null,
        startTime: null,
        endTime: DateTime.utc(2026, 1, 1, 12),
        clan: CurrentWarClan(
          tag: '#2GQYGPLOC',
          name: 'Test',
          badgeUrl: '',
          attacks: 0,
          stars: 0,
          destructionPercentage: 0,
          members: members,
        ),
        opponent: null,
      );
    }

    test('lists members with attacks left in map order', () {
      final reminder = warReminder(
        war(ClanWarState.inWar, [
          _warMember('C', 3, 0),
          _warMember('A', 1, 2),
          _warMember('B', 2, 1),
        ]),
        now: DateTime.utc(2026, 1, 1, 9, 30),
      )!;
      expect(reminder.pending.map((m) => m.name), ['B', 'C']);
      expect(reminder.attacksLeft, 3);
      expect(reminder.timeLeft, const Duration(hours: 2, minutes: 30));
    });

    test('is null outside battle day', () {
      expect(warReminder(war(ClanWarState.preparation, [])), isNull);
    });
  });
}
