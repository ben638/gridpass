import 'package:dio/dio.dart';
import 'package:gridpass/features/badges/data/race_badge_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gridpass/core/api/dio_client.dart';

class BadgesRepository {
  static const _unlockedIdsKey = 'unlocked_badge_ids';

  final DioClient _client;

  BadgesRepository(this._client);

  Future<List<RaceBadgeModel>> getBadges() async {
    try {
      final response = await _client.dio.get('/badges');
      final list = response.data as List<dynamic>;

      final prefs = await SharedPreferences.getInstance();
      final unlockedIds = (prefs.getStringList(_unlockedIdsKey) ?? const []).toSet();
      return list.map((json) {
        final badge = RaceBadgeModel.fromJson(json as Map<String, dynamic>);
        return badge.copyWith(isUnlocked: unlockedIds.contains(badge.id));
      }).toList();
    } on DioException catch (e) {
      throw Exception('Erreur réseau (${e.response?.statusCode ?? 'offline'})');
    }
  }

  Future<void> saveUnlockedBadge(String badgeId) async {
    final prefs = await SharedPreferences.getInstance();
    final unlockedIds = (prefs.getStringList(_unlockedIdsKey) ?? const []).toSet();
    if (unlockedIds.add(badgeId)) {
      await prefs.setStringList(_unlockedIdsKey, unlockedIds.toList());
    }
  }
}