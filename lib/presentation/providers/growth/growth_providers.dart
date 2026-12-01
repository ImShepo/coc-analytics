import 'package:coc/presentation/providers/auth/auth_provider.dart';
import 'package:coc/services/analytics_service.dart';
import 'package:coc/services/clan_presence_service.dart';
import 'package:coc/services/referral_service.dart';
import 'package:coc/services/review_prompter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final referralServiceProvider =
    Provider<ReferralService>((ref) => ReferralService());

final clanPresenceServiceProvider =
    Provider<ClanPresenceService>((ref) => ClanPresenceService());

/// The signed-in user's invite code (created on first use).
final myReferralCodeProvider = FutureProvider<String?>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return ref.read(referralServiceProvider).ensureCode(user.uid);
});

class ReferralStats {
  final int invited;
  final String? redeemedCode;

  const ReferralStats({required this.invited, this.redeemedCode});

  RecruiterTier get tier => RecruiterTier.forCount(invited);
}

final referralStatsProvider = FutureProvider<ReferralStats>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return const ReferralStats(invited: 0);
  final service = ref.read(referralServiceProvider);
  final results = await Future.wait<Object?>([
    service.invitedCount(user.uid).catchError((_) => 0),
    service.redeemedCode(user.uid).catchError((_) => null),
  ]);
  return ReferralStats(
    invited: results[0] as int,
    redeemedCode: results[1] as String?,
  );
});

final clanAppUsersProvider =
    FutureProvider.family<List<ClanAppUser>, String>((ref, clanTag) {
  return ref.read(clanPresenceServiceProvider).appUsers(clanTag);
});

/// Start-up growth tasks: install attribution, session count, auto-redeem.
final growthBootstrapProvider = Provider<void>((ref) {
  Future<void>(() async {
    await ReviewPrompter.recordSession();
    await ReferralService.captureInstallReferrer();
    await redeemPendingReferral(ref);
  });

  ref.listen<AsyncValue<User?>>(authStateProvider, (previous, next) {
    final user = next.valueOrNull;
    if (user == null || previous?.valueOrNull?.uid == user.uid) return;
    redeemPendingReferral(ref);
  });

  ref.listen<AsyncValue<String?>>(linkedPlayerTagProvider, (_, next) {
    final tag = next.valueOrNull;
    AnalyticsService.setUserProperty(
      'linked_player',
      tag == null || tag.isEmpty ? 'no' : 'yes',
    );
  });
});

Future<void> redeemPendingReferral(Ref ref) async {
  final user = ref.read(authStateProvider).valueOrNull;
  if (user == null) return;
  ref.read(myReferralCodeProvider.future).ignore();
  try {
    final code = await ReferralService.pendingCode();
    if (code == null) return;
    final result = await ref.read(referralServiceProvider).redeem(
          uid: user.uid,
          rawCode: code,
          accountCreatedAt: user.metadata.creationTime,
          playerTag: ref.read(linkedPlayerTagProvider).valueOrNull,
        );
    if (result != RedeemResult.failed) {
      await ReferralService.clearPendingCode();
    }
    if (result == RedeemResult.success) {
      await AnalyticsService.event('referral_redeemed', {'source': 'auto'});
      ref.invalidate(referralStatsProvider);
    }
  } catch (e) {
    debugPrint('Auto redeem failed: $e');
  }
}
