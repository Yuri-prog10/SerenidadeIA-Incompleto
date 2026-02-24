import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serenidadeia/shared/widgets/app_scaffold.dart';
import 'package:serenidadeia/features/home/presentation/pages/home_page.dart';
import 'package:serenidadeia/features/activities/presentation/pages/activities_page.dart';
import 'package:serenidadeia/features/activities/presentation/pages/journal_screen.dart';
import 'package:serenidadeia/features/activities/presentation/pages/sounds_screen.dart';
import 'package:serenidadeia/features/chat/presentation/pages/chat_page.dart';
import 'package:serenidadeia/features/profile/presentation/pages/profile_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(
          navigationShell: navigationShell,
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              name: 'home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/activities',
              name: 'activities',
              builder: (context, state) => const ActivitiesPage(),
              routes: [
                GoRoute(
                  path: 'journal',
                  name: 'journal',
                  builder: (context, state) => const JournalScreen(),
                ),
                GoRoute(
                  path: 'sounds',
                  name: 'sounds',
                  builder: (context, state) => const SoundsScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/chat',
              name: 'chat',
              builder: (context, state) => const ChatPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
