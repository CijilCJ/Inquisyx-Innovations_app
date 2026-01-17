import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';

// We create a provider for the router so it can access other providers
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    // This allows the router to refresh when the listener notifies it
    refreshListenable: _SupabaseAuthListenable(),
    redirect: (context, state) {
      final session = Supabase.instance.client.auth.currentSession;
      final matchedLocation = state.matchedLocation;

      // We don't want to redirect while on the splash screen usually,
      // but if the splash screen is done, we handle it.
      if (matchedLocation == '/') return null;

      final bool loggingIn =
          matchedLocation == '/login' || matchedLocation == '/register';

      if (session != null) {
        // If logged in and trying to go to login/register, go to dashboard
        if (loggingIn) return '/dashboard';
      } else {
        // If not logged in and trying to go to dashboard, go to login
        if (matchedLocation == '/dashboard') return '/login';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
    ],
  );
});

// Helper class to notify GoRouter of Supabase auth changes
class _SupabaseAuthListenable extends ChangeNotifier {
  _SupabaseAuthListenable() {
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      notifyListeners();
    });
  }
}
