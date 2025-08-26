import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      duration: 3000,
      splash: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/logo.png',
            width: MediaQuery.of(context).size.width * 0.7, // 70% of screen width
            height: MediaQuery.of(context).size.height * 0.35, // 35% of screen height
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          const Text(
            'FUNDS TRACKER',
            style: TextStyle(
              fontSize: 28, // Big & readable
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Color(0xFFFFD700),
            ),
          ),
        ],
      ),
      nextScreen: HomeScreen(),
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: Color(0xFF001F3F),
    );
  }
}
