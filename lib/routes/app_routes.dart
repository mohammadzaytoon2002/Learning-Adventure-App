import 'package:get/get.dart';
import '../views/splash_screen.dart';
import '../views/home_screen.dart';
import '../views/alphabet_screen.dart';
import '../views/numbers_screen.dart';
import '../views/shapes_screen.dart';
import '../views/colors_screen.dart';
import '../views/music_screen.dart';
import '../views/games_screen.dart';
import '../views/parent_zone_screen.dart';
import '../views/settings_screen.dart';
import '../views/achievements_screen.dart';
import '../views/progress_report_screen.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';
  static const String home = '/home';
  static const String alphabet = '/alphabet';
  static const String numbers = '/numbers';
  static const String shapes = '/shapes';
  static const String colors = '/colors';
  static const String music = '/music';
  static const String games = '/games';
  static const String parentZone = '/parent-zone';
  static const String settings = '/settings';
  static const String achievements = '/achievements';
  static const String progressReport = '/progress-report';

  // Routes list
  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: home,
      page: () => const HomeScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: alphabet,
      page: () => const AlphabetScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: numbers,
      page: () => const NumbersScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: shapes,
      page: () => const ShapesScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: colors,
      page: () => const ColorsScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: music,
      page: () => const MusicScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: games,
      page: () => const GamesScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: parentZone,
      page: () => const ParentZoneScreen(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: settings,
      page: () => const SettingsScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: achievements,
      page: () => const AchievementsScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: progressReport,
      page: () => const ProgressReportScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}