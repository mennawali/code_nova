// ===== FILE 4: RollerCoasterActivity =====
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class RollerCoasterActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const RollerCoasterActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<RollerCoasterActivity> createState() => _RollerCoasterActivityState();
}

class _RollerCoasterActivityState extends State<RollerCoasterActivity> {
  double height = 120;
  final double requiredHeight = 140;
  bool? canRide;
  bool activityCompleted = false;

  void checkHeight() {
    setState(() {
      canRide = height >= requiredHeight;
      if (canRide == true && !activityCompleted) {
        activityCompleted = true;
        widget.onComplete(true);
      }
    });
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
              _buildCodeLine('if (height >= 140) {', 0),
              _buildCodeLine('    allowRide();', 1),
              _buildCodeLine('} else {', 0),
              _buildCodeLine('    denyRide();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Roller Coaster Visual
        Container(
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade200, Colors.blue.shade50],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Stack(
            children: [
              // Roller Coaster
              Positioned(
                top: 20,
                right: 20,
                child: Text('🎢', style: TextStyle(fontSize: 60)),
              ),
              // Height Requirement Line
              Positioned(
                left: 20,
                top: 80,
                right: 100,
                child: Container(
                  height: 3,
                  color: Colors.red,
                  child: Row(
                    children: [
                      Text(
                        '140 cm',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          fontFamily: 'Fredoka',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Child
              Positioned(
                left: 40,
                bottom: 20,
                child: Column(
                  children: [
                    Text(
                      '👶',
                      style: TextStyle(fontSize: height >= requiredHeight ? 60 : 40),
                    ),
                    Text(
                      '${height.toInt()} cm',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Fredoka',
                        color: height >= requiredHeight ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Height Slider
        Text(
          'Adjust Height:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: 'Fredoka',
          ),
        ),
        Slider(
          value: height,
          min: 100,
          max: 180,
          divisions: 80,
          activeColor: height >= requiredHeight ? Colors.green : Colors.red,
          label: '${height.toInt()} cm',
          onChanged: (value) {
            setState(() {
              height = value;
              canRide = null;
            });
          },
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: checkHeight,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            'Check Height!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Fredoka',
            ),
          ),
        ),

        if (canRide != null) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: canRide! ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: canRide! ? Colors.green : Colors.red,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  canRide! ? Icons.check_circle : Icons.cancel,
                  color: canRide! ? Colors.green : Colors.red,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  canRide! ? 'You can ride! 🎉' : 'Too short! Grow taller! 📏',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Fredoka',
                    color: canRide! ? Colors.green.shade900 : Colors.red.shade900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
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