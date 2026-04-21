import 'package:flutter_test/flutter_test.dart';
import 'package:imposter/core/providers/app_providers.dart';
import 'package:imposter/models/enums.dart';

void main() {
  group('GameSetupState', () {
    test('copyWith updates only provided fields', () {
      const initial = GameSetupState(
        playersCount: 6,
        contentType: ContentType.words,
        categoryId: 2,
        categoryName: 'حيوانات',
        timerSeconds: 180,
      );

      final updated = initial.copyWith(playersCount: 8, timerSeconds: 300);

      expect(updated.playersCount, 8);
      expect(updated.timerSeconds, 300);
      expect(updated.contentType, ContentType.words);
      expect(updated.categoryId, 2);
      expect(updated.categoryName, 'حيوانات');
    });

    test('copyWith clears category when clearCategory is true', () {
      const initial = GameSetupState(
        playersCount: 6,
        contentType: ContentType.images,
        categoryId: 5,
        categoryName: 'أفلام',
        timerSeconds: 180,
      );

      final updated = initial.copyWith(
        clearCategory: true,
        categoryName: 'بدون تصنيف',
      );

      expect(updated.categoryId, isNull);
      expect(updated.categoryName, 'بدون تصنيف');
      expect(updated.contentType, ContentType.images);
    });
  });
}
