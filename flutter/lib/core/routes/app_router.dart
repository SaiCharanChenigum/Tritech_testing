import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ezstaf/features/auth/presentation/screens/signup_screen.dart';
import 'package:ezstaf/features/auth/presentation/screens/verify_identity_screen.dart';
import 'package:ezstaf/features/landing/presentation/screens/landing_screen.dart';

class AppRouter {
  static const String landing = '/';
  static const String signup = '/signup';

  static final GoRouter router = GoRouter(
    initialLocation: landing,
    routes: [
      GoRoute(
        path: landing,
        builder: (context, state) => const LandingScreen(),
      ),
      GoRoute(
        path: signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/verify-identity',
        builder: (context, state) => const VerifyIdentityScreen(),
      ),
    ],
  );
}
