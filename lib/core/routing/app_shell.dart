import 'package:flutter/material.dart';

import '../../features/home/home_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../shared/widgets/placeholder_screen.dart';
import '../services/platform/app_blocking_service.dart';
import '../theme/app_theme.dart';

/// Bottom-navigation shell: Home, Focus, Statistics, Friends, Settings.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.themeController,
    required this.blockingService,
  });

  final ThemeController themeController;
  final AppBlockingService blockingService;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          const HomeScreen(),
          const PlaceholderScreen(
              title: 'Focus', icon: Icons.timer_outlined, milestone: 'Milestone 3'),
          const PlaceholderScreen(
              title: 'Statistics',
              icon: Icons.bar_chart_rounded,
              milestone: 'Milestone 6'),
          const PlaceholderScreen(
              title: 'Friends',
              icon: Icons.group_outlined,
              milestone: 'Milestone 8'),
          SettingsScreen(
            themeController: widget.themeController,
            blockingService: widget.blockingService,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.timer_outlined), label: 'Focus'),
          NavigationDestination(
              icon: Icon(Icons.bar_chart_rounded), label: 'Statistics'),
          NavigationDestination(icon: Icon(Icons.group_outlined), label: 'Friends'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
