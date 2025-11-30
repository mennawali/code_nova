

import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:code_nova/planets/variable/baking_activity.dart';
import 'package:code_nova/planets/variable/greeting_activity.dart';
import 'package:code_nova/planets/variable/robot_info_activity.dart';
import 'package:code_nova/planets/variable/robot_mood_activity.dart' show RobotMoodActivity;
import 'package:code_nova/planets/variable/temperature_activity.dart' show TemperatureActivity;
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';
import 'package:code_nova/planets/variable/activity_card.dart';

class VariablePlanet extends StatefulWidget {
  final int levelIndex;
  const VariablePlanet({Key? key, this.levelIndex = 1}) : super(key: key);

  @override
  State<VariablePlanet> createState() => _VariablePlanetState();
}

class _VariablePlanetState extends State<VariablePlanet> {
  // Track completion of each activity
  bool activity1Complete = false;
  bool activity2Complete = false;
  bool activity3Complete = false;
  bool activity4Complete = false;
  bool activity5Complete = false;

  bool get allActivitiesComplete =>
      activity1Complete &&
          activity2Complete &&
          activity3Complete &&
          activity4Complete &&
          activity5Complete;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Activity 1: Robot Info
                  ActivityCard(
                    title: '🤖 Meet Robo!',
                    description: 'Drag the correct values to the robot variables',
                    child: RobotInfoActivity(
                      onComplete: (isComplete) {
                        setState(() => activity1Complete = isComplete);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Activity 2: Greeting
                  ActivityCard(
                    title: '👋 Say Hello!',
                    description: 'Type your name to create a greeting variable',
                    child: GreetingActivity(
                      onComplete: (isComplete) {
                        setState(() => activity2Complete = isComplete);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Activity 3: Temperature
                  ActivityCard(
                    title: '🌡️ Weather Controller!',
                    description: 'Drag temperature values and watch the weather change',
                    child: TemperatureActivity(
                      onComplete: (isComplete) {
                        setState(() => activity3Complete = isComplete);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Activity 4: Baking
                  ActivityCard(
                    title: '🎂 Bake a Cake!',
                    description: 'Drag the correct ingredient amounts',
                    child: BakingActivity(
                      onComplete: (isComplete) {
                        setState(() => activity4Complete = isComplete);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Activity 5: Robot Mood (with images)
                  ActivityCard(
                    title: '🤖 Robot Mood!',
                    description: 'Change the robot\'s mood using images',
                    child: RobotMoodActivity(
                      onComplete: (isComplete) {
                        setState(() => activity5Complete = isComplete);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Submit Button
                  _buildSubmitButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.3),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        'Variable Planet',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: AppColors.secondary,
          fontFamily: "Fredoka",
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Container(
          width: 350,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.button,
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.button,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: _checkAndNavigate,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Submit",
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 27,
                  fontFamily: "Fredoka",
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _checkAndNavigate() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.primary,
        title: Text(
          allActivitiesComplete ? 'Excellent! 🎉' : 'Try Again! 💪',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 24,
          ),
        ),
        content: Text(
          allActivitiesComplete
              ? 'You completed all activities!'
              : 'Please complete all activities first!',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 18,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (allActivitiesComplete) {
                _navigateToQuiz();
              }
            },
            child: Text(
              'OK',
              style: TextStyle(
                color: AppColors.button,
                fontFamily: "Fredoka",
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(levelIndex: widget.levelIndex),
      ),
    );
  }
}