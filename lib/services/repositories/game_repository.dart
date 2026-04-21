import 'dart:math';

import 'package:sqflite/sqflite.dart';

import '../../models/game_session.dart';
import '../../models/enums.dart';
import '../../models/settings.dart';
import '../db/database_service.dart';
import 'content_repository.dart';

class GameRepository {
  GameRepository(this._dbService, this._contentRepository);
  final DatabaseService _dbService;
  final ContentRepository _contentRepository;
  final Random _random = Random();

  Future<Database> get _db => _dbService.database;

  Future<AppSettings> loadSettings() async {
    final settingsMap = <String, String>{};
    final rows = await (await _db).query('settings');
    for (final row in rows) {
      settingsMap[row['key'] as String] = row['value'] as String;
    }
    final stats = await (await _db).query('stats', where: 'id=1');
    final gamesPlayed = stats.isEmpty ? 0 : (stats.first['games_played'] as int? ?? 0);
    return AppSettings(
      soundEnabled: (settingsMap['sound_enabled'] ?? '1') == '1',
      hapticsEnabled: (settingsMap['haptics_enabled'] ?? '1') == '1',
      lastPlayersCount: int.parse(settingsMap['last_players_count'] ?? '6'),
      lastType: settingsMap['last_type'] ?? 'words',
      lastCategoryId: settingsMap['last_category_id'] == null
          ? null
          : int.tryParse(settingsMap['last_category_id']!),
      lastTimerSeconds: int.parse(settingsMap['last_timer_seconds'] ?? '180'),
      gamesPlayed: gamesPlayed,
    );
  }

  Future<void> saveSetting(String key, String value) async {
    await (await _db).insert(
      'settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> incrementGamesPlayed() async {
    await (await _db)
        .rawUpdate('UPDATE stats SET games_played = games_played + 1 WHERE id=1');
  }

  Future<void> resetGamesPlayed() async {
    await (await _db).rawUpdate('UPDATE stats SET games_played = 0 WHERE id=1');
  }

  Future<GameSession> createSession({
    required int playersCount,
    required String contentType,
    required int? categoryId,
    required String categoryName,
    required int timerSeconds,
  }) async {
    final imposterIndex = _random.nextInt(playersCount);
    if (contentType == 'words') {
      final items = await _contentRepository.getWords(categoryId: categoryId);
      final secret = items[_random.nextInt(items.length)];
      return GameSession(
        playersCount: playersCount,
        contentType: ContentType.words,
        categoryId: categoryId,
        categoryName: categoryName,
        imposterIndex: imposterIndex,
        secretWord: secret.textAr,
        secretImagePath: null,
        timerSeconds: timerSeconds,
      );
    }
    final allItems = await _contentRepository.getImages(categoryId: categoryId);
    // Filter to only use custom (non-built-in) images if any exist
    final customItems = allItems.where((item) => !item.isBuiltIn).toList();
    final items = customItems.isNotEmpty ? customItems : allItems;
    final secret = items[_random.nextInt(items.length)];
    return GameSession(
      playersCount: playersCount,
      contentType: ContentType.images,
      categoryId: categoryId,
      categoryName: categoryName,
      imposterIndex: imposterIndex,
      secretWord: null,
      secretImagePath: secret.displayPath,
      timerSeconds: timerSeconds,
    );
  }
}
