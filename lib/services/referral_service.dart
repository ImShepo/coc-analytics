import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coc/services/share_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _pendingCodeKey = 'pending_referral_code';
const _installReferrerCheckedKey = 'install_referrer_checked';
const _codeCacheKeyPrefix = 'referral_code_';

/// Accounts older than this cannot redeem an invite.
const kReferralRedeemWindow = Duration(days: 14);

enum RedeemResult { success, invalidCode, ownCode, alreadyRedeemed, tooOld, failed }

class RecruiterTier {
  final int index;
  final int minInvites;

  const RecruiterTier(this.index, this.minInvites);

  static const all = [
    RecruiterTier(0, 0),
    RecruiterTier(1, 1),
    RecruiterTier(2, 3),
    RecruiterTier(3, 5),
    RecruiterTier(4, 10),
    RecruiterTier(5, 25),
  ];

  static RecruiterTier forCount(int count) =>
      all.lastWhere((tier) => count >= tier.minInvites);

  RecruiterTier? get next => index + 1 < all.length ? all[index + 1] : null;
}

/// Invite codes and attribution, stored only in Firestore:
///
/// - `referralCodes/{code}` → `{uid}` (unique, immutable)
/// - `referrals/{inviteeUid}` → `{code, referrerUid}` (one per account)
class ReferralService {
  ReferralService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  static const _timeout = Duration(seconds: 8);
  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _installReferrerChannel =
      MethodChannel('com.imshepo.coc/install_referrer');

  static String normalizeCode(String raw) =>
      raw.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static bool isValidCode(String code) =>
      RegExp(r'^[A-Z0-9]{6}$').hasMatch(code);

  Future<String> ensureCode(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('$_codeCacheKeyPrefix$uid');
    if (cached != null && cached.isNotEmpty) return cached;

    final userRef = _db.collection('users').doc(uid);
    final snap = await userRef.get().timeout(_timeout);
    final existing = snap.data()?['referralCode'] as String?;
    if (existing != null && existing.isNotEmpty) {
      await prefs.setString('$_codeCacheKeyPrefix$uid', existing);
      return existing;
    }

    final random = Random.secure();
    for (var attempt = 0; attempt < 6; attempt++) {
      final code = List.generate(
        6,
        (_) => _alphabet[random.nextInt(_alphabet.length)],
      ).join();
      final codeRef = _db.collection('referralCodes').doc(code);
      final created = await _db.runTransaction<bool>((tx) async {
        final codeSnap = await tx.get(codeRef);
        if (codeSnap.exists) return false;
        tx.set(codeRef, {
          'uid': uid,
          'createdAt': FieldValue.serverTimestamp(),
        });
        tx.set(
          userRef,
          {
            'referralCode': code,
            'updatedAt': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
        return true;
      }).timeout(_timeout);
      if (created) {
        await prefs.setString('$_codeCacheKeyPrefix$uid', code);
        return code;
      }
    }
    throw StateError('Could not allocate a referral code');
  }

  Future<int> invitedCount(String uid) async {
    final snap = await _db
        .collection('referrals')
        .where('referrerUid', isEqualTo: uid)
        .count()
        .get()
        .timeout(_timeout);
    return snap.count ?? 0;
  }

  Future<String?> redeemedCode(String uid) async {
    final snap =
        await _db.collection('referrals').doc(uid).get().timeout(_timeout);
    return snap.data()?['code'] as String?;
  }

  Future<RedeemResult> redeem({
    required String uid,
    required String rawCode,
    required DateTime? accountCreatedAt,
    String? playerTag,
  }) async {
    final code = normalizeCode(rawCode);
    if (!isValidCode(code)) return RedeemResult.invalidCode;
    if (accountCreatedAt != null &&
        DateTime.now().difference(accountCreatedAt) > kReferralRedeemWindow) {
      return RedeemResult.tooOld;
    }

    try {
      final codeSnap =
          await _db.collection('referralCodes').doc(code).get().timeout(_timeout);
      final referrerUid = codeSnap.data()?['uid'] as String?;
      if (!codeSnap.exists || referrerUid == null) {
        return RedeemResult.invalidCode;
      }
      if (referrerUid == uid) return RedeemResult.ownCode;

      final referralRef = _db.collection('referrals').doc(uid);
      final existing = await referralRef.get().timeout(_timeout);
      if (existing.exists) return RedeemResult.alreadyRedeemed;

      await referralRef.set({
        'code': code,
        'referrerUid': referrerUid,
        if (playerTag != null && playerTag.isNotEmpty) 'playerTag': playerTag,
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
      return RedeemResult.success;
    } catch (e, st) {
      debugPrint('Referral redeem failed: $e\n$st');
      return RedeemResult.failed;
    }
  }

  // ---- Pending attribution (deep link, install referrer, manual) ----

  static Future<void> savePendingCode(String raw) async {
    final code = normalizeCode(raw);
    if (!isValidCode(code)) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pendingCodeKey, code);
  }

  static Future<String?> pendingCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_pendingCodeKey);
  }

  static Future<void> clearPendingCode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pendingCodeKey);
  }

  /// Reads the Play install referrer once per install (Android only).
  static Future<void> captureInstallReferrer() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_installReferrerCheckedKey) ?? false) return;
    try {
      final raw = await _installReferrerChannel
          .invokeMethod<String>('getInstallReferrer')
          .timeout(const Duration(seconds: 6));
      final code = ShareLinks.refFromInstallReferrer(raw);
      if (code != null && (prefs.getString(_pendingCodeKey) ?? '').isEmpty) {
        await savePendingCode(code);
      }
      await prefs.setBool(_installReferrerCheckedKey, true);
    } catch (e) {
      debugPrint('Install referrer unavailable: $e');
    }
  }
}
