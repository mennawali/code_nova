import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../firebase/firebase_service.dart';
import '../onboarding/onbording1.dart';

import 'custom_dialog.dart';
import 'signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final FirebaseService _firebaseService = FirebaseService();

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/i.png"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.4),
                  BlendMode.darken,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      'Welcome to Code Nova!',
                      style: TextStyle(
                        color: Color(0xffFFD93D),
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Fredoka',
                      ),
                    ),
                    SizedBox(height: 120),
                    Text(
                      'Enter your username & password to explore!',
                      style: TextStyle(
                        color: Color(0xffFFD93D),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Fredoka',
                      ),
                    ),
                    SizedBox(height: 100),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Username',
                          style: TextStyle(
                            color: Color(0xffFFD93D),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Fredoka',
                          ),
                        ),
                        TextFormField(
                          controller: username,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Enter your username 🌟',
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Fredoka',
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Password',
                          style: TextStyle(
                            color: Color(0xffFFD93D),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Fredoka',
                          ),
                        ),
                        TextFormField(
                          controller: password,
                          obscureText: true,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Enter your Password 🌟',
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Fredoka',
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Ready for your first mission?',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontFamily: 'Fredoka',
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Signup(),
                                  ),
                                );
                              },
                              child: Text(
                                'SIGN UP',
                                style: TextStyle(
                                  color: Color(0xffFF6B6B),
                                  fontSize: 16,
                                  fontFamily: 'Fredoka',
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 80),
                        Center(
                          child: Container(
                            width: 415,
                            height: 55,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.0),
                                width: 1.5,
                              ),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                login(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: EdgeInsets.zero,
                              ),
                              child: Text(
                                "Start",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Fredoka',
                                  color: Color(0xFFFFD700),
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  void login(BuildContext context) async {

    if (username.text.trim().isEmpty || password.text.trim().isEmpty) {
      CustomDialog.show(
        context: context,
        title: 'Warning',
        message: 'Please fill all fields',
        type: DialogType.warning,
      );
      return;
    }


    final result = await _firebaseService.loginUser(
      username: username.text.trim(),
      password: password.text.trim(),
    );

    if (result.isSuccess) {
      // نجح تسجيل الدخول
      CustomDialog.show(
        context: context,
        title: 'Welcome Back!',
        message: 'Login successful! Ready for your mission? 🚀',
        type: DialogType.success,
        onOkPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Onbording1()),
          );
        },
      );
    } else {

      CustomDialog.show(
        context: context,
        title: 'Login Failed',
        message: result.message,
        type: DialogType.error,
      );
    }
  }
}