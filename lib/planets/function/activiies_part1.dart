import 'package:flutter/material.dart';
import 'dart:math';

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
// Activity 1: Sandwitch Factory (Function Call/Sequence)
// =========================================================================
class SandwitchFactoryActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const SandwitchFactoryActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<SandwitchFactoryActivity> createState() => _SandwitchFactoryActivityState();
}

class _SandwitchFactoryActivityState extends State<SandwitchFactoryActivity>
    with TickerProviderStateMixin {
  List<String> sandwitch = [];
  List<String> correctOrder = ['🍞', '🍖', '🧀', '🍅', '🥬', '🍞'];
  int currentIngredientIndex = 0;
  String message = 'Ready! Drop the first bun 🍞';

  void makeSandwitch(String ingredient) {
    // Check if sandwitch is already complete
    if (sandwitch.length >= correctOrder.length) return;

    setState(() {
      if (ingredient == correctOrder[currentIngredientIndex]) {
        sandwitch.add(ingredient);
        currentIngredientIndex++;
        message = (sandwitch.length == correctOrder.length)
            ? '✅ Sandwitch Complete!'
            : 'Next: ${correctOrder[currentIngredientIndex]}';

        if (sandwitch.length == correctOrder.length) {
          widget.onComplete();
        }
      } else {
        message = '❌ Wrong! Next: ${correctOrder[currentIngredientIndex]}';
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
              buildCodeLine('void makeSandwitch() {', 0),
              buildCodeLine('  addBun();', 1,
                  color: currentIngredientIndex > 0
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('  addPatty();', 1,
                  color: currentIngredientIndex > 1
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('  addCheese();', 1,
                  color: currentIngredientIndex > 2
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('  addTomato();', 1,
                  color: currentIngredientIndex > 3
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('  addLettuce();', 1,
                  color: currentIngredientIndex > 4
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('  addTopBun();', 1,
                  color: currentIngredientIndex > 5
                      ? Colors.yellow
                      : Colors.grey),
              buildCodeLine('}', 0),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 180,
          padding: EdgeInsets.all(10),
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade100, Colors.yellow.shade100],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.orange, width: 3),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: sandwitch.reversed
                  .map((ing) => Text(ing, style: TextStyle(fontSize: 35)))
                  .toList(),
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          message,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Drag Ingredients:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 10),
        Container(
          height: 100,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Row(
              children: correctOrder.map((ing) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Draggable<String>(
                    data: ing,
                    feedback: Material(
                      color: Colors.transparent,
                      child: Text(ing, style: TextStyle(fontSize: 50)),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.3,
                      child: Text(ing, style: TextStyle(fontSize: 40)),
                    ),
                    child: Text(ing, style: TextStyle(fontSize: 40)),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        SizedBox(height: 15),
        DragTarget<String>(
          onAccept: makeSandwitch,
          builder: (context, candidateData, rejectedData) {
            return Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: candidateData.isNotEmpty
                    ? Colors.green.shade100
                    : Colors.purple.shade100,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.purple,
                  width: 3,
                ),
              ),
              child: Text(
                '🎯 DROP HERE!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Fredoka",
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 2: The Efficiency Race (Time-Saving/Efficiency)
// =========================================================================
class EfficiencyRaceActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const EfficiencyRaceActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<EfficiencyRaceActivity> createState() =>
      _EfficiencyRaceActivityState();
}

class _EfficiencyRaceActivityState extends State<EfficiencyRaceActivity>
    with TickerProviderStateMixin {
  int racer1Steps = 0;
  int targetSteps = 5;
  int targetLaps = 3;
  int lapsCompleted = 0;
  String message = 'Who will reach the finish line first?';

  late AnimationController _controller1;
  late AnimationController _controller2;

  double racer1Position = 0.0;
  double racer2Position = 0.0;

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );
    _controller2 = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 100),
    );
  }

  void runManualStep() {
    if (lapsCompleted >= targetLaps) return;

    if (racer1Steps < targetSteps) {
      setState(() {
        racer1Steps++;
        racer1Position += (1.0 / targetSteps);
        racer1Position = min(1.0, racer1Position);

        _controller1.forward(from: 0.0).then((_) => _controller1.reverse());
      });

      if (racer1Steps == targetSteps) {
        message = 'Manual Lap Done! (5 steps)';
      }
    }
    if (racer1Steps == 0 && racer1Position == 1.0) {
      racer1Position = 0.0;
      message = 'Ready for the next lap!';
    }
  }

  void callRunFunction() {
    if (lapsCompleted >= targetLaps) return;

    setState(() {
      lapsCompleted++;
      racer2Position = 1.0;

      _controller2.forward(from: 0.0).then((_) {
        if (lapsCompleted < targetLaps) {
          Future.delayed(const Duration(milliseconds: 300), () {
            setState(() {
              racer2Position = 0.0;
            });
          });
        }
        _controller2.reset();
      });

      message = (lapsCompleted < targetLaps)
          ? '🎉 Function Wins Lap $lapsCompleted!'
          : '🏆 FUNCTION WINS!';

      if (lapsCompleted == targetLaps) {
        widget.onComplete();
      }
    });
    racer1Steps = 0;
    racer1Position = 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final double emojiWidthOffset = 45;
      double trackWidth = constraints.maxWidth - emojiWidthOffset;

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
                buildCodeLine('// Manual (5 Calls):', 0, color: Colors.white),
                buildCodeLine('move(); move(); move(); move(); move();', 1,
                    color: Colors.redAccent),
                buildCodeLine('// Function (1 Call):', 0, color: Colors.white),
                buildCodeLine('runFiveSteps();', 1, color: Colors.blueAccent),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 150,
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black, width: 3),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(width: 5, color: Colors.green),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  top: 10,
                  left: trackWidth * racer1Position,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ScaleTransition(
                        scale: Tween<double>(begin: 0.8, end: 1.2)
                            .animate(_controller1),
                        child: Text('🚶', style: TextStyle(fontSize: 30)),
                      ),
                      Text(
                        'Manual',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  curve: Curves.easeIn,
                  top: 50,
                  left: trackWidth * racer2Position,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ScaleTransition(
                        scale: Tween<double>(begin: 0.8, end: 1.2)
                            .animate(_controller2),
                        child: Text('🚀', style: TextStyle(fontSize: 30)),
                      ),
                      Text(
                        'Function',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Text(
            message,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: lapsCompleted == targetLaps ? Colors.green : Colors.purple,
              fontFamily: "Fredoka",
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  ElevatedButton(
                    onPressed: lapsCompleted < targetLaps ? runManualStep : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    child: Text(
                      'Do 1 Step',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Steps: $racer1Steps/$targetSteps',
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(
                    onPressed:
                    lapsCompleted < targetLaps ? callRunFunction : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    child: Text(
                      'CALL Function',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Laps: $lapsCompleted/$targetLaps',
                    style: TextStyle(
                      color: Colors.blue.shade900,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Goal: Function wins 3 Laps',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "Fredoka",
            ),
          ),
        ],
      );
    });
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }
}