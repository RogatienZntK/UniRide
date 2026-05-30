import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('WAZEMI'),
      ),
    );
  }
}

class AppRouter {

  static final router = GoRouter(
    initialLocation: '/',

    routes: [

      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

    ],
  );
}
