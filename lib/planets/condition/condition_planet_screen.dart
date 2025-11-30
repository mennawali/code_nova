import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';
import 'package:code_nova/planets/condition/activity_card.dart';
import 'package:code_nova/planets/condition/magic_door_activity.dart';
import 'package:code_nova/planets/condition/weather_robot_activity.dart';
import 'package:code_nova/planets/condition/roller_coaster_activity.dart';
import 'package:code_nova/planets/condition/password_lock_activity.dart';
import 'package:code_nova/planets/condition/pet_feeder_activity.dart';

class ConditionPlanet extends StatefulWidget {
  final int levelIndex;

  const ConditionPlanet({Key? key, this.levelIndex = 2}) : super(key: key);

  @override
  State<ConditionPlanet> createState() => _ConditionPlanetState();
}

class _ConditionPlanetState extends State<ConditionPlanet> {
  // Track completion of each activity - 5 activities only!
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
      body: Container(
        decoration: BoxDecoration(
            color: AppColors.primary
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.5),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Condition Planet',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Activities
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Activity 1: Magic Door
                    ActivityCard(
                      title: '🚪 Magic Door!',
                      description: 'The door only opens if you have the magic key',
                      child: MagicDoorActivity(
                        onComplete: (isComplete) {
                          setState(() => activity1Complete = isComplete);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 2: Weather Robot
                    ActivityCard(
                      title: '🤖 Weather Robot!',
                      description: 'Robot changes clothes based on weather',
                      child: WeatherRobotActivity(
                        onComplete: (isComplete) {
                          setState(() => activity2Complete = isComplete);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 3: Roller Coaster
                    ActivityCard(
                      title: '🎢 Roller Coaster Gate!',
                      description: 'Check if you\'re tall enough to ride',
                      child: RollerCoasterActivity(
                        onComplete: (isComplete) {
                          setState(() => activity3Complete = isComplete);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 4: Password Lock
                    ActivityCard(
                      title: '🔐 Secret Password!',
                      description: 'Unlock the treasure with the correct password',
                      child: PasswordLockActivity(
                        onComplete: (isComplete) {
                          setState(() => activity4Complete = isComplete);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 5: Pet Feeder
                    ActivityCard(
                      title: '🐱 Smart Pet Feeder!',
                      description: 'Feed the pet when it\'s hungry',
                      child: PetFeederActivity(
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