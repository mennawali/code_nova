import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:flutter/material.dart';

import '../../app_colors.dart';
import 'loop_activities_part1.dart';
import 'loop_activities_part2.dart';


class LoopPlanet extends StatefulWidget {
  final int levelIndex;

  const LoopPlanet({Key? key, this.levelIndex = 3}) : super(key: key);

  @override
  State<LoopPlanet> createState() => _LoopPlanetState();
}

class _LoopPlanetState extends State<LoopPlanet> {
  // Track completion of each activity
  Map<String, bool> activityCompletion = {
    'stars': false,
    'balloons': false,
    'cookies': false,
    'garden': false,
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
                    builder: (context) => QuizScreen(levelIndex: 3),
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
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Loop Planet ',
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
                    // Activity 1: Dance Robot


                    const SizedBox(height: 16),

                    // Activity 2: Star Collector
                    ActivityCard(
                      title: '⭐ Star Collector!',
                      description: 'Click to collect 10 starts',
                      isComplete: activityCompletion['stars']!,
                      child: StarCollectorActivity(
                        onComplete: () => markActivityComplete('stars'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 3: Balloon Pop
                    ActivityCard(
                      title: '🎈 Balloon Pop Party!',
                      description: 'Click to pop 8 ballons',
                      isComplete: activityCompletion['balloons']!,
                      child: BalloonPopActivity(
                        onComplete: () => markActivityComplete('balloons'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 4: Cookie Baker
                    ActivityCard(
                      title: '🍪 Cookie Baker!',
                      description: 'Click to bake cookies',
                      isComplete: activityCompletion['cookies']!,
                      child: CookieBakerActivity(
                        onComplete: () => markActivityComplete('cookies'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Activity 5: Plant Garden
                    ActivityCard(
                      title: '🌱 Magic Garden!',
                      description: 'Click to planet flowers',
                      isComplete: activityCompletion['garden']!,
                      child: PlantGardenActivity(
                        onComplete: () => markActivityComplete('garden'),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Quiz Button
                    Padding(
                      padding: const EdgeInsets.all(20.0),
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
                    )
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
  final String title;
  final String description;
  final Widget child;
  final bool isComplete;

  const ActivityCard({
    Key? key,
    required this.title,
    required this.description,
    required this.child,
    this.isComplete = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isComplete ? AppColors.right : Colors.transparent,
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: isComplete
                ? AppColors.right.withOpacity(0.3)
                : Colors.purple.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
              if (isComplete)
                Icon(
                  Icons.check_circle,
                  color: AppColors.right,
                  size: 28,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.button,
              fontFamily: "Fredoka",
            ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}


Widget buildCodeLine(String text, int indent) {
  return Padding(
    padding: EdgeInsets.only(left: indent * 20.0, top: 2, bottom: 2),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontFamily: 'Courier',
        color: Colors.greenAccent,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}