import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:flutter/material.dart';
import '../../app_colors.dart';
import 'stack_activities_part1.dart';
import 'stack_activities_part2.dart';

class StackPlanet extends StatefulWidget {
  final int levelIndex;

  const StackPlanet({Key? key, this.levelIndex = 5}) : super(key: key);

  @override
  State<StackPlanet> createState() => _StackPlanetState();
}

class _StackPlanetState extends State<StackPlanet> {
  // Tracking completion status for the 4 activities
  Map<String, bool> activityCompletion = {
    'stack_demo': false,
    'color_stack': false,
    'number_stack': false,
    'push_pop_order': false,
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
                    builder: (context) => QuizScreen(levelIndex: 5),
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
                      color: AppColors.primary,
                      blurRadius: 20,
                      offset: Offset(0, 5),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      ' Stack Planet',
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
                    // Activity 1: Stack Demo
                    ActivityCard(
                      title: '📦 Stack Demo',
                      description: 'Learn how PUSH, POP, and PEEK work',
                      isCompleted: activityCompletion['stack_demo']!,
                      child: StackDemoActivity(
                        onComplete: () => markActivityComplete('stack_demo'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 2: Color Stack
                    ActivityCard(
                      title: '🎨 Color Stack Challenge',
                      description: 'Stack colors in the correct order',
                      isCompleted: activityCompletion['color_stack']!,
                      child: ColorStackActivity(
                        onComplete: () => markActivityComplete('color_stack'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 3: Number Stack
                    ActivityCard(
                      title: '🔢 Number Stack Challenge',
                      description: 'Stack numbers in the correct order',
                      isCompleted: activityCompletion['number_stack']!,
                      child: NumberStackActivity(
                        onComplete: () => markActivityComplete('number_stack'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 4: Push Pop Order
                    ActivityCard(
                      title: '🎯 Push & Pop Order Challenge',
                      description: 'Pop items in the correct order',
                      isCompleted: activityCompletion['push_pop_order']!,
                      child: PushPopOrderActivity(
                        onComplete: () => markActivityComplete('push_pop_order'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Final Submit Button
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
            ? Border.all(color: Colors.green, width: 3)
            : null,
        boxShadow: [
          BoxShadow(
            color: isCompleted
                ? Colors.green.withOpacity(0.3)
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontFamily: "Fredoka",
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.button,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ],
                ),
              ),
              if (isCompleted)
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 32,
                ),
            ],
          ),
          SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}