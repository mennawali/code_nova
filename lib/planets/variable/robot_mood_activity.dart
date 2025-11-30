// lib/variable_planet/activities/robot_mood_activity.dart

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class RobotMoodActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const RobotMoodActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<RobotMoodActivity> createState() => _RobotMoodActivityState();
}

class _RobotMoodActivityState extends State<RobotMoodActivity> {
  String? mood;

  bool get isComplete => mood != null;

  void _updateCompletion() {
    widget.onComplete(isComplete);
  }

  String get robotImage {
    if (mood == 'happy') return 'assets/images/happy_robo.png';
    if (mood == 'sad') return 'assets/images/sad_robo.png';
    if (mood == 'angry') return 'assets/images/angry_robo.png';
    return 'assets/images/happy_robo.png'; // default
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Robot Display
        DragTarget<String>(
          onWillAcceptWithDetails: (details) =>
          details.data == 'happy' || details.data == 'sad' || details.data == 'angry',
          onAcceptWithDetails: (details) {
            setState(() => mood = details.data);
            _updateCompletion();
          },
          builder: (context, candidateData, rejectedData) {
            return Container(
              height: 250,
              decoration: BoxDecoration(
                color: AppColors.story,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: candidateData.isNotEmpty ? AppColors.secondary : AppColors.button,
                  width: candidateData.isNotEmpty ? 4 : 3,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (mood != null)
                      Image.asset(
                        robotImage,
                        width: 120,
                        height: 120,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.android,
                            size: 120,
                            color: AppColors.button,
                          );
                        },
                      )
                    else
                      Icon(
                        Icons.android,
                        size: 120,
                        color: AppColors.button,
                      ),
                    const SizedBox(height: 12),
                    Text(
                      'mood = "${mood ?? '___'}"',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Fredoka',
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 20),

        // Mood Options with Images
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose Robot Mood 👇',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontFamily: "Fredoka",
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildMoodDraggable('happy', 'Happy', mood == 'happy'),
                  _buildMoodDraggable('sad', 'Sad', mood == 'sad'),
                  _buildMoodDraggable('angry', 'Angry', mood == 'angry'),
                ],
              ),
            ],
          ),
        ),

        if (isComplete) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: AppColors.right, size: 32),
                const SizedBox(width: 12),
                Text(
                  '✨ Great! Mood set!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMoodDraggable(String moodValue, String label, bool isUsed) {
    String imagePath = 'assets/images/${moodValue}_robo.png';

    return Opacity(
      opacity: isUsed ? 0.5 : 1.0,
      child: Draggable<String>(
        data: moodValue,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            width: 90,
            height: 110,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha:0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  imagePath,
                  width: 50,
                  height: 50,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.android, size: 50, color: AppColors.primary);
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Fredoka",
                  ),
                ),
              ],
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: Container(
            width: 90,
            height: 110,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.button,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  imagePath,
                  width: 50,
                  height: 50,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.android, size: 50, color: AppColors.sequence);
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.sequence,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Fredoka",
                  ),
                ),
              ],
            ),
          ),
        ),
        child: Container(
          width: 90,
          height: 110,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
            border: isUsed ? Border.all(color: AppColors.right, width: 3) : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.android, size: 50, color: AppColors.primary);
                },
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Fredoka",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}