// ===== FILE 2: PasswordLockActivity =====
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class PasswordLockActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const PasswordLockActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<PasswordLockActivity> createState() => _PasswordLockActivityState();
}

class _PasswordLockActivityState extends State<PasswordLockActivity> {
  final TextEditingController _controller = TextEditingController();
  final String correctPassword = 'SPACE';
  bool? isUnlocked;
  bool activityCompleted = false;

  void checkPassword() {
    setState(() {
      isUnlocked = _controller.text.toUpperCase() == correctPassword;
      if (isUnlocked == true && !activityCompleted) {
        activityCompleted = true;
        widget.onComplete(true);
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
              activityCompleted ? '💎✨💰' : '🔒',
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
            fontFamily: 'Fredoka',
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
            fontFamily: 'Fredoka',
          ),
          decoration: InputDecoration(
            hintText: 'Type password here...',
            hintStyle: TextStyle(fontFamily: 'Fredoka'),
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
                  fontFamily: 'Fredoka',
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
          child: Text(
            'Unlock Treasure! 🔓',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Fredoka',
            ),
          ),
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
                    fontFamily: 'Fredoka',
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