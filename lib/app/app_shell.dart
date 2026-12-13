import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_now/l10n/app_strings.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (i) => navigationShell.goBranch(
          i,
          initialLocation: i == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: s.navHome),
          NavigationDestination(icon: const Icon(Icons.currency_exchange), label: 'تبدیل'),
          NavigationDestination(icon: const Icon(Icons.workspace_premium_outlined), label: 'طلا'),
          NavigationDestination(icon: const Icon(Icons.calculate_outlined), label: 'محاسبه'),
          NavigationDestination(icon: const Icon(Icons.settings_outlined), label: s.navSettings),
        ],
      ),
    );
  }
}
