import 'package:easychinese_app/presentation/pages/test_stroke_screen.dart';
import 'package:easychinese_app/presentation/pages/learn_screen.dart';
import 'package:easychinese_app/presentation/pages/profile_screen.dart';
import 'package:easychinese_app/presentation/widgets/bottom_navigation/bottom_navigation_bar_custom.dart';
import 'package:easychinese_app/core/services/navigator_service.dart';
import 'package:go_router/go_router.dart';

// final GoRouter appRouter = GoRouter(
//   initialLocation: '/learn',
//   routes: [
//     ShellRoute(
//       builder:
//           (context, state, child) => BottomNavigationBarCustom(child: child),

//       routes: [
//         GoRoute(
//           path: '/learn',
//           pageBuilder:
//               (context, state) => const NoTransitionPage(child: LearnScreen()),
//         ),
//         GoRoute(
//           path: '/practice',
//           pageBuilder:
//               (context, state) =>
//                   const NoTransitionPage(child: PracticeScreen()),
//         ),
//         GoRoute(
//           path: '/profile',
//           pageBuilder:
//               (context, state) =>
//                   const NoTransitionPage(child: ProfileScreen()),
//         ),
//       ],
//     ),
//   ],
// );

final GoRouter appRouter = GoRouter(
  navigatorKey: NavigatorService.navigatorKey,
  initialLocation: '/learn',
  routes: [
    StatefulShellRoute.indexedStack(
      builder:
          (context, state, navigationShell) =>
              BottomNavigationBarCustom(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/learn',
              pageBuilder:
                  (context, state) =>
                      const NoTransitionPage(child: LearnScreen()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/practice',
              pageBuilder:
                  (context, state) =>
                  // const NoTransitionPage(child: PracticeScreen()),
                  const NoTransitionPage(child: TestStrokeScreen()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder:
                  (context, state) =>
                      const NoTransitionPage(child: AudioDemoPage()),
            ),
          ],
        ),
      ],
    ),
  ],
);
