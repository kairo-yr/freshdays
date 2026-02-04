import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    _goNext();
  }

  Future<void> _goNext() async {
    // 👇 keep splash visible for 2.5 seconds
    await Future.delayed(const Duration(milliseconds: 2500));

    final user = FirebaseAuth.instance.currentUser;

    if (!mounted) return;

    if (user != null) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔥 YOUR LOGO
            Image.asset(
              'assets/images/logo.png', // <-- adjust name if different
              height: 120,
            ),
            const SizedBox(height: 24),

            // Optional tagline or loader
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
