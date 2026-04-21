import 'enums.dart';

class GameSession {
  const GameSession({
    required this.playersCount,
    required this.contentType,
    required this.categoryId,
    required this.categoryName,
    required this.imposterIndex,
    required this.secretWord,
    required this.secretImagePath,
    required this.timerSeconds,
    this.votes = const {},
  });

  final int playersCount;
  final ContentType contentType;
  final int? categoryId;
  final String categoryName;
  final int imposterIndex;
  final String? secretWord;
  final String? secretImagePath;
  final int timerSeconds;
  final Map<int, int> votes;

  GameSession copyWith({
    Map<int, int>? votes,
  }) {
    return GameSession(
      playersCount: playersCount,
      contentType: contentType,
      categoryId: categoryId,
      categoryName: categoryName,
      imposterIndex: imposterIndex,
      secretWord: secretWord,
      secretImagePath: secretImagePath,
      timerSeconds: timerSeconds,
      votes: votes ?? this.votes,
    );
  }
}
