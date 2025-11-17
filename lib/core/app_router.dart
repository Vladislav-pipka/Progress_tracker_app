import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:progress_tracker_app/models/goal.dart';
import 'package:progress_tracker_app/screens/auth/register_screen.dart';
import 'package:progress_tracker_app/screens/goals/goal_details_screen.dart';
import 'package:progress_tracker_app/screens/goals/goal_form_screen.dart';
import 'package:progress_tracker_app/screens/goals/goals_list_screen.dart';
import 'package:progress_tracker_app/screens/home/home_screen.dart';
import 'package:progress_tracker_app/screens/home/scaffold_with_nav_bar.dart';
import 'package:progress_tracker_app/screens/profile/profile_screen.dart';
import 'package:progress_tracker_app/screens/settings/settings_screen.dart';
import '../providers/auth_provider.dart';
import '../screens/auth/login_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    debugLogDiagnostics: true,

    redirect: (BuildContext context, GoRouterState state) {
      final isAuthenticated = authState.asData?.value ?? false;
      final isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!isAuthenticated && !isLoggingIn) {
        return '/login';
      }

      if (isAuthenticated && isLoggingIn) {
        return '/';
      }

      return null;
    },

    // Add a refreshListenable to trigger redirection when auth state changes
    refreshListenable: _GoRouterRefreshStream(ref),

    routes: <RouteBase>[
      GoRoute(
        path: '/settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/',
                builder: (BuildContext context, GoRouterState state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/goals',
                builder: (BuildContext context, GoRouterState state) => const GoalsListScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: _rootNavigatorKey, // Show on top of the shell
                    builder: (context, state) => const GoalFormScreen(),
                  ),
                  GoRoute(
                    path: 'details/:id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => GoalDetailsScreen(goal: state.extra as Goal),
                  ),
                   GoRoute(
                    path: 'edit/:id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => GoalFormScreen(goal: state.extra as Goal),
                  ),
                ]
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/profile',
                builder: (BuildContext context, GoRouterState state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  
  // Dispose the router when the provider is disposed
  ref.onDispose(() => router.dispose());

  return router;
});

// Helper to trigger router refresh on auth state change
class _GoRouterRefreshStream extends ChangeNotifier {
  late final ProviderSubscription _subscription;

  _GoRouterRefreshStream(ProviderRef<GoRouter> ref) {
    _subscription = ref.listen(authStateProvider, (_, __) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription.close();
    super.dispose();
  }
}