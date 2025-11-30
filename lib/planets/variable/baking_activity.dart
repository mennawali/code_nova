

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class BakingActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const BakingActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<BakingActivity> createState() => _BakingActivityState();
}

class _BakingActivityState extends State<BakingActivity> {
  int? sugar;
  int? eggs;
  int? flour;

  bool get isCorrect => sugar == 2 && eggs == 3 && flour == 4;

  void _updateCompletion() {
    widget.onComplete(isCorrect);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.secondary.withOpacity(0.3), AppColors.secondary.withOpacity(0.1)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.secondary, width: 2),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('📋', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 8),
                  Text(
                    'Recipe Requirements',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildRequirement('🧂', 'Sugar', '2 cups'),
                  _buildRequirement('🥚', 'Eggs', '3 eggs'),
                  _buildRequirement('🌾', 'Flour', '4 cups'),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _buildIngredientBox('sugar', sugar, '🧂', 2, (val) {
          setState(() => sugar = val);
          _updateCompletion();
        }),
        const SizedBox(height: 12),
        _buildIngredientBox('eggs', eggs, '🥚', 3, (val) {
          setState(() => eggs = val);
          _updateCompletion();
        }),
        const SizedBox(height: 12),
        _buildIngredientBox('flour', flour, '🌾', 4, (val) {
          setState(() => flour = val);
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
                'Drag Numbers Here 👇',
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
                children: [
                  _buildNumberDraggable(2, sugar == 2),
                  _buildNumberDraggable(3, eggs == 3),
                  _buildNumberDraggable(4, flour == 4),
                ],
              ),
            ],
          ),
        ),

        if (isCorrect) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text('🎂', style: TextStyle(fontSize: 60)),
                const SizedBox(height: 8),
                Text(
                  'Perfect Cake!',
                  style: TextStyle(
                    fontSize: 22,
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

  Widget _buildRequirement(String emoji, String name, String amount) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 32)),
        const SizedBox(height: 4),
        Text(
          name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.button,
            fontFamily: "Fredoka",
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientBox(String name, int? value, String emoji, int correct, Function(int) onAccept) {
    bool isCorrect = value == correct;

    return DragTarget<int>(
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
                '$name = ',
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
                    value?.toString() ?? '___',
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

  Widget _buildNumberDraggable(int number, bool isUsed) {
    return Opacity(
      opacity: isUsed ? 0.3 : 1.0,
      child: Draggable<int>(
        data: number,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            width: 60,
            height: 60,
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
            child: Center(
              child: Text(
                '$number',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Fredoka",
                ),
              ),
            ),
          ),
        ),
        childWhenDragging: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.button,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color: AppColors.sequence,
                fontSize: 24,
                fontFamily: "Fredoka",
              ),
            ),
          ),
        ),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: "Fredoka",
              ),
            ),
          ),
        ),
      ),
    );
  }
}