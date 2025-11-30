

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class TemperatureActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const TemperatureActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<TemperatureActivity> createState() => _TemperatureActivityState();
}

class _TemperatureActivityState extends State<TemperatureActivity> {
  int? temperature;

  String get weatherEmoji {
    if (temperature == null) return '🌡️';
    if (temperature! < 10) return '❄️';
    if (temperature! < 25) return '🌤️';
    return '🔥';
  }

  String get weatherText {
    if (temperature == null) return 'Set temperature';
    if (temperature! < 10) return 'Cold!';
    if (temperature! < 25) return 'Nice!';
    return 'Hot!';
  }

  Color get weatherColor {
    if (temperature == null) return AppColors.story;
    if (temperature! < 10) return Colors.blue.shade100;
    if (temperature! < 25) return Colors.green.shade100;
    return Colors.red.shade100;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DragTarget<int>(
          onAccept: (data) {
            setState(() => temperature = data);
            widget.onComplete(true);
          },
          builder: (context, candidateData, rejectedData) {
            return Container(
              height: 160,
              decoration: BoxDecoration(
                color: weatherColor,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: candidateData.isNotEmpty ? AppColors.secondary : AppColors.secondary,
                  width: candidateData.isNotEmpty ? 4 : 3,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(weatherEmoji, style: const TextStyle(fontSize: 60)),
                    const SizedBox(height: 8),
                    Text(
                      'temperature = ${temperature ?? '___'}°',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Fredoka',
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      weatherText,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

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
                'Drag a Temperature 👇',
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
                children: [
                  _buildTempDraggable(5, '❄️'),
                  _buildTempDraggable(20, '🌤️'),
                  _buildTempDraggable(35, '🔥'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTempDraggable(int temp, String emoji) {
    return Draggable<int>(
      data: temp,
      feedback: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Text(
                '$temp°',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.button,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Text(
                '$temp°',
                style: TextStyle(
                  color: AppColors.sequence,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Fredoka",
                ),
              ),
            ],
          ),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              '$temp°',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: "Fredoka",
              ),
            ),
          ],
        ),
      ),
    );
  }
}