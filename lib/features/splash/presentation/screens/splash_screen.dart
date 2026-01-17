import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    // Show splash for 2 seconds
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    // We navigate to /dashboard.
    // The GoRouter redirect logic in app_router.dart will automatically
    // redirect to /login if there is no active session.
    context.go('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Standard loading indicator
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00B4D8)),
            ),
            SizedBox(height: 24),
            Text(
              'Inquisyx Innovations',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: Color(0xFF03045E),
              ),
            ),
            Text(
              'Private Limited',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF00B4D8),
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
