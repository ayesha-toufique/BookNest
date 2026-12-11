import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FC),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Spacer(),

          Image.asset(
            'assets/booknest_logo.png',
            width: 65,
            height: 65,
          ),

          const SizedBox(height: 10),

          const Text(
            'BookNest',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover Your Next Read',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const Spacer(),

          const CircularProgressIndicator(
            color: Color(0xFF6650B8),
          ),

          const SizedBox(height: 10),

          const Text(
            'Checking your session...',
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 45),
        ],
      ),
    );
  }
}