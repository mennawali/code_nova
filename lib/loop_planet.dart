import 'package:flutter/material.dart';
import 'dart:math';
import 'app_colors.dart';
import 'level4_quiz.dart';
// import 'level4_quiz.dart'; // Uncomment when quiz is ready

class LoopPlanet extends StatefulWidget {
  const LoopPlanet({Key? key}) : super(key: key);

  @override
  State<LoopPlanet> createState() => _LoopPlanetState();
}

class _LoopPlanetState extends State<LoopPlanet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff0a001a),
              Color(0xff1a0033),
              Color(0xff330066),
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
                  color: Color(0xff0a001a),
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
                      '🔄 Loop Planet',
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
                    // Activity 1: Dance Robot (Simple FOR loop)
                    ActivityCard(
                      title: '💃 Dancing Robot!',
                      description: 'Make the robot dance 5 times',
                      child: DanceRobotActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 2: Star Collector (Counting loop)
                    ActivityCard(
                      title: '⭐ Star Collector!',
                      description: 'Collect stars one by one',
                      child: StarCollectorActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 3: Balloon Pop (FOR loop with action)
                    ActivityCard(
                      title: '🎈 Balloon Pop Party!',
                      description: 'Pop all the balloons',
                      child: BalloonPopActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 4: Cookie Baker (WHILE loop)
                    ActivityCard(
                      title: '🍪 Cookie Baker!',
                      description: 'Bake cookies while ingredients last',
                      child: CookieBakerActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 5: Firework Show (Nested loops)
                    ActivityCard(
                      title: '🎆 Firework Show!',
                      description: 'Launch fireworks in patterns',
                      child: FireworkActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Activity 6: Plant Garden (Growing loop)
                    ActivityCard(
                      title: '🌱 Magic Garden!',
                      description: 'Grow flowers in your garden',
                      child: PlantGardenActivity(),
                    ),

                    const SizedBox(height: 16),

                    // Final Message
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Center(
                        child: Container(
                          width: 350,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.button,
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.button,
                            ),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Level4Quiz()));
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Quiz Time",
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 27,
                                  fontFamily: "Fredoka",
                                ),
                              ),
                            ),
                          ),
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

// Activity 1: Dance Robot (Simple FOR loop)
class DanceRobotActivity extends StatefulWidget {
  const DanceRobotActivity({Key? key}) : super(key: key);

  @override
  State<DanceRobotActivity> createState() => _DanceRobotActivityState();
}

