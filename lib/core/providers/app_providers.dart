import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/category.dart';
import '../../models/content_item.dart';
import '../../models/enums.dart';
import '../../models/game_session.dart';
import '../../models/settings.dart';
import '../../services/db/database_service.dart';
import '../../services/repositories/content_repository.dart';
import '../../services/repositories/game_repository.dart';

final databaseServiceProvider = Provider<DatabaseService>((_) {
  return DatabaseService.instance;
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository(ref.read(databaseServiceProvider));
});

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepository(
    ref.read(databaseServiceProvider),
    ref.read(contentRepositoryProvider),
  );
});

class GameSetupState {
  const GameSetupState({
    required this.playersCount,
    required this.contentType,
    required this.categoryId,
    required this.categoryName,
    required this.timerSeconds,
  });
  final int playersCount;
  final ContentType contentType;
  final int? categoryId;
  final String categoryName;
  final int timerSeconds;

  GameSetupState copyWith({
    int? playersCount,
    ContentType? contentType,
    int? categoryId,
    bool clearCategory = false,
    String? categoryName,
    int? timerSeconds,
  }) {
    return GameSetupState(
      playersCount: playersCount ?? this.playersCount,
      contentType: contentType ?? this.contentType,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      categoryName: categoryName ?? this.categoryName,
      timerSeconds: timerSeconds ?? this.timerSeconds,
    );
  }
}

class AppController extends StateNotifier<AsyncValue<AppSettings>> {
  AppController(this._gameRepository) : super(const AsyncLoading()) {
    load();
  }
  final GameRepository _gameRepository;

  Future<void> load() async {
    try {
      final settings = await _gameRepository.loadSettings();
      state = AsyncData(settings);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> setSound(bool enabled) async {
    await _gameRepository.saveSetting('sound_enabled', enabled ? '1' : '0');
    await load();
  }

  Future<void> setHaptics(bool enabled) async {
    await _gameRepository.saveSetting('haptics_enabled', enabled ? '1' : '0');
    await load();
  }

  Future<void> resetStats() async {
    await _gameRepository.resetGamesPlayed();
    await load();
  }
}

final appControllerProvider =
    StateNotifierProvider<AppController, AsyncValue<AppSettings>>((ref) {
  return AppController(ref.read(gameRepositoryProvider));
});

final setupProvider = StateProvider<GameSetupState>((_) {
  return const GameSetupState(
    playersCount: 6,
    contentType: ContentType.words,
    categoryId: null,
    categoryName: 'بدون تصنيف',
    timerSeconds: 180,
  );
});

final currentSessionProvider = StateProvider<GameSession?>((_) => null);

final wordCategoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.read(contentRepositoryProvider).getCategories('words');
});

final imageCategoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.read(contentRepositoryProvider).getCategories('images');
});

final allWordsProvider = FutureProvider.family<List<WordItem>, int?>((ref, id) async {
  return ref.read(contentRepositoryProvider).getWords(categoryId: id);
});

final allImagesProvider = FutureProvider.family<List<ImageItem>, int?>((ref, id) async {
  return ref.read(contentRepositoryProvider).getImages(categoryId: id);
});

final imagePickerProvider = Provider<ImagePicker>((_) => ImagePicker());

Future<String?> pickImagePath(WidgetRef ref) async {
  final picked = await ref.read(imagePickerProvider).pickImage(source: ImageSource.gallery);
  if (picked == null) return null;
  return File(picked.path).path;
}
