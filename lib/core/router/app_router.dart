import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/companion_selection_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/chat/chat_screen.dart';
import '../../features/library/library_screen.dart';
import '../../features/focus/focus_room_screen.dart';

enum AppRoute {
  onboarding,
  companionSelection,
  home,
  chat,
  library,
  focus,
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/onboarding',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/onboarding',
        name: AppRoute.onboarding.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: '/companion-selection',
        name: AppRoute.companionSelection.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const CompanionSelectionScreen(),
        ),
      ),
      GoRoute(
        path: '/home',
        name: AppRoute.home.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/chat',
        name: AppRoute.chat.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const ChatScreen(),
        ),
      ),
      GoRoute(
        path: '/library',
        name: AppRoute.library.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const LibraryScreen(),
        ),
      ),
      GoRoute(
        path: '/focus',
        name: AppRoute.focus.name,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const FocusRoomScreen(),
        ),
      ),
    ],
  );

  static CustomTransitionPage<void> _buildPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: child,
        );
      },
    );
  }
}
