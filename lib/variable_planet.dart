import 'package:flutter/material.dart';

import'app_colors.dart';
import 'leve2_quiz.dart';

class VariablePlanet extends StatefulWidget {
  const VariablePlanet({Key? key}) : super(key: key);

  @override
  State<VariablePlanet> createState() => _VariablePlanetState();
}

class _VariablePlanetState extends State<VariablePlanet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primary.withOpacity(0.8),
              AppColors.container_sequence,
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
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🪐 VariablePlanet',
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
                    // Activity 1: Robot Info (Drag & Drop) - name, age, color
                    ActivityCard(
                      title: '🤖 Meet Robo!',
                      description: 'Drag the correct values to the robot variables',
                      child: RobotInfoActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 2: Greeting (Type Input)
                    ActivityCard(
                      title: '👋 Say Hello!',
                      description: 'Type your name to create a greeting variable',
                      child: GreetingActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 3: Temperature Controller (Drag & Drop + Visual Change)
                    ActivityCard(
                      title: '🌡️ Weather Controller!',
                      description: 'Drag temperature values and watch the weather change',
                      child: TemperatureActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 4: Counter (Button Click)
                    ActivityCard(
                      title: '🎈 Balloon Counter!',
                      description: 'Pop balloons and watch the counter variable increase',
                      child: BalloonCounterActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 5: Baking Recipe (Drag & Drop Numbers)
                    ActivityCard(
                      title: '🎂 Bake a Cake!',
                      description: 'Drag the correct ingredient amounts',
                      child: BakingActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 6: Robot Mood (Drag & Drop States)
                    ActivityCard(
                      title: '😊 Robot Mood!',
                      description: 'Change the robot\'s mood and size variables',
                      child: RobotMoodActivity(),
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
                                Navigator.push(context, MaterialPageRoute(builder: (context) => Level2Quiz(),));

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
            color: Colors.black.withOpacity(0.2),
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

// Activity 1: Robot Info (name, age, color) - Classic Drag & Drop
class RobotInfoActivity extends StatefulWidget {
  const RobotInfoActivity({Key? key}) : super(key: key);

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
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Variable Boxes
        _buildVariableBox('name', name, '👤', (data) => setState(() => name = data)),
        const SizedBox(height: 12),
        _buildVariableBox('age', age, '🎂', (data) => setState(() => age = data)),
        const SizedBox(height: 12),
        _buildVariableBox('color', color, '🎨', (data) => setState(() => color = data)),

        const SizedBox(height: 20),

        // Draggable Values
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
              color: isCorrect ? Colors.green : AppColors.button,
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
                  fontFamily: 'Courier',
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
                    ),
                  ),
                ),
              ),
              if (isCorrect)
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(Icons.check_circle, color: Colors.green, size: 28),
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
            style: TextStyle(color: AppColors.sequence, fontSize: 16),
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
            ),
          ),
        ),
      ),
    );
  }
}

// Activity 2: Greeting (Input)
class GreetingActivity extends StatefulWidget {
  const GreetingActivity({Key? key}) : super(key: key);

  @override
  State<GreetingActivity> createState() => _GreetingActivityState();
}

class _GreetingActivityState extends State<GreetingActivity> {
  final TextEditingController _nameController = TextEditingController();
  String greeting = '';

  void sayHello() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        greeting = 'Hello, ${_nameController.text}!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.secondary, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'name = ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontFamily: 'Courier',
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Type here',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                      onSubmitted: (_) => sayHello(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: sayHello,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Say Hello! 👋', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        if (greeting.isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.story,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.secondary, width: 2),
            ),
            child: Row(
              children: [
                const Text('🤖', style: TextStyle(fontSize: 40)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'greeting = "$greeting"',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                          fontFamily: 'Courier',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        greeting,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// Activity 3: Temperature (Drag & Drop with Visual Change)
class TemperatureActivity extends StatefulWidget {
  const TemperatureActivity({Key? key}) : super(key: key);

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
        // Weather Display - DragTarget here!
        DragTarget<int>(
          onAccept: (data) {
            setState(() => temperature = data);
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
                        fontFamily: 'Courier',
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      weatherText,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 20),

        // Temperature Values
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Activity 4: Balloon Counter (Button)
class BalloonCounterActivity extends StatefulWidget {
  const BalloonCounterActivity({Key? key}) : super(key: key);

  @override
  State<BalloonCounterActivity> createState() => _BalloonCounterActivityState();
}

class _BalloonCounterActivityState extends State<BalloonCounterActivity> {
  int balloons = 0;

  void popBalloon() {
    setState(() => balloons++);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.secondary, width: 2),
          ),
          child: Column(
            children: [
              Text(
                'balloons = $balloons',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Courier',
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '🎈' * (balloons > 10 ? 10 : balloons),
                style: const TextStyle(fontSize: 28),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: popBalloon,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Pop Balloon! 🎈', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

// Activity 5: Baking (Drag & Drop Numbers)
class BakingActivity extends StatefulWidget {
  const BakingActivity({Key? key}) : super(key: key);

  @override
  State<BakingActivity> createState() => _BakingActivityState();
}

class _BakingActivityState extends State<BakingActivity> {
  int? sugar;
  int? eggs;
  int? flour;

  bool get isCorrect => sugar == 2 && eggs == 3 && flour == 4;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Recipe Requirements Box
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

        // Variable Boxes
        _buildIngredientBox('sugar', sugar, '🧂', 2, (val) => setState(() => sugar = val)),
        const SizedBox(height: 12),
        _buildIngredientBox('eggs', eggs, '🥚', 3, (val) => setState(() => eggs = val)),
        const SizedBox(height: 12),
        _buildIngredientBox('flour', flour, '🌾', 4, (val) => setState(() => flour = val)),

        const SizedBox(height: 20),

        // Numbers to Drag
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
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.button,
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
              color: isCorrect ? Colors.green : AppColors.button,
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
                  fontFamily: 'Courier',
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
                    ),
                  ),
                ),
              ),
              if (isCorrect)
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(Icons.check_circle, color: Colors.green, size: 28),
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
                  color: Colors.black.withOpacity(0.3),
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
              style: TextStyle(color: AppColors.sequence, fontSize: 24),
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Activity 6: Robot Mood (Drag & Drop States)
class RobotMoodActivity extends StatefulWidget {
  const RobotMoodActivity({Key? key}) : super(key: key);

  @override
  State<RobotMoodActivity> createState() => _RobotMoodActivityState();
}

class _RobotMoodActivityState extends State<RobotMoodActivity> {
  String? mood;
  String? size;

  String get robotEmoji {
    if (mood == null && size == null) return '🤖';

    String base = '🤖';
    if (mood == 'happy') base = '😊';
    if (mood == 'sad') base = '😢';
    if (mood == 'excited') base = '🤩';

    return base;
  }

  double get robotSize {
    if (size == 'small') return 40.0;
    if (size == 'medium') return 60.0;
    if (size == 'large') return 80.0;
    return 60.0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Robot Display with DragTargets
        Row(
          children: [
            Expanded(
              child: DragTarget<String>(
                onWillAcceptWithDetails: (details) =>
                details.data == 'happy' || details.data == 'sad' || details.data == 'excited',
                onAcceptWithDetails: (details) {
                  setState(() => mood = details.data);
                },
                builder: (context, candidateData, rejectedData) {
                  return Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: AppColors.story,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: candidateData.isNotEmpty ? Colors.purple : AppColors.secondary,
                        width: candidateData.isNotEmpty ? 4 : 3,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            robotEmoji,
                            style: TextStyle(fontSize: robotSize),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'mood = "${mood ?? '___'}"',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Courier',
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            'size = "${size ?? '___'}"',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Courier',
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 8),
            DragTarget<String>(
              onWillAcceptWithDetails: (details) =>
              details.data == 'small' || details.data == 'medium' || details.data == 'large',
              onAcceptWithDetails: (details) {
                setState(() => size = details.data);
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  width: 50,
                  height: 180,
                  decoration: BoxDecoration(
                    color: AppColors.story,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: candidateData.isNotEmpty ? Colors.orange : AppColors.secondary,
                      width: candidateData.isNotEmpty ? 4 : 3,
                    ),
                  ),
                  child: const Center(
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Text('📏', style: TextStyle(fontSize: 30)),
                    ),
                  ),
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Mood Options
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose Mood 👇',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildMoodDraggable('happy', '😊', mood == 'happy'),
                  _buildMoodDraggable('sad', '😢', mood == 'sad'),
                  _buildMoodDraggable('excited', '🤩', mood == 'excited'),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Size Options
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose Size 👇',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildSizeDraggable('small', size == 'small'),
                  _buildSizeDraggable('medium', size == 'medium'),
                  _buildSizeDraggable('large', size == 'large'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMoodDraggable(String moodValue, String emoji, bool isUsed) {
    return Opacity(
      opacity: isUsed ? 0.5 : 1.0,
      child: Draggable<String>(
        data: moodValue,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  moodValue,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  moodValue,
                  style: TextStyle(
                    color: AppColors.sequence,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                moodValue,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSizeDraggable(String sizeValue, bool isUsed) {
    return Opacity(
      opacity: isUsed ? 0.5 : 1.0,
      child: Draggable<String>(
        data: sizeValue,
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
            child: Text(
              sizeValue,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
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
            child: Text(
              sizeValue,
              style: TextStyle(
                color: AppColors.sequence,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            sizeValue,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}