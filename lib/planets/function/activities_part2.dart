import 'package:flutter/material.dart';
import '../../app_colors.dart';


// Helper to display code lines
Widget buildCodeLine(String text, int indent,
    {Color color = Colors.greenAccent, double fontSize = 14}) {
  return Padding(
    padding: EdgeInsets.only(left: indent * 15.0, top: 2, bottom: 2),
    child: Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: 'Courier',
        color: color,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

// =========================================================================
// Activity 3: Car Wash Game (Reusability/Modularity)
// =========================================================================
class CarWashActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const CarWashActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<CarWashActivity> createState() => _CarWashActivityState();
}

class _CarWashActivityState extends State<CarWashActivity> {
  List<String> smallFunctions = ['💦 spray()', '🧼 soap()', '💨 dry()', '✨ polish()'];
  int currentStep = -1;
  int carsWashed = 0;
  String currentCarEmoji = '🚗';
  bool isComplete = false;

  void washCar() {
    // Prevent continuing after 3 cars
    if (carsWashed >= 3) return;

    setState(() {
      if (currentStep < smallFunctions.length - 1) {
        currentStep++;
        if (currentStep == 0) currentCarEmoji = '💦';
        else if (currentStep == 1) currentCarEmoji = '🧼';
        else if (currentStep == 2) currentCarEmoji = '💨';
        else if (currentStep == 3) currentCarEmoji = '✨';
      } else {
        carsWashed++;
        currentStep = -1;
        currentCarEmoji = '🚗';

        if (carsWashed >= 3) {
          isComplete = true;
          widget.onComplete();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xff1a1a1a),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildCodeLine('void washCar() {', 0),
              buildCodeLine('  spray();', 1,
                  color: currentStep == 0 ? Colors.yellow : Colors.grey),
              buildCodeLine('  soap();', 1,
                  color: currentStep == 1 ? Colors.yellow : Colors.grey),
              buildCodeLine('  dry();', 1,
                  color: currentStep == 2 ? Colors.yellow : Colors.grey),
              buildCodeLine('  polish();', 1,
                  color: currentStep == 3 ? Colors.yellow : Colors.grey),
              buildCodeLine('}', 0),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 150,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade100, Colors.cyan.shade100],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.blue, width: 3),
          ),
          child: Center(
            child: Text(currentCarEmoji, style: TextStyle(fontSize: 80)),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(smallFunctions.length, (index) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: index <= currentStep ? Colors.green : Colors.grey.shade300,
              ),
            );
          }),
        ),
        SizedBox(height: 20),

        if (isComplete) ...[
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.right.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.right, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: AppColors.right, size: 32),
                SizedBox(width: 12),
                Text(
                  '🎉 All Cars Washed!',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.right,
                    fontFamily: "Fredoka",
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
        ],

        ElevatedButton(
          onPressed: carsWashed < 3 ? washCar : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: currentStep == -1 ? Colors.purple : Colors.blue,
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            currentStep == -1
                ? 'CALL washCar()!'
                : (currentStep < smallFunctions.length - 1
                ? 'Next Step'
                : 'Finish Car!'),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "Fredoka",
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Cars Washed: $carsWashed/3 🚗',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: "Fredoka",
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 4: Code Builder (Structure)
// =========================================================================
class CodeBuilderActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const CodeBuilderActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<CodeBuilderActivity> createState() => _CodeBuilderActivityState();
}

class _CodeBuilderActivityState extends State<CodeBuilderActivity> {
  List<String> codeBlocks = [];
  List<String> availableBlocks = [
    'function',
    'greet()',
    '{',
    'return',
    '"Hello"',
    '}'
  ];
  List<String> correctOrder = [
    'function',
    'greet()',
    '{',
    'return',
    '"Hello"',
    '}'
  ];
  bool isCorrect = false;
  int attempts = 0;

  void addBlock(String block) {
    // Prevent overflow - max 6 blocks
    if (codeBlocks.length >= 6) return;

    setState(() {
      codeBlocks.add(block);
      availableBlocks.remove(block);
    });
  }

  void checkCode() {
    setState(() {
      isCorrect = codeBlocks.join() == correctOrder.join();
      attempts++;
      if (isCorrect) widget.onComplete();
    });
  }

  void reset() {
    setState(() {
      availableBlocks = [
        'function',
        'greet()',
        '{',
        'return',
        '"Hello"',
        '}'
      ];
      codeBlocks.clear();
      isCorrect = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xff1a1a1a),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple, width: 2),
          ),
          child: Text(
            'Build a function that returns "Hello"',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              fontFamily: "Fredoka",
            ),
          ),
        ),
        SizedBox(height: 20),
        DragTarget<String>(
          onAccept: addBlock,
          builder: (context, candidateData, rejectedData) {
            return Container(
              height: 180,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: candidateData.isNotEmpty
                    ? Colors.green.shade50
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.purple,
                  width: 3,
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: codeBlocks.isEmpty
                      ? [
                    Text(
                      '📦 Drop code blocks here!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Fredoka",
                      ),
                    )
                  ]
                      : codeBlocks
                      .map((block) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      block,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Courier',
                        color: Colors.purple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ))
                      .toList(),
                ),
              ),
            );
          },
        ),
        SizedBox(height: 20),
        Text(
          'Drag Blocks:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 10),
        Container(
          height: 100,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: availableBlocks.map((block) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Draggable<String>(
                    data: block,
                    feedback: Material(
                      color: Colors.transparent,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          block,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Fredoka",
                          ),
                        ),
                      ),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.3,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          block,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Fredoka",
                          ),
                        ),
                      ),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        block,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: codeBlocks.length == 6 ? checkCode : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              child: Text(
                'Check Code! ✅',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontFamily: "Fredoka",
                ),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontFamily: "Fredoka",
                ),
              ),
            ),
          ],
        ),
        if (attempts > 0) ...[
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isCorrect ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCorrect ? AppColors.right : Colors.red,
                width: 2,
              ),
            ),
            child: Text(
              isCorrect ? '🎉 Perfect! Function Complete!' : '❌ Wrong order! Try again!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: "Fredoka",
              ),
            ),
          ),
        ],
      ],
    );
  }
}