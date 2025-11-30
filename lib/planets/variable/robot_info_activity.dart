

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class RobotInfoActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const RobotInfoActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<RobotInfoActivity> createState() => _RobotInfoActivityState();
}

class _RobotInfoActivityState extends State<RobotInfoActivity> {
  String? name;
  String? age;
  String? color;

  final Map<String, String> correctAnswers = {
    'name': 'Robo',
    'age': '7',
    'color': 'Blue',
  };

  bool get isComplete =>
      name == correctAnswers['name'] &&
          age == correctAnswers['age'] &&
          color == correctAnswers['color'];

  @override
  void didUpdateWidget(RobotInfoActivity oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Defer the callback until after the build phase completes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onComplete(isComplete);
    });
  }

  void _updateCompletion() {
    widget.onComplete(isComplete);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildVariableBox('name', name, '👤', (data) {
          setState(() => name = data);
          _updateCompletion();
        }),
        const SizedBox(height: 12),
        _buildVariableBox('age', age, '🎂', (data) {
          setState(() => age = data);
          _updateCompletion();
        }),
        const SizedBox(height: 12),
        _buildVariableBox('color', color, '🎨', (data) {
          setState(() => color = data);
          _updateCompletion();
        }),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                'Drag Values Here 👇',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontFamily: "Fredoka",
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildDraggable('Robo', name == 'Robo'),
                  _buildDraggable('7', age == '7'),
                  _buildDraggable('Blue', color == 'Blue'),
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
                const Text('🤖', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Text(
                  '✨ Perfect! All variables set!',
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

  Widget _buildVariableBox(String varName, String? value, String emoji, Function(String) onAccept) {
    bool isCorrect = value == correctAnswers[varName];

    return DragTarget<String>(
      onAccept: onAccept,
      builder: (context, candidateData, rejectedData) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.sequence,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isCorrect ? AppColors.right : AppColors.button,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Text(
                '$varName = ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Fredoka',
                  color: AppColors.primary,
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    value ?? '___',
                    style: TextStyle(
                      fontSize: 16,
                      color: value != null ? AppColors.primary : AppColors.button,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ),
              ),
              if (isCorrect)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Icon(Icons.check_circle, color: AppColors.right, size: 28),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDraggable(String value, bool isUsed) {
    return Opacity(
      opacity: isUsed ? 0.3 : 1.0,
      child: Draggable<String>(
        data: value,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: "Fredoka",
              ),
            ),
          ),
        ),
        childWhenDragging: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.button,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(
              color: AppColors.sequence,
              fontSize: 16,
              fontFamily: "Fredoka",
            ),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: "Fredoka",
            ),
          ),
        ),
      ),
    );
  }
}