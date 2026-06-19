import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/map/presentation/map_screen.dart';
import '../../features/leaderboard/presentation/leaderboard_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../theme/anglr_theme.dart';

final appRouter = GoRouter(
  initialLocation: '/map',
  routes: [
    ShellRoute(
      builder: (context, state, child) => _AppShell(child: child),
      routes: [
        GoRoute(path: '/map', builder: (_, __) => const MapScreen()),
        GoRoute(path: '/leaderboard', builder: (_, __) => const LeaderboardScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
  ],
);

const _tabs = ['/map', '/leaderboard', '/profile'];

class _AppShell extends StatelessWidget {
  final Widget child;
  const _AppShell({required this.child});

  int _indexOf(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    final i = _tabs.indexWhere((t) => loc.startsWith(t));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AnglrColors.borderSubtle)),
        ),
        child: NavigationBar(
          backgroundColor: AnglrColors.surfaceCard,
          selectedIndex: _indexOf(context),
          indicatorColor: AnglrColors.ocean100,
          onDestinationSelected: (i) => context.go(_tabs[i]),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.map_outlined, size: 20),
              label: 'Carte',
            ),
            NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined, size: 20),
              label: 'Classement',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outlined, size: 20),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
