import 'package:flutter/material.dart';
import '../firebase/firebase_service.dart';

import 'custom_dialog.dart';
import 'login.dart';
import '../onboarding/onbording1.dart';

class Signup extends StatelessWidget {
  Signup({super.key});

  final FirebaseService _firebaseService = FirebaseService();
  final TextEditingController username = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPass = TextEditingController();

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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 10),
                child: Center(
                  child: Column(
                    children: [
                      Text(
                        'Let\'s start your coding adventure',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xffFFD93D),
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Fredoka',
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Create your profile to start your journey through the Coding Galaxy.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xffFFD93D),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Fredoka',
                        ),
                      ),
                      SizedBox(height: 20),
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
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Choose a username 🌟',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Fredoka',
                              ),
                            ),
                            controller: username,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Age',
                            style: TextStyle(
                              color: Color(0xffFFD93D),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Fredoka',
                            ),
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Enter your Age 🌟',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Fredoka',
                              ),
                            ),
                            keyboardType: TextInputType.number,
                            controller: age,
                          ),
                          SizedBox(height: 10),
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
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Create a Password 🌟',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Fredoka',
                              ),
                            ),
                            obscureText: true,
                            controller: password,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Confirm Password',
                            style: TextStyle(
                              color: Color(0xffFFD93D),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Fredoka',
                            ),
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Re-enter your Password 🌟',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Fredoka',
                              ),
                            ),
                            obscureText: true,
                            controller: confirmPass,
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Already have an account?',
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
                                      builder: (context) => Login(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'LOG IN',
                                  style: TextStyle(
                                    color: Color(0xffFF6B6B),
                                    fontSize: 16,
                                    fontFamily: 'Fredoka',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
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
                                  register(context);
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
          ),
        ],
      ),
    );
  }

  void register(BuildContext context) async {

    if (username.text.trim().isEmpty ||
        age.text.trim().isEmpty ||
        password.text.trim().isEmpty ||
        confirmPass.text.trim().isEmpty) {
      CustomDialog.show(
        context: context,
        title: 'Warning',
        message: 'Please fill all fields',
        type: DialogType.warning,
      );
      return;
    }


    if (password.text.trim() != confirmPass.text.trim()) {
      CustomDialog.show(
        context: context,
        title: 'Error',
        message: 'Passwords do not match',
        type: DialogType.error,
      );
      return;
    }

    // استخدام Firebase Service للتسجيل
    final result = await _firebaseService.registerUser(
      username: username.text.trim(),
      age: age.text.trim(),
      password: password.text.trim(),
    );

    if (result.isSuccess) {
      // نجح التسجيل
      CustomDialog.show(
        context: context,
        title: 'Success!',
        message: 'Registration successful! Welcome to Code Nova 🌟',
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
        title: 'Registration Failed',
        message: result.message,
        type: DialogType.error,
      );
    }
  }
}