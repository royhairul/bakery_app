import 'package:bakery_app/src/features/order/presentation/order_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bakery_app/src/features/auth/presentation/screen/login_screen.dart';
import 'package:bakery_app/src/features/auth/presentation/screen/register_screen.dart';
import 'package:bakery_app/src/features/home/presentation/screen/home_screen.dart';
import 'package:bakery_app/src/features/profile/presentation/edit_profile.screen.dart';
import 'package:bakery_app/src/features/profile/presentation/profile_screen.dart';
import 'package:bakery_app/src/shared/widget/app_bottom_navigation.dart';
import 'package:bakery_app/src/shared/widget/app_transition_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: "/login",
    routes: [
      /// 🔹 ShellRoute digunakan untuk membungkus halaman yang punya bottom navigation
      ShellRoute(
        builder: (context, state, child) {
          final location = state.uri.toString();

          return Scaffold(
            body: child,
            bottomNavigationBar: AppBottomNavigation(location: location),
          );
        },
        routes: [
          GoRoute(
            path: "/",
            name: "home",
            pageBuilder: (context, state) =>
                AppTransitionPage(const HomeScreen()),
          ),
          GoRoute(
            path: "/order",
            name: "order",
            pageBuilder: (context, state) =>
                AppTransitionPage(OrderListScreen()),
          ),
          GoRoute(
            path: "/profile",
            name: "profile",
            pageBuilder: (context, state) => AppTransitionPage(ProfileScreen()),
          ),
          GoRoute(
            path: "/profile/edit",
            name: "profile-edit",
            pageBuilder: (context, state) => AppTransitionPage(EditProfileScreen()),
          ),
        ],
      ),
      
      GoRoute(
        path: "/login",
        name: "login",
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: "/register",
        name: "register",
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
  );
}
