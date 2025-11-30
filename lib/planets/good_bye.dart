import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../app_colors.dart';

class GoodbyeScreen extends StatefulWidget {
  const GoodbyeScreen({super.key});

  @override
  State<GoodbyeScreen> createState() => _GoodbyeScreenState();
}

class _GoodbyeScreenState extends State<GoodbyeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primary,
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Lottie Animation
                Container(
                  width: 300,
                  height: 300,
                  child: Lottie.asset(
                    'assets/lottie/robo.json',
                    fit: BoxFit.contain,
                    repeat: true,
                  ),
                ),

                SizedBox(height: 40),

                // Main Goodbye Message
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    'Goodbye, Friend! 👋',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFFFD93D),
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Fredoka',
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: Offset(2, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Secondary Message
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'It was an amazing journey together! 🌟',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Fredoka',
                      height: 1.4,
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Inspirational Message
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Color(0xFFFFD93D).withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFD93D),
                          size: 40,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'You\'ve learned so much and grown as a coder. Keep exploring, keep creating, and remember - every great developer started exactly where you are now! 💻✨',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16,
                            fontFamily: 'Fredoka',
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 40),

                // Final Message
                Text(
                  'Until we meet again! 🚀',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFFD93D).withOpacity(0.8),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Fredoka',
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}