import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_now/app/app_shell.dart';
import 'package:rate_now/features/home/presentation/home_page.dart';
import 'package:rate_now/features/settings/presentation/settings_page.dart';
import 'package:rate_now/features/tools/presentation/tools_pages.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const converter = '/converter';
  static const gold = '/gold';
  static const calculator = '/calculator';
  static const alerts = '/alerts';
  static const settings = '/settings';
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(initialLocation: AppRoutes.home, routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(navigationShell: shell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: AppRoutes.home, builder: (_, __) => const HomePage())]),
        StatefulShellBranch(routes: [GoRoute(path: AppRoutes.converter, builder: (_, __) => const ConverterPage())]),
        StatefulShellBranch(routes: [GoRoute(path: AppRoutes.gold, builder: (_, __) => const GoldPage())]),
        StatefulShellBranch(routes: [GoRoute(path: AppRoutes.calculator, builder: (_, __) => const CalculatorPage())]),
        StatefulShellBranch(routes: [GoRoute(path: AppRoutes.settings, builder: (_, __) => const SettingsPage())]),
      ],
    ),
    GoRoute(path: AppRoutes.alerts, builder: (_, __) => const AlertsPage()),
  ]);
  ref.onDispose(router.dispose);
  return router;
});
