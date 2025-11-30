import 'package:cloud_firestore/cloud_firestore.dart';

/// Model لحفظ تقدم المستخدم في اللعبة
class UserProgress {
  final String userId;
  final int currentLevel;           // Level الحالي (0-6)
  final List<int> completedLevels;  // Levels اللي خلصها
  final Map<int, int> quizScores;   // نتيجة كل Quiz (levelIndex: score)
  final DateTime lastPlayedAt;      // آخر مرة لعب
  final DateTime createdAt;         // تاريخ إنشاء الحساب

  UserProgress({
    required this.userId,
    required this.currentLevel,
    required this.completedLevels,
    required this.quizScores,
    required this.lastPlayedAt,
    required this.createdAt,
  });

  /// تحويل من Firestore Document إلى Object
  factory UserProgress.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return UserProgress(
      userId: doc.id,
      currentLevel: data['currentLevel'] ?? 0,
      completedLevels: List<int>.from(data['completedLevels'] ?? []),
      quizScores: Map<int, int>.from(
        (data['quizScores'] as Map<dynamic, dynamic>?)?.map(
              (key, value) => MapEntry(int.parse(key.toString()), value as int),
        ) ?? {},
      ),
      lastPlayedAt: (data['lastPlayedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// تحويل من Object إلى Firestore Map
  Map<String, dynamic> toFirestore() {
    return {
      'currentLevel': currentLevel,
      'completedLevels': completedLevels,
      'quizScores': quizScores.map((key, value) => MapEntry(key.toString(), value)),
      'lastPlayedAt': FieldValue.serverTimestamp(),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  /// إنشاء Progress جديد لمستخدم جديد
  factory UserProgress.initial(String userId) {
    return UserProgress(
      userId: userId,
      currentLevel: 0,
      completedLevels: [],
      quizScores: {},
      lastPlayedAt: DateTime.now(),
      createdAt: DateTime.now(),
    );
  }

  /// نسخة جديدة مع تعديلات
  UserProgress copyWith({
    int? currentLevel,
    List<int>? completedLevels,
    Map<int, int>? quizScores,
    DateTime? lastPlayedAt,
  }) {
    return UserProgress(
      userId: userId,
      currentLevel: currentLevel ?? this.currentLevel,
      completedLevels: completedLevels ?? this.completedLevels,
      quizScores: quizScores ?? this.quizScores,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      createdAt: createdAt,
    );
  }

  /// هل المستخدم خلص Level معين؟
  bool isLevelCompleted(int levelIndex) {
    return completedLevels.contains(levelIndex);
  }

  /// نتيجة Quiz لـ Level معين
  int? getQuizScore(int levelIndex) {
    return quizScores[levelIndex];
  }

  /// نسبة الإنجاز الكلية (%)
  double get overallProgress {
    return (completedLevels.length / 7) * 100; // 7 levels
  }
}