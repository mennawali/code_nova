import 'package:flutter/material.dart';
import '../app_colors.dart';

class LevelCard extends StatelessWidget {
  final int levelNumber;
  final String title;
  final bool isUnlocked;
  final bool isCompleted;
  final VoidCallback onTap;
  final String img;

  const LevelCard({
    Key? key,
    required this.levelNumber,
    required this.title,
    required this.img,
    required this.isUnlocked,
    required this.isCompleted,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: isUnlocked ? onTap : null,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 130,
          width: 320,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xff615E6A),
            borderRadius: BorderRadius.circular(20),
            // إضافة shadow خفيف (اختياري)
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Planet Icon
              Opacity(
                opacity: isUnlocked ? 1.0 : 0.5, // تعتيم الصورة لو مقفول
                child: Image.asset(
                  img,
                  width: 90,
                  height: 90,
                ),
              ),
              SizedBox(width: 20),

              // Level Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Level $levelNumber',
                      style: TextStyle(
                        fontFamily: "Fredoka",
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: "Fredoka",
                        fontSize: 16,
                        color: AppColors.primary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),

              // Status Icon (على اليمين)
              if (isCompleted)
                Icon(Icons.star, color: Colors.amber, size: 35)
              else if (!isUnlocked)
                Icon(Icons.lock, color: Colors.grey, size: 35)
              else
                Icon(Icons.play_circle_outline,
                    color: AppColors.secondary, size: 35),
            ],
          ),
        ),
      ),
    );
  }
}