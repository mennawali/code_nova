import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:flutter/material.dart';
import '../../app_colors.dart';
import 'activities_part1.dart';
import 'activities_part2.dart';

class QueuePlanet extends StatefulWidget {
  final int levelIndex;

  const QueuePlanet({Key? key, this.levelIndex = 6}) : super(key: key);

  @override
  State<QueuePlanet> createState() => _QueuePlanetState();
}

class _QueuePlanetState extends State<QueuePlanet> {
  // Tracking completion status for the 4 activities
  Map<String, bool> activityCompletion = {
    'queue_demo': false,
    'color_queue': false,
    'number_queue': false,
    'dequeue_order': false,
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
                    builder: (context) => QuizScreen(levelIndex: 6),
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
                      'Queue Planet',
                      style: TextStyle(
                        fontSize: 32,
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
                    // Activity 1: Queue Demo
                    ActivityCard(
                      title: '👥 Queue Demo',
                      description: 'Learn how ENQUEUE, DEQUEUE, and PEEK work',
                      isCompleted: activityCompletion['queue_demo']!,
                      child: QueueDemoActivity(
                        onComplete: () => markActivityComplete('queue_demo'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 2: Color Queue
                    ActivityCard(
                      title: '🎨 Color Queue Challenge',
                      description: 'Queue colors in the correct order',
                      isCompleted: activityCompletion['color_queue']!,
                      child: ColorQueueActivity(
                        onComplete: () => markActivityComplete('color_queue'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 3: Number Queue
                    ActivityCard(
                      title: '🔢 Number Queue Challenge',
                      description: 'Queue numbers in the correct order',
                      isCompleted: activityCompletion['number_queue']!,
                      child: NumberQueueActivity(
                        onComplete: () => markActivityComplete('number_queue'),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Activity 4: Dequeue Order
                    ActivityCard(
                      title: '🎯 Dequeue Order Challenge',
                      description: 'Dequeue items in the correct order',
                      isCompleted: activityCompletion['dequeue_order']!,
                      child: DequeueOrderActivity(
                        onComplete: () => markActivityComplete('dequeue_order'),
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
        color: Colors.white,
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