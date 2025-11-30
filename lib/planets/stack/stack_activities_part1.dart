import 'package:flutter/material.dart';
import '../../app_colors.dart';

// =========================================================================
// Activity 1: Stack Demo
// =========================================================================
class StackDemoActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const StackDemoActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<StackDemoActivity> createState() => _StackDemoActivityState();
}

class _StackDemoActivityState extends State<StackDemoActivity> {
  List<String> taskStack = [];
  static const int maxSize = 6;
  String message = 'Ready! Push a task onto the stack.';

  void pushTask() {
    if (taskStack.length < maxSize) {
      final newTask = 'Task ${taskStack.length + 1}';
      setState(() {
        taskStack.add(newTask);
        message = '✅ PUSHED: $newTask';
        if (taskStack.length >= 3) {
          widget.onComplete();
        }
      });
    } else {
      setState(() {
        message = '❌ STACK OVERFLOW!';
      });
    }
  }

  void popTask() {
    if (taskStack.isNotEmpty) {
      final poppedTask = taskStack.last;
      setState(() {
        taskStack.removeLast();
        message = '✅ POPPED: $poppedTask';
      });
    } else {
      setState(() {
        message = '❌ Stack is empty!';
      });
    }
  }

  void peekTask() {
    if (taskStack.isNotEmpty) {
      setState(() {
        message = '👀 Top task: ${taskStack.last}';
      });
    } else {
      setState(() {
        message = '👀 Stack is empty!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Add at least 3 tasks to the stack!',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            message,
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 16,
              fontFamily: "Fredoka",
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20),
        Container(
          width: 200,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary, width: 3),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned(
                bottom: 0,
                child: Container(width: 200, height: 8, color: AppColors.primary),
              ),
              ...taskStack.asMap().entries.map((e) {
                return Positioned(
                  bottom: e.key * 40.0,
                  child: Container(
                    width: 150,
                    height: 35,
                    decoration: BoxDecoration(
                      color: e.key == taskStack.length - 1
                          ? Colors.yellow
                          : Colors.blueGrey.shade200,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      e.value,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: pushTask,
              child: Text(
                'PUSH',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: popTask,
              child: Text('POP', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: peekTask,
              child: Text(
                'PEEK',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            ),
          ],
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 2: Color Stack Challenge
// =========================================================================
class ColorStackActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const ColorStackActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<ColorStackActivity> createState() => _ColorStackActivityState();
}

class _ColorStackActivityState extends State<ColorStackActivity> {
  List<Color> colorStack = [];
  List<Color> targetColors = [Colors.red, Colors.blue, Colors.green];

  void pushColor(Color color) {
    setState(() {
      colorStack.add(color);
      if (colorStack.length == targetColors.length &&
          colorStack.toString() == targetColors.toString()) {
        widget.onComplete();
      }
    });
  }

  void popColor() {
    setState(() {
      if (colorStack.isNotEmpty) colorStack.removeLast();
    });
  }

  Widget _colorButton(Color color) {
    return ElevatedButton(
      onPressed: () => pushColor(color),
      child: Text(''),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(50, 40),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Stack colors in order: Red → Blue → Green',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 20),
        Container(
          width: 180,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary, width: 3),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              ...colorStack.asMap().entries.map((e) {
                return Positioned(
                  bottom: e.key * 50.0,
                  child: Container(
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                      color: e.value,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _colorButton(Colors.red),
            SizedBox(width: 10),
            _colorButton(Colors.blue),
            SizedBox(width: 10),
            _colorButton(Colors.green),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: popColor,
              child: Text('POP', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}