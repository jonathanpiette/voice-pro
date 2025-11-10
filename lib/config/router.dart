import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../views/screens/home_screen.dart';
import '../views/screens/player_screen.dart';
import '../views/screens/history_screen.dart';
import '../views/screens/settings_screen.dart';
import '../models/exercise.dart';

/// App navigation routes
class AppRoutes {
  static const String home = '/';
  static const String player = '/player';
  static const String history = '/history';
  static const String settings = '/settings';
}

/// Configure app router with all routes
final router = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.player,
      name: 'player',
      pageBuilder: (context, state) {
        final exercise = state.extra as Exercise?;
        return MaterialPage(
          key: state.pageKey,
          child: PlayerScreen(exercise: exercise),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.history,
      name: 'history',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const HistoryScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.settings,
      name: 'settings',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const SettingsScreen(),
      ),
    ),
  ],
  errorPageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  ),
);
