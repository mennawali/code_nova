// ===== FILE 3: PetFeederActivity =====
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class PetFeederActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const PetFeederActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<PetFeederActivity> createState() => _PetFeederActivityState();
}

class _PetFeederActivityState extends State<PetFeederActivity> {
  bool isHungry = true;
  bool isFed = false;
  bool activityCompleted = false;

  void feedPet() {
    setState(() {
      if (isHungry) {
        isFed = true;
        if (!activityCompleted) {
          activityCompleted = true;
          widget.onComplete(true);
        }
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
                      fontFamily: 'Fredoka',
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
                fontFamily: 'Fredoka',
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
          child: Text(
            'Feed Pet! 🍖',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Fredoka',
            ),
          ),
        ),

        if (!isHungry && !activityCompleted) ...[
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
                const Text('😺', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Text(
                  '✨ Pet is happy and full!',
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