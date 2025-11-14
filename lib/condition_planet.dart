import 'package:flutter/material.dart';
import 'dart:math';
import'app_colors.dart';
import 'level3_quiz.dart';

class ConditionPlanet extends StatefulWidget {
  const ConditionPlanet({Key? key}) : super(key: key);

  @override
  State<ConditionPlanet> createState() => _ConditionPlanetState();
}

class _ConditionPlanetState extends State<ConditionPlanet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff1a0033),
              Color(0xff2d004d),
              Color(0xff4d0080),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Color(0xff1a0033),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.5),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🌌 Condition Planet',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Activities
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Activity 1: Magic Door (IF statement)
                    ActivityCard(
                      title: '🚪 Magic Door!',
                      description: 'The door only opens if you have the magic key',
                      child: MagicDoorActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 2: Weather Robot (IF-ELSE)
                    ActivityCard(
                      title: '🤖 Weather Robot!',
                      description: 'Robot changes clothes based on weather',
                      child: WeatherRobotActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 3: Traffic Light (Multiple conditions)
                    ActivityCard(
                      title: '🚦 Traffic Light Game!',
                      description: 'Tell the robot what to do at each light',
                      child: TrafficLightActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 4: Roller Coaster (Number comparison)
                    ActivityCard(
                      title: '🎢 Roller Coaster Gate!',
                      description: 'Check if you\'re tall enough to ride',
                      child: RollerCoasterActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 5: Password Lock (String comparison)
                    ActivityCard(
                      title: '🔐 Secret Password!',
                      description: 'Unlock the treasure with the correct password',
                      child: PasswordLockActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 6: Pet Feeder (Drag condition blocks)
                    ActivityCard(
                      title: '🐱 Smart Pet Feeder!',
                      description: 'Feed the pet when it\'s hungry',
                      child: PetFeederActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Final Message
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Center(
                        child: Container(
                          width:350,
                          height:60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color:AppColors.button,
                          ),
                          child: ElevatedButton(style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.button,


                          ),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Level3Quiz(),));

                              }, child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Quiz Time",
                                  style: TextStyle(
                                    color:AppColors.secondary,
                                    fontSize: 27,
                                    fontFamily: "Fredoka",
                                  ),
                                ),
                              )),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable Activity Card Widget
class ActivityCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;

  const ActivityCard({
    Key? key,
    required this.title,
    required this.description,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.button,
            ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

// Activity 1: Magic Door (Simple IF)
class MagicDoorActivity extends StatefulWidget {
  const MagicDoorActivity({Key? key}) : super(key: key);

  @override
  State<MagicDoorActivity> createState() => _MagicDoorActivityState();
}

class _MagicDoorActivityState extends State<MagicDoorActivity> with SingleTickerProviderStateMixin {
  bool hasKey = false;
  bool doorOpened = false;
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
          child: const Text('Try to Open Door! 🚪', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),

        if (!hasKey && doorOpened == false) ...[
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

// Activity 2: Weather Robot (IF-ELSE)
class WeatherRobotActivity extends StatefulWidget {
  const WeatherRobotActivity({Key? key}) : super(key: key);

  @override
  State<WeatherRobotActivity> createState() => _WeatherRobotActivityState();
}

class _WeatherRobotActivityState extends State<WeatherRobotActivity> {
  String weather = 'sunny';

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
      ],
    );
  }

  Widget _buildWeatherButton(String type, String emoji, Color color) {
    bool isSelected = weather == type;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          weather = type;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.grey.shade300,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: isSelected ? 8 : 2,
      ),
      child: Text(
        emoji,
        style: TextStyle(fontSize: 30),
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

// Activity 3: Traffic Light Game
class TrafficLightActivity extends StatefulWidget {
  const TrafficLightActivity({Key? key}) : super(key: key);

  @override
  State<TrafficLightActivity> createState() => _TrafficLightActivityState();
}

class _TrafficLightActivityState extends State<TrafficLightActivity> {
  String lightColor = 'red';
  String? selectedAction;
  bool isCorrect = false;

  Map<String, String> correctActions = {
    'red': 'Stop',
    'yellow': 'Slow Down',
    'green': 'Go',
  };

  void checkAction() {
    setState(() {
      isCorrect = selectedAction == correctActions[lightColor];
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
              _buildCodeLine('if (light == "red") {', 0),
              _buildCodeLine('    robot.stop();', 1),
              _buildCodeLine('} else if (light == "yellow") {', 0),
              _buildCodeLine('    robot.slowDown();', 1),
              _buildCodeLine('} else if (light == "green") {', 0),
              _buildCodeLine('    robot.go();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Traffic Light
        Container(
          width: 120,
          height: 280,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey, width: 4),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildLight(Colors.red, lightColor == 'red'),
              _buildLight(Colors.yellow, lightColor == 'yellow'),
              _buildLight(Colors.green, lightColor == 'green'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Change Light Button
        Wrap(
          spacing: 8,
          children: [
            _buildLightButton('red', '🔴'),
            _buildLightButton('yellow', '🟡'),
            _buildLightButton('green', '🟢'),
          ],
        ),

        const SizedBox(height: 20),

        // Action Selection
        Text(
          'What should the robot do?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildActionButton('Stop', '🛑'),
            _buildActionButton('Slow Down', '⚠️'),
            _buildActionButton('Go', '✅'),
          ],
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: selectedAction != null ? checkAction : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Check Answer!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),

        if (selectedAction != null) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isCorrect ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCorrect ? Colors.green : Colors.red,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? Colors.green : Colors.red,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  isCorrect ? 'Correct! 🎉' : 'Try Again!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isCorrect ? Colors.green.shade900 : Colors.red.shade900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLight(Color color, bool isActive) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? color : Colors.grey.shade800,
        boxShadow: isActive
            ? [
          BoxShadow(
            color: color.withOpacity(0.8),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ]
            : [],
      ),
    );
  }

  Widget _buildLightButton(String color, String emoji) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          lightColor = color;
          selectedAction = null;
          isCorrect = false;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: lightColor == color ? Colors.purple : Colors.grey.shade300,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(emoji, style: TextStyle(fontSize: 24)),
    );
  }

  Widget _buildActionButton(String action, String emoji) {
    bool isSelected = selectedAction == action;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedAction = action;
          isCorrect = false;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.secondary : Colors.grey.shade300,
        foregroundColor: isSelected ? AppColors.primary : Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: isSelected ? 8 : 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          Text(
            action,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
          fontSize: 13,
          fontFamily: 'Courier',
          color: Colors.greenAccent,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// Activity 4: Roller Coaster (Number Comparison)
class RollerCoasterActivity extends StatefulWidget {
  const RollerCoasterActivity({Key? key}) : super(key: key);

  @override
  State<RollerCoasterActivity> createState() => _RollerCoasterActivityState();
}

class _RollerCoasterActivityState extends State<RollerCoasterActivity> {
  double height = 120;
  final double requiredHeight = 140;
  bool? canRide;

  void checkHeight() {
    setState(() {
      canRide = height >= requiredHeight;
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
          child: const Text('Check Height!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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

// Activity 5: Password Lock (String Comparison)
class PasswordLockActivity extends StatefulWidget {
  const PasswordLockActivity({Key? key}) : super(key: key);

  @override
  State<PasswordLockActivity> createState() => _PasswordLockActivityState();
}

class _PasswordLockActivityState extends State<PasswordLockActivity> {
  final TextEditingController _controller = TextEditingController();
  final String correctPassword = 'SPACE';
  bool? isUnlocked;

  void checkPassword() {
    setState(() {
      isUnlocked = _controller.text.toUpperCase() == correctPassword;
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
              _buildCodeLine('if (password == "SPACE") {', 0),
              _buildCodeLine('    unlockTreasure();', 1),
              _buildCodeLine('} else {', 0),
              _buildCodeLine('    showError();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Treasure Visual
        Container(
          height: 150,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.amber.shade700, Colors.amber.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Center(
            child: Text(
              isUnlocked == true ? '💎✨💰' : '🔒',
              style: TextStyle(fontSize: 80),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Password Input
        Text(
          'Enter Password:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _controller,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
          decoration: InputDecoration(
            hintText: 'Type password here...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.purple, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.purple, width: 3),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          onChanged: (value) {
            setState(() {
              isUnlocked = null;
            });
          },
        ),

        const SizedBox(height: 16),

        // Hint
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
              Icon(Icons.lightbulb, color: Colors.blue),
              const SizedBox(width: 8),
              Text(
                'Hint: Where do astronauts go? 🚀',
                style: TextStyle(
                  color: Colors.blue.shade900,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: checkPassword,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Unlock Treasure! 🔓', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),

        if (isUnlocked != null) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isUnlocked! ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUnlocked! ? Colors.green : Colors.red,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isUnlocked! ? Icons.check_circle : Icons.cancel,
                  color: isUnlocked! ? Colors.green : Colors.red,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  isUnlocked! ? 'Treasure Unlocked! 🎉' : 'Wrong Password! Try Again!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isUnlocked! ? Colors.green.shade900 : Colors.red.shade900,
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

// Activity 6: Pet Feeder (Interactive Condition)
class PetFeederActivity extends StatefulWidget {
  const PetFeederActivity({Key? key}) : super(key: key);

  @override
  State<PetFeederActivity> createState() => _PetFeederActivityState();
}

class _PetFeederActivityState extends State<PetFeederActivity> {
  bool isHungry = true;
  bool isFed = false;

  void feedPet() {
    setState(() {
      if (isHungry) {
        isFed = true;
      }
    });
  }

  void toggleHunger() {
    setState(() {
      isHungry = !isHungry;
      isFed = false;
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
              _buildCodeLine('if (pet.isHungry == true) {', 0),
              _buildCodeLine('    feedPet();', 1),
              _buildCodeLine('} else {', 0),
              _buildCodeLine('    pet.isHappy();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Pet Display
        AnimatedContainer(
          duration: Duration(milliseconds: 500),
          height: 200,
          decoration: BoxDecoration(
            color: isFed ? Colors.green.shade100 : (isHungry ? Colors.orange.shade100 : Colors.blue.shade100),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isFed ? '😺' : (isHungry ? '😿' : '😸'),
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
                    isFed ? 'Full & Happy!' : (isHungry ? 'Hungry!' : 'Not Hungry'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Hunger Status
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'isHungry = ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Courier',
                color: AppColors.primary,
              ),
            ),
            Switch(
              value: isHungry,
              onChanged: (value) {
                toggleHunger();
              },
              activeColor: Colors.orange,
            ),
            Text(
              isHungry ? 'true 🍽️' : 'false',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isHungry ? Colors.orange : Colors.green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: feedPet,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Feed Pet! 🍖', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),

        if (!isHungry && !isFed) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Pet is not hungry right now!',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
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