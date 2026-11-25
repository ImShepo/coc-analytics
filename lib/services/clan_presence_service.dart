import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coc/config/helpers/player_tag.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _lastPresenceKey = 'clan_presence_last';

class ClanAppUser {
  final String playerTag;
  final String name;
  final DateTime? updatedAt;

  const ClanAppUser({
    required this.playerTag,
    required this.name,
    this.updatedAt,
  });
}

/// Which members of a clan use the app:
/// `clanPresence/{clanTag}/users/{uid}` → `{playerTag, name, updatedAt}`.
class ClanPresenceService {
  ClanPresenceService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  static const _timeout = Duration(seconds: 8);
  static const _refreshEvery = Duration(hours: 20);

  static String clanKey(String clanTag) =>
      clanTag.trim().replaceAll('%23', '').replaceAll('#', '').toUpperCase();

  CollectionReference<Map<String, dynamic>> _users(String clanTag) => _db
      .collection('clanPresence')
      .doc(clanKey(clanTag))
      .collection('users');

  /// Registers the linked player in their current clan, at most once a day,
  /// and removes the entry from the previous clan after a clan change.
  Future<void> register({
    required String uid,
    required String playerTag,
    required String playerName,
    required String clanTag,
  }) async {
    final clan = clanKey(clanTag);
    final tag = normalizePlayerTag(playerTag);
    if (clan.isEmpty || tag.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getString(_lastPresenceKey);
    final parts = last?.split('|');
    final lastClan = parts != null && parts.length == 4 ? parts[1] : null;
    final lastTag = parts != null && parts.length == 4 ? parts[2] : null;
    final lastAt = parts != null && parts.length == 4
        ? DateTime.tryParse(parts[3])
        : null;
    if (parts != null &&
        parts.length == 4 &&
        parts[0] == uid &&
        lastClan == clan &&
        lastTag == tag &&
        lastAt != null &&
        DateTime.now().difference(lastAt) < _refreshEvery) {
      return;
    }

    try {
      if (lastClan != null && lastClan != clan && parts![0] == uid) {
        await _users(lastClan).doc(uid).delete().timeout(_timeout);
      }
      await _users(clan).doc(uid).set({
        'playerTag': tag,
        'name': playerName.length > 40 ? playerName.substring(0, 40) : playerName,
        'updatedAt': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
      await prefs.setString(
        _lastPresenceKey,
        '$uid|$clan|$tag|${DateTime.now().toIso8601String()}',
      );
    } catch (e) {
      debugPrint('Clan presence register failed: $e');
    }
  }

  Future<void> unregister(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final parts = prefs.getString(_lastPresenceKey)?.split('|');
    await prefs.remove(_lastPresenceKey);
    if (parts == null || parts.length != 4 || parts[0] != uid) return;
    try {
      await _users(parts[1]).doc(uid).delete().timeout(_timeout);
    } catch (e) {
      debugPrint('Clan presence unregister failed: $e');
    }
  }

  Future<List<ClanAppUser>> appUsers(String clanTag) async {
    final snap = await _users(clanTag).limit(100).get().timeout(_timeout);
    final byTag = <String, ClanAppUser>{};
    for (final doc in snap.docs) {
      final data = doc.data();
      final tag = data['playerTag'] as String?;
      if (tag == null || tag.isEmpty) continue;
      byTag[tag] = ClanAppUser(
        playerTag: tag,
        name: data['name'] as String? ?? '',
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );
    }
    return byTag.values.toList();
  }
}
