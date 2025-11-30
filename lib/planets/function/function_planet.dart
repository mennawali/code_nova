import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:flutter/material.dart';

import '../../app_colors.dart';
import 'activiies_part1.dart';
import 'activities_part2.dart';


class FunctionPlanet extends StatefulWidget {
  final int levelIndex;

  const FunctionPlanet({Key? key, this.levelIndex = 5}) : super(key: key);

  @override
  State<FunctionPlanet> createState() => _FunctionPlanetState();
}

class _FunctionPlanetState extends State<FunctionPlanet> {
  // Tracking completion status for the 4 activities
  Map<String, bool> activityCompletion = {
    'sandwitch': false,
    'efficiency': false,
    'carwash': false,
    'codebuilder': false,
  };

  void markActivityComplete(String activityKey) {
    setState(() {
      activityCompletion[activityKey] = true;
    });
  }

  bool get allActivitiesComplete {
    return activityCompletion.values.every((completed) => completed);
  }

  void _attemptQuiz() {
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(levelIndex: 4),
                  ),
                );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.3),
                      blurRadius: 20,
                      offset: Offset(0, 5),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🚀 Function Galaxy',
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

              // Activities List
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(16),
                  children: [
                    // Activity 1: Sandwitch Factory
                    ActivityCard(
                      title: '🍔 Sandwitch Factory!',
                      description: 'Drag ingredients in order to build the sandwitch',
                      isCompleted: activityCompletion['sandwitch']!,
                      child: SandwitchFactoryActivity(
                        onComplete: () => markActivityComplete('sandwitch'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 2: The Efficiency Race
                    ActivityCard(
                      title: '⚡ The Efficiency Race!',
                      description: 'Compare 5 steps vs. calling one function',
                      isCompleted: activityCompletion['efficiency']!,
                      child: EfficiencyRaceActivity(
                        onComplete: () => markActivityComplete('efficiency'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 3: Car Wash Game
                    ActivityCard(
                      title: '🚗 Car Wash Game!',
                      description: 'Wash 3 cars using small functions',
                      isCompleted: activityCompletion['carwash']!,
                      child: CarWashActivity(
                        onComplete: () => markActivityComplete('carwash'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 4: Code Builder
                    ActivityCard(
                      title: '🎮 Code Builder!',
                      description: 'Drag blocks to build a correct function',
                      isCompleted: activityCompletion['codebuilder']!,
                      child: CodeBuilderActivity(
                        onComplete: () => markActivityComplete('codebuilder'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Final Quiz Button
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Container(
                          width: 350,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: allActivitiesComplete
                                ? AppColors.button
                                : Colors.grey,
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: allActivitiesComplete
                                  ? AppColors.button
                                  : Colors.grey,
                            ),
                            onPressed: _attemptQuiz,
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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable Activity Card Widget
class ActivityCard extends StatelessWidget {
  final String title, description;
  final Widget child;
  final bool isCompleted;

  const ActivityCard({
    Key? key,
    required this.title,
    required this.description,
    required this.child,
    this.isCompleted = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: isCompleted
            ? Border.all(color: AppColors.right, width: 3)
            : null,
        boxShadow: [
          BoxShadow(
            color: isCompleted
                ? AppColors.right.withOpacity(0.3)
                : Colors.purple.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              if (isCompleted)
                Icon(
                  Icons.check_circle,
                  color: AppColors.right,
                  size: 28,
                ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.button,
              fontFamily: "Fredoka",
            ),
          ),
          SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

// Helper to display code lines
Widget buildCodeLine(String text, int indent,
    {Color color = Colors.greenAccent, double fontSize = 14}) {
  return Padding(
    padding: EdgeInsets.only(left: indent * 15.0, top: 2, bottom: 2),
    child: Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: 'Courier',
        color: color,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}