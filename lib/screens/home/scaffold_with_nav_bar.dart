
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:progress_tracker_app/providers/auth_provider.dart';
import 'package:progress_tracker_app/providers/goal_provider.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';
import 'package:progress_tracker_app/providers/profile_provider.dart';

class ScaffoldWithNavBar extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final titles = [l10n.tr('home'), l10n.tr('goals'), l10n.tr('profile')];
    final isProfileTab = navigationShell.currentIndex == 2;

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[navigationShell.currentIndex]),
        actions: [
          if (isProfileTab)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                ref.read(authServiceProvider).logout();
                // Invalidate providers to clear state and force re-fetch on next login
                ref.invalidate(authStateProvider);
                ref.invalidate(goalsProvider);
                ref.invalidate(userProfileProvider);
              },
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.push('/settings');
            },
          ),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: l10n.tr('navHome')),
          BottomNavigationBarItem(icon: const Icon(Icons.flag), label: l10n.tr('navGoals')),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: l10n.tr('navProfile')),
        ],
        currentIndex: navigationShell.currentIndex,
        onTap: (int index) => _onTap(context, index),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
