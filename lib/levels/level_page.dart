import 'package:code_nova/stories/level_story_screen.dart';
import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../firebase/user_orogress_service.dart';
import '../firebase/user_progress_model.dart';
import 'level_card.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({Key? key}) : super(key: key);

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage> {
  final UserProgressService _progressService = UserProgressService();

  // بيانات الـ Levels
  final List<Map<String, dynamic>> levelsData = [
    {'title': 'Sequence Planet'},
    {'title': 'Variable Planet'},
    {'title': 'Condition Planet'},
    {'title': 'Loop Planet'},
    {'title': 'Function Planet'},
    {'title': 'Stack Planet'},
    {'title': 'Queue Planet'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios,
                        color: AppColors.secondary),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Levels',
                    style: TextStyle(
                      fontFamily: "Fredoka",
                      fontSize: 37,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.settings,
                        color: AppColors.secondary),
                    onPressed: () {
                      // TODO: فتح صفحة الإعدادات
                    },
                  ),
                ],
              ),
            ),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Tap a planet to start your next\ncoding mission',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Fredoka",
                  fontSize: 19,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            SizedBox(height: 20),

            // Levels List - الآن ديناميكية من Firebase
            Expanded(
              child: StreamBuilder<UserProgress?>(
                stream: _progressService.watchUserProgress(),
                builder: (context, snapshot) {
                  // Loading State
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.secondary,
                      ),
                    );
                  }

                  // Error State
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error loading progress',
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    );
                  }

                  // No Data (مستخدم جديد) - إنشاء Progress تلقائي
                  final progress = snapshot.data;
                  if (progress == null) {
                    return FutureBuilder(
                      future: _progressService.getUserProgress(),
                      builder: (context, futureSnapshot) {
                        if (futureSnapshot.connectionState == ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: AppColors.secondary,
                            ),
                          );
                        }

                        if (futureSnapshot.data == null) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.error_outline,
                                    color: AppColors.secondary, size: 50),
                                SizedBox(height: 10),
                                Text(
                                  'Error creating progress',
                                  style: TextStyle(
                                    color: AppColors.secondary,
                                    fontFamily: "Fredoka",
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return SizedBox.shrink();
                      },
                    );
                  }

                  // عرض الـ Levels
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: levelsData.length,
                    itemBuilder: (context, index) {
                      final levelData = levelsData[index];

                      // تحديد حالة الـ Level
                      bool isCompleted = progress.isLevelCompleted(index);
                      bool isUnlocked = index <= progress.currentLevel;

                      // ⭐ تحديد الصورة حسب الحالة
                      String levelImage = isCompleted
                          ? 'assets/images/planet1.png'  // Level مُجتاز
                          : 'assets/images/planet2.png'; // Level مش مُجتاز

                      return LevelCard(
                        img: levelImage,  // ⭐ الصورة الديناميكية
                        levelNumber: index + 1,
                        title: levelData['title'] ?? 'Level ${index + 1}',
                        isUnlocked: isUnlocked,
                        isCompleted: isCompleted,
                        onTap: () {
                          if (isUnlocked) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LevelStoryScreen(
                                  levelIndex: index,
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}