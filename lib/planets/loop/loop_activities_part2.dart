import 'package:flutter/material.dart';
import '../../app_colors.dart';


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

// Activity 4: Cookie Baker (WHILE loop)
class CookieBakerActivity extends StatefulWidget {
  final VoidCallback onComplete;

  const CookieBakerActivity({Key? key, required this.onComplete})
      : super(key: key);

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
              buildCodeLine('while (flour > 0) {', 0),
              buildCodeLine('    bakeCookie();', 1),
              buildCodeLine('    flour = flour - 1;', 1),
              buildCodeLine('    cookies = cookies + 1;', 1),
              buildCodeLine('}', 0),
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
                        fontFamily: "Fredoka",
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
                        fontFamily: "Fredoka",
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
              color: AppColors.right.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.right, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: AppColors.right, size: 32),
                const SizedBox(width: 12),
                Text(
                  'All cookies baked! 🎉',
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
          const SizedBox(height: 16),
        ],

        ElevatedButton(
          onPressed: (isBaking || flour == 0) ? null : bakeCookies,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.button,
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            isBaking ? 'Baking... 🔥' : 'Start Baking! 🍪',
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

// Activity 5: Plant Garden (Growing loop - Nested loops)
class PlantGardenActivity extends StatefulWidget {
  final VoidCallback onComplete;

  const PlantGardenActivity({Key? key, required this.onComplete})
      : super(key: key);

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
      await Future.delayed(Duration(milliseconds: 300));
      setState(() {
        plants[i] = 0;
      });

      // Grow each plant through stages
      for (int stage = 1; stage <= 3; stage++) {
        await Future.delayed(Duration(milliseconds: 300));
        setState(() {
          plants[i] = stage;
        });
      }
    }

    setState(() {
      isGrowing = false;
    });

    widget.onComplete();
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
              buildCodeLine('for (int i = 0; i < 6; i++) {', 0),
              buildCodeLine('    plantSeed(i);', 1),
              buildCodeLine('    for (int stage = 1; stage <= 3; stage++) {', 1),
              buildCodeLine('        growPlant(i, stage);', 2),
              buildCodeLine('    }', 1),
              buildCodeLine('}', 0),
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
                fontFamily: "Fredoka",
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
                  fontFamily: "Fredoka",
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🌰 → 🌱 → 🌿 → 🌸', style: TextStyle(fontSize: 20)),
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
              color: AppColors.right.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.right, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: AppColors.right, size: 32),
                const SizedBox(width: 12),
                Text(
                  'Beautiful Garden! 🎉',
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
          const SizedBox(height: 16),
        ],

        ElevatedButton(
          onPressed: isGrowing ? null : growGarden,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.button,
            foregroundColor: AppColors.secondary,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            isGrowing ? 'Growing... 🌱' : 'Grow Garden! 🌸',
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