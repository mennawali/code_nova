// ===== FILE 1: MagicDoorActivity =====
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';
import 'dart:math';

class MagicDoorActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const MagicDoorActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<MagicDoorActivity> createState() => _MagicDoorActivityState();
}

class _MagicDoorActivityState extends State<MagicDoorActivity> with SingleTickerProviderStateMixin {
  bool hasKey = false;
  bool doorOpened = false;
  bool activityCompleted = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void checkDoor() {
    setState(() {
      if (hasKey) {
        doorOpened = true;
        if (!activityCompleted) {
          activityCompleted = true;
          widget.onComplete(true);
        }
        _controller.forward();
      } else {
        doorOpened = false;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
              _buildCodeLine('if (hasKey == true) {', 0),
              _buildCodeLine('    openDoor();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Door Animation
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.brown.shade700,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.amber, width: 3),
              ),
              child: Stack(
                children: [
                  // Door Frame
                  Center(
                    child: Container(
                      width: 150,
                      height: 180,
                      decoration: BoxDecoration(
                        color: Colors.brown.shade900,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  // Door (opens)
                  Center(
                    child: Transform(
                      alignment: Alignment.centerLeft,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(-_animation.value * pi / 2),
                      child: Container(
                        width: 150,
                        height: 180,
                        decoration: BoxDecoration(
                          color: Colors.brown.shade600,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.brown.shade800, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            doorOpened ? '✨' : '🔒',
                            style: TextStyle(fontSize: 50),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (doorOpened)
                    Center(
                      child: Text(
                        '🎉',
                        style: TextStyle(fontSize: 80),
                      ),
                    ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 20),

        // Key Toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'hasKey = ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Courier',
                color: AppColors.primary,
              ),
            ),
            Switch(
              value: hasKey,
              onChanged: (value) {
                setState(() {
                  hasKey = value;
                  if (!value) {
                    doorOpened = false;
                    _controller.reverse();
                  }
                });
              },
              activeColor: Colors.green,
            ),
            Text(
              hasKey ? 'true 🔑' : 'false',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Fredoka',
                color: hasKey ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: checkDoor,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            'Try to Open Door! 🚪',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Fredoka',
            ),
          ),
        ),

        if (!hasKey && !activityCompleted) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.red, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock, color: Colors.red),
                const SizedBox(width: 8),
                Text(
                  'Need key to open!',
                  style: TextStyle(
                    color: Colors.red.shade900,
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
                const Text('✨', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Text(
                  'Door Opened! Perfect!',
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

  Widget _buildCodeLine(String text, int indent) {
    return Padding(
      padding: EdgeInsets.only(left: indent * 20.0, top: 4, bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontFamily: 'Courier',
          color: Colors.greenAccent,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}