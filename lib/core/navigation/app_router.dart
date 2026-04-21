import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/data_management/data_management_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/how_to_play/how_to_play_screen.dart';
import '../../features/reveal/secret_reveal_screen.dart';
import '../../features/results/result_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/setup/game_setup_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/timer/discussion_timer_screen.dart';
import '../../features/voting/voting_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const home = '/home';
  static const setup = '/setup';
  static const reveal = '/reveal';
  static const timer = '/timer';
  static const voting = '/voting';
  static const result = '/result';
  static const data = '/data';
  static const settings = '/settings';
  static const howToPlay = '/how-to-play';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.home, builder: (_, __) => const HomeScreen()),
      GoRoute(path: AppRoutes.setup, builder: (_, __) => const GameSetupScreen()),
      GoRoute(path: AppRoutes.reveal, builder: (_, __) => const SecretRevealScreen()),
      GoRoute(path: AppRoutes.timer, builder: (_, __) => const DiscussionTimerScreen()),
      GoRoute(path: AppRoutes.voting, builder: (_, __) => const VotingScreen()),
      GoRoute(path: AppRoutes.result, builder: (_, __) => const ResultScreen()),
      GoRoute(path: AppRoutes.data, builder: (_, __) => const DataManagementScreen()),
      GoRoute(path: AppRoutes.settings, builder: (_, __) => const SettingsScreen()),
      GoRoute(path: AppRoutes.howToPlay, builder: (_, __) => const HowToPlayScreen()),
    ],
  );
});
