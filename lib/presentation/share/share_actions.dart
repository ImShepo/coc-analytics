import 'package:coc/config/helpers/player_tag.dart';
import 'package:coc/domain/entities/clan.dart';
import 'package:coc/domain/entities/player.dart' show Player;
import 'package:coc/l10n/locale_extensions.dart';
import 'package:coc/presentation/providers/growth/growth_providers.dart';
import 'package:coc/presentation/share/share_messages.dart';
import 'package:coc/presentation/widgets/share/share_cards.dart';
import 'package:coc/presentation/widgets/share/share_sheet.dart';
import 'package:coc/services/share_links.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Every shared link carries the sharer's invite code, so shares count as invites.
String? _myCode(WidgetRef ref) => ref.read(myReferralCodeProvider).valueOrNull;

Future<void> sharePlayer(BuildContext context, WidgetRef ref, Player player) {
  final code = _myCode(ref);
  return showShareSheet(
    context,
    card: PlayerShareCard(player: player),
    text: ShareMessages.player(context.l10n, player, ref: code),
    link: ShareLinks.player(player.tag, ref: code).toString(),
    contentType: 'player',
    itemId: normalizePlayerTag(player.tag),
  );
}

Future<void> shareClan(BuildContext context, WidgetRef ref, Clan clan) {
  final code = _myCode(ref);
  return showShareSheet(
    context,
    card: ClanShareCard(clan: clan),
    text: ShareMessages.clan(context.l10n, clan, ref: code),
    link: ShareLinks.clan(clan.tag, ref: code).toString(),
    contentType: 'clan',
    itemId: clan.tag,
  );
}
