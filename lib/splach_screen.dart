import 'dart:async';
import 'package:code_nova/onboarding/onbording1.dart';
import 'package:code_nova/login/signup.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'app_colors.dart';

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SplachState();
}

class _SplachState extends State<SplachScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 1.0, curve: Curves.elasticOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
    loadingScreen();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lottie Logo
          Center(
            child: Lottie.asset(
              'assets/lottie/logo.json',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
              repeat: true,
            ),
          ),

          SizedBox(height: 20),

          // Animated Text
          SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  children: [
                    Text(
                      'Code Nova',
                      style: TextStyle(
                        color: Color(0xFFFFD93D),
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Fredoka',
                        letterSpacing: 2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.3),
                            offset: Offset(2, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '✨ Learn. Code. Create. ✨',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 18,
                        fontFamily: 'Fredoka',
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void loadingScreen() {
    Timer(
      Duration(seconds: 12),
          () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Signup(),
          ),
        );
      },
    );
  }
}