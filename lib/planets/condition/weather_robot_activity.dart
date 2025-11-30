// ===== FILE 5: WeatherRobotActivity =====
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class WeatherRobotActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const WeatherRobotActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<WeatherRobotActivity> createState() => _WeatherRobotActivityState();
}

class _WeatherRobotActivityState extends State<WeatherRobotActivity> {
  String weather = 'sunny';
  bool activityCompleted = false;
  Set<String> triedWeathers = {};

  String get robotEmoji {
    if (weather == 'sunny') return '😎';
    if (weather == 'rainy') return '☔';
    if (weather == 'snowy') return '🧣';
    return '🤖';
  }

  String get robotClothes {
    if (weather == 'sunny') return 'Sunglasses';
    if (weather == 'rainy') return 'Raincoat';
    if (weather == 'snowy') return 'Winter Coat';
    return 'Nothing';
  }

  Color get backgroundColor {
    if (weather == 'sunny') return Colors.yellow.shade100;
    if (weather == 'rainy') return Colors.blue.shade100;
    if (weather == 'snowy') return Colors.cyan.shade50;
    return Colors.grey.shade100;
  }

  void _updateCompletion() {
    triedWeathers.add(weather);
    if (triedWeathers.length >= 3 && !activityCompleted) {
      setState(() {
        activityCompleted = true;
      });
      widget.onComplete(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Code Display
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xff1a1a1a),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCodeLine('if (weather == "sunny") {', 0),
              _buildCodeLine('    wear("Sunglasses");', 1),
              _buildCodeLine('} else if (weather == "rainy") {', 0),
              _buildCodeLine('    wear("Raincoat");', 1),
              _buildCodeLine('} else {', 0),
              _buildCodeLine('    wear("Winter Coat");', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Robot Display
        AnimatedContainer(
          duration: Duration(milliseconds: 500),
          height: 200,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  robotEmoji,
                  style: TextStyle(fontSize: 80),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.purple, width: 2),
                  ),
                  child: Text(
                    'Wearing: $robotClothes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontFamily: 'Fredoka',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Weather Buttons
        Text(
          'Choose Weather:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: 'Fredoka',
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: [
            _buildWeatherButton('sunny', '☀️', Colors.yellow),
            _buildWeatherButton('rainy', '🌧️', Colors.blue),
            _buildWeatherButton('snowy', '❄️', Colors.cyan),
          ],
        ),

        const SizedBox(height: 16),

        // Progress Indicator
        if (!activityCompleted) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Try all 3 weather types! (${triedWeathers.length}/3)',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Fredoka',
                  ),
                ),
              ],
            ),
          ),
        ],

        if (activityCompleted) ...[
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
                  '✨ Perfect! Robot is ready!',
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

  Widget _buildWeatherButton(String type, String emoji, Color color) {
    bool isSelected = weather == type;
    bool isCompleted = triedWeathers.contains(type);
    return ElevatedButton(
      onPressed: () {
        setState(() {
          weather = type;
          _updateCompletion();
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : (isCompleted ? color.withOpacity(0.5) : Colors.grey.shade300),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: isSelected ? 8 : 2,
      ),
      child: Stack(
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: 30),
          ),
          if (isCompleted && !isSelected)
            Positioned(
              right: -5,
              top: -5,
              child: Icon(Icons.check_circle, color: Colors.green, size: 20),
            ),
        ],
      ),
    );
  }

  Widget _buildCodeLine(String text, int indent) {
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
}