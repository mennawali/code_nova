import 'package:flutter/material.dart';
import '../../app_colors.dart';


// Helper widget for code display
Widget buildCodeLine(String text, int indent) {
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

// Activity 2: Star Collector
class StarCollectorActivity extends StatefulWidget {
  final VoidCallback onComplete;

  const StarCollectorActivity({Key? key, required this.onComplete})
      : super(key: key);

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

    widget.onComplete();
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
              buildCodeLine('for (int i = 0; i < 10; i++) {', 0),
              buildCodeLine('    collectStar();', 1),
              buildCodeLine('    stars = stars + 1;', 1),
              buildCodeLine('}', 0),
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
                      color: index < collectedStars
                          ? Colors.yellow
                          : Colors.grey.shade600,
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
              fontFamily: "Fredoka",
            ),
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: isCollecting ? null : collectStars,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.button,
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            isCollecting ? 'Collecting... ⭐' : 'Start Loop! ▶️',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "Fredoka",
            ),
          ),
        ),
      ],
    );
  }
}

// Activity 3: Balloon Pop
class BalloonPopActivity extends StatefulWidget {
  final VoidCallback onComplete;

  const BalloonPopActivity({Key? key, required this.onComplete})
      : super(key: key);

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

    widget.onComplete();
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
              buildCodeLine('for (int i = 0; i < 8; i++) {', 0),
              buildCodeLine('    popBalloon(i);', 1),
              buildCodeLine('}', 0),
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
              fontFamily: "Fredoka",
            ),
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton(
          onPressed: isPopping ? null : popAllBalloons,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.button,
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            isPopping ? 'Popping... 💥' : 'Pop All! 🎈',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "Fredoka",
            ),
          ),
        ),
      ],
    );
  }
}