class _DanceRobotActivityState extends State<DanceRobotActivity> with TickerProviderStateMixin {
  int danceCount = 0;
  bool isAnimating = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
  }

  void startDancing() async {
    if (isAnimating) return;

    setState(() {
      isAnimating = true;
      danceCount = 0;
    });

    for (int i = 0; i < 5; i++) {
      await _controller.forward();
      await _controller.reverse();
      setState(() {
        danceCount = i + 1;
      });
      await Future.delayed(Duration(milliseconds: 200));
    }

    setState(() {
      isAnimating = false;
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
              _buildCodeLine('for (int i = 0; i < 5; i++) {', 0),
              _buildCodeLine('    robot.dance();', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Robot Animation
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Center(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _animation.value * 0.3,
                  child: Transform.scale(
                    scale: 1 + (_animation.value * 0.2),
                    child: Text(
                      '🤖',
                      style: TextStyle(fontSize: 80),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Dance Counter
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.purple.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Dances: ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              Text(
                '$danceCount / 5',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(width: 8),
              ...List.generate(
                5,
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    index < danceCount ? '💃' : '⭕',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: isAnimating ? null : startDancing,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            isAnimating ? 'Dancing... 💃' : 'Start Dance Loop! 🎵',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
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

// Activity 2: Star Collector
class StarCollectorActivity extends StatefulWidget {
  const StarCollectorActivity({Key? key}) : super(key: key);

  @override
  State<StarCollectorActivity> createState() => _StarCollectorActivityState();
}

class _StarCollectorActivityState extends State<StarCollectorActivity> {
  int collectedStars = 0;
  int totalStars = 10;
  bool isCollecting = false;

  void collectStars() async {
    if (isCollecting) return;

    setState(() {
      isCollecting = true;
      collectedStars = 0;
    });

    for (int i = 0; i < totalStars; i++) {
      await Future.delayed(Duration(milliseconds: 300));
      setState(() {
        collectedStars = i + 1;
      });
    }

    setState(() {
      isCollecting = false;
    });
  }

  void reset() {
    setState(() {
      collectedStars = 0;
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
              _buildCodeLine('for (int i = 0; i < 10; i++) {', 0),
              _buildCodeLine('    collectStar();', 1),
              _buildCodeLine('    stars = stars + 1;', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Stars Display
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo.shade900, Colors.purple.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Center(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(
                totalStars,
                    (index) => AnimatedScale(
                  scale: index < collectedStars ? 1.0 : 0.5,
                  duration: Duration(milliseconds: 300),
                  child: Text(
                    index < collectedStars ? '⭐' : '☆',
                    style: TextStyle(
                      fontSize: 30,
                      color: index < collectedStars ? Colors.yellow : Colors.grey.shade600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Counter
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.yellow.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber, width: 2),
          ),
          child: Text(
            'Stars Collected: $collectedStars / $totalStars',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade900,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isCollecting ? null : collectStars,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                isCollecting ? 'Collecting...' : 'Start Loop! ▶️',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: isCollecting ? null : reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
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

// Activity 3: Balloon Pop
class BalloonPopActivity extends StatefulWidget {
  const BalloonPopActivity({Key? key}) : super(key: key);

  @override
  State<BalloonPopActivity> createState() => _BalloonPopActivityState();
}

class _BalloonPopActivityState extends State<BalloonPopActivity> {
  List<bool> balloons = List.generate(8, (index) => true);
  bool isPopping = false;

  void popAllBalloons() async {
    if (isPopping) return;

    setState(() {
      isPopping = true;
      balloons = List.generate(8, (index) => true);
    });

    for (int i = 0; i < balloons.length; i++) {
      await Future.delayed(Duration(milliseconds: 400));
      setState(() {
        balloons[i] = false;
      });
    }

    setState(() {
      isPopping = false;
    });
  }

  void reset() {
    setState(() {
      balloons = List.generate(8, (index) => true);
    });
  }

  @override
  Widget build(BuildContext context) {
    int poppedCount = balloons.where((b) => !b).length;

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
              _buildCodeLine('for (int i = 0; i < 8; i++) {', 0),
              _buildCodeLine('    popBalloon(i);', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Balloons Display
        Container(
          height: 220,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade100, Colors.pink.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: balloons.length,
            itemBuilder: (context, index) {
              return AnimatedScale(
                scale: balloons[index] ? 1.0 : 0.0,
                duration: Duration(milliseconds: 300),
                child: Text(
                  balloons[index] ? '🎈' : '💥',
                  style: TextStyle(fontSize: 40),
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        // Counter
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.pink.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.pink, width: 2),
          ),
          child: Text(
            'Popped: $poppedCount / ${balloons.length}',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.pink.shade900,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isPopping ? null : popAllBalloons,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                isPopping ? 'Popping... 💥' : 'Pop All! 🎈',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: isPopping ? null : reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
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

// Activity 4: Cookie Baker (WHILE loop)
class CookieBakerActivity extends StatefulWidget {
  const CookieBakerActivity({Key? key}) : super(key: key);

  @override
  State<CookieBakerActivity> createState() => _CookieBakerActivityState();
}

class _CookieBakerActivityState extends State<CookieBakerActivity> {
  int flour = 10;
  int cookies = 0;
  bool isBaking = false;

  void bakeCookies() async {
    if (isBaking || flour == 0) return;

    setState(() {
      isBaking = true;
    });

    while (flour > 0) {
      await Future.delayed(Duration(milliseconds: 500));
      setState(() {
        flour--;
        cookies++;
      });
    }

    setState(() {
      isBaking = false;
    });
  }

  void reset() {
    setState(() {
      flour = 10;
      cookies = 0;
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
              _buildCodeLine('while (flour > 0) {', 0),
              _buildCodeLine('    bakeCookie();', 1),
              _buildCodeLine('    flour = flour - 1;', 1),
              _buildCodeLine('    cookies = cookies + 1;', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Baking Display
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.brown.shade100, Colors.orange.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Flour
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🌾', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.brown, width: 2),
                    ),
                    child: Text(
                      'Flour: $flour',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade900,
                      ),
                    ),
                  ),
                ],
              ),
              // Arrow
              Text(
                isBaking ? '⏩' : '➡️',
                style: TextStyle(fontSize: 40),
              ),
              // Cookies
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🍪', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.brown, width: 2),
                    ),
                    child: Text(
                      'Cookies: $cookies',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        if (flour == 0 && !isBaking) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 32),
                const SizedBox(width: 12),
                Text(
                  'All cookies baked! Loop ended! 🎉',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: (isBaking || flour == 0) ? null : bakeCookies,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                isBaking ? 'Baking... 🔥' : 'Start Baking! 🍪',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: isBaking ? null : reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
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

// Activity 5: Firework Show (Nested loops)
class FireworkActivity extends StatefulWidget {
  const FireworkActivity({Key? key}) : super(key: key);

  @override
  State<FireworkActivity> createState() => _FireworkActivityState();
}

class _FireworkActivityState extends State<FireworkActivity> {
  List<List<bool>> fireworks = [];
  bool isLaunching = false;
  int currentRound = 0;
  int totalRounds = 3;
  int fireworksPerRound = 4;

  @override
  void initState() {
    super.initState();
    reset();
  }

  void launchFireworks() async {
    if (isLaunching) return;

    setState(() {
      isLaunching = true;
      currentRound = 0;
      fireworks = List.generate(totalRounds, (_) => List.filled(fireworksPerRound, false));
    });

    for (int round = 0; round < totalRounds; round++) {
      setState(() {
        currentRound = round + 1;
      });

      for (int i = 0; i < fireworksPerRound; i++) {
        await Future.delayed(Duration(milliseconds: 300));
        setState(() {
          fireworks[round][i] = true;
        });
      }

      await Future.delayed(Duration(milliseconds: 500));
    }

    setState(() {
      isLaunching = false;
    });
  }

  void reset() {
    setState(() {
      fireworks = List.generate(totalRounds, (_) => List.filled(fireworksPerRound, false));
      currentRound = 0;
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
              _buildCodeLine('for (int round = 0; round < 3; round++) {', 0),
              _buildCodeLine('    for (int i = 0; i < 4; i++) {', 1),
              _buildCodeLine('        launchFirework();', 2),
              _buildCodeLine('    }', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Fireworks Display
        Container(
          height: 250,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo.shade900, Colors.black87],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              totalRounds,
                  (round) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: round < currentRound ? Colors.white24 : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Round ${round + 1}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ...List.generate(
                    fireworksPerRound,
                        (i) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: AnimatedScale(
                        scale: fireworks[round][i] ? 1.2 : 0.3,
                        duration: Duration(milliseconds: 300),
                        child: Text(
                          fireworks[round][i] ? '🎆' : '⭕',
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        if (isLaunching) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange, width: 2),
            ),
            child: Text(
              'Launching Round $currentRound...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade900,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isLaunching ? null : launchFireworks,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Launch Show! 🎆',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: isLaunching ? null : reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCodeLine(String text, int indent) {
    return Padding(
      padding: EdgeInsets.only(left: indent * 16.0, top: 2, bottom: 2),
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

// Activity 6: Plant Garden (Growing loop)
class PlantGardenActivity extends StatefulWidget {
  const PlantGardenActivity({Key? key}) : super(key: key);

  @override
  State<PlantGardenActivity> createState() => _PlantGardenActivityState();
}

class _PlantGardenActivityState extends State<PlantGardenActivity> {
  List<int> plants = []; // 0 = seed, 1 = sprout, 2 = growing, 3 = flower
  bool isGrowing = false;
  int totalPlants = 6;

  void growGarden() async {
    if (isGrowing) return;

    setState(() {
      isGrowing = true;
      plants = List.filled(totalPlants, 0);
    });

    for (int i = 0; i < totalPlants; i++) {
      // Plant each seed
      await Future.delayed(Duration(milliseconds: 400));
      setState(() {
        plants[i] = 0;
      });

      // Grow each plant through stages
      for (int stage = 1; stage <= 3; stage++) {
        await Future.delayed(Duration(milliseconds: 400));
        setState(() {
          plants[i] = stage;
        });
      }
    }

    setState(() {
      isGrowing = false;
    });
  }

  void reset() {
    setState(() {
      plants = [];
    });
  }

  String getPlantEmoji(int stage) {
    switch (stage) {
      case 0:
        return '🌰';
      case 1:
        return '🌱';
      case 2:
        return '🌿';
      case 3:
        return '🌸';
      default:
        return '⭕';
    }
  }

  @override
  Widget build(BuildContext context) {
    int fullGrownCount = plants.where((p) => p == 3).length;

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
              _buildCodeLine('for (int i = 0; i < 6; i++) {', 0),
              _buildCodeLine('    plantSeed(i);', 1),
              _buildCodeLine('    for (int stage = 1; stage <= 3; stage++) {', 1),
              _buildCodeLine('        growPlant(i, stage);', 2),
              _buildCodeLine('    }', 1),
              _buildCodeLine('}', 0),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Garden Display
        Container(
          height: 220,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade100, Colors.lightGreen.shade50],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.purple, width: 3),
          ),
          child: plants.isEmpty
              ? Center(
            child: Text(
              'Empty Garden 🏡',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
          )
              : GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: plants.length,
            itemBuilder: (context, index) {
              return AnimatedScale(
                scale: plants[index] > 0 ? 1.0 : 0.5,
                duration: Duration(milliseconds: 300),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.brown.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      getPlantEmoji(plants[index]),
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        // Progress
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green, width: 2),
          ),
          child: Column(
            children: [
              Text(
                'Fully Grown: $fullGrownCount / $totalPlants',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade900,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🌰 → 🌱 → 🌿 → 🌸',
                      style: TextStyle(fontSize: 20)),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        if (fullGrownCount == totalPlants && plants.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 32),
                const SizedBox(width: 12),
                Text(
                  'Beautiful Garden Complete! 🎉',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isGrowing ? null : growGarden,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                isGrowing ? 'Growing... 🌱' : 'Grow Garden! 🌸',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: isGrowing ? null : reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(
                'Reset 🔄',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCodeLine(String text, int indent) {
    return Padding(
      padding: EdgeInsets.only(left: indent * 16.0, top: 2, bottom: 2),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontFamily: 'Courier',
          color: Colors.greenAccent,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}