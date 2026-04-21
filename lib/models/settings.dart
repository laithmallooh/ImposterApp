class AppSettings {
  const AppSettings({
    required this.soundEnabled,
    required this.hapticsEnabled,
    required this.lastPlayersCount,
    required this.lastType,
    required this.lastCategoryId,
    required this.lastTimerSeconds,
    required this.gamesPlayed,
  });

  final bool soundEnabled;
  final bool hapticsEnabled;
  final int lastPlayersCount;
  final String lastType;
  final int? lastCategoryId;
  final int lastTimerSeconds;
  final int gamesPlayed;

  factory AppSettings.defaults() => const AppSettings(
        soundEnabled: true,
        hapticsEnabled: true,
        lastPlayersCount: 6,
        lastType: 'words',
        lastCategoryId: null,
        lastTimerSeconds: 180,
        gamesPlayed: 0,
      );
}
