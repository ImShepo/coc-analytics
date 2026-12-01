import 'package:coc/config/helpers/player_tag.dart';
import 'package:coc/config/helpers/town_hall_asset.dart';
import 'package:coc/config/theme/app_fonts.dart';
import 'package:coc/config/theme/app_theme.dart';
import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/player.dart' show Player;
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/widgets/coc_network_image.dart';
import 'package:flutter/material.dart';

/// Branded frame for images shared to chats and social networks.
class _ShareFrame extends StatelessWidget {
  final Widget child;

  const _ShareFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      width: 360,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/ClashOfClans.jpeg',
                fit: BoxFit.cover,
                cacheWidth: 720,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.onPrimaryColor.withValues(alpha: 0.72),
                      AppTheme.onPrimaryColor.withValues(alpha: 0.96),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  child,
                  const SizedBox(height: 16),
                  Container(
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.18),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.asset(
                          'assets/icon/app_icon.png',
                          width: 22,
                          height: 22,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'CoC Analytics',
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        l10n.shareCardGetApp,
                        style: const TextStyle(
                          fontFamily: AppFonts.primary,
                          color: AppTheme.secondaryColor,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;

  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  fontFamily: AppFonts.primary,
                  color: Colors.white,
                  fontSize: 18,
                  height: 1,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppFonts.primary,
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlayerShareCard extends StatelessWidget {
  final Player player;

  const PlayerShareCard({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final leagueIcon = player.league.iconUrls.medium;
    final clanBadge = player.clan.badgeUrls.small.isNotEmpty
        ? player.clan.badgeUrls.small
        : player.clan.badgeUrls.medium;

    return _ShareFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Image.asset(
                townHallAssetPath(player.townHallLevel),
                width: 64,
                height: 64,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.primary,
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),
                    Text(
                      '${playerTagToDisplay(player.tag)} · ${l10n.townHallShort(player.townHallLevel)}',
                      style: const TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppTheme.secondaryColor,
                        fontSize: 11,
                      ),
                    ),
                    if (player.clan.name.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (clanBadge.isNotEmpty) ...[
                            CocNetworkImage(url: clanBadge, width: 16, height: 16),
                            const SizedBox(width: 4),
                          ],
                          Flexible(
                            child: Text(
                              player.clan.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: AppFonts.primary,
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (leagueIcon.isNotEmpty)
                CocNetworkImage(url: leagueIcon, width: 48, height: 48),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatBox(label: l10n.shareCardTrophies, value: '${player.trophies}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardBest, value: '${player.bestTrophies}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardWarStars, value: '${player.warStars}'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _StatBox(label: l10n.shareCardLevel, value: '${player.expLevel}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardAttackWins, value: '${player.attackWins}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardDonations, value: '${player.donations}'),
            ],
          ),
        ],
      ),
    );
  }
}

class ClanShareCard extends StatelessWidget {
  final Clan clan;

  const ClanShareCard({super.key, required this.clan});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final badge = clan.badgeUrls.large.isNotEmpty
        ? clan.badgeUrls.large
        : clan.badgeUrls.medium;

    return _ShareFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (badge.isNotEmpty)
                CocNetworkImage(url: badge, width: 68, height: 68),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      clan.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.primary,
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),
                    Text(
                      clan.tag,
                      style: const TextStyle(
                        fontFamily: AppFonts.primary,
                        color: AppTheme.secondaryColor,
                        fontSize: 11,
                      ),
                    ),
                    if (clan.location.name.isNotEmpty)
                      Text(
                        clan.location.name,
                        style: TextStyle(
                          fontFamily: AppFonts.primary,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 11,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatBox(label: l10n.shareCardLevel, value: '${clan.clanLevel}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardMembers, value: '${clan.members}/50'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.shareCardPoints, value: '${clan.clanPoints}'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _StatBox(label: l10n.wins, value: '${clan.warWins}'),
              const SizedBox(width: 8),
              _StatBox(label: l10n.winStreak, value: '${clan.warWinStreak}'),
              const SizedBox(width: 8),
              _StatBox(
                label: l10n.requiredTownHall,
                value: clan.requiredTownhallLevel > 0
                    ? l10n.townHallShort(clan.requiredTownhallLevel)
                    : '—',
              ),
            ],
          ),
          if (clan.warLeague.name.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              '${l10n.clanWarLeague}: ${clan.warLeague.name}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.primary,
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
