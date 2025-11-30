import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'user_progress_model.dart';

/// Service لإدارة تقدم المستخدم في اللعبة
class UserProgressService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// الحصول على User ID الحالي
  String? get _currentUserId => _auth.currentUser?.uid;

  // ==================== GET Progress ====================

  /// الحصول على Progress المستخدم (Future)
  Future<UserProgress?> getUserProgress() async {
    try {
      final userId = _currentUserId;
      if (userId == null) return null;

      final doc = await _firestore
          .collection('user_progress')
          .doc(userId)
          .get();

      if (!doc.exists) {
        // ⭐ إنشاء Progress جديد تلقائيًا
        print('📝 Creating new progress for user: $userId');
        final newProgress = UserProgress.initial(userId);
        await _firestore
            .collection('user_progress')
            .doc(userId)
            .set(newProgress.toFirestore());
        return newProgress;
      }

      return UserProgress.fromFirestore(doc);
    } catch (e) {
      print('❌ Error getting user progress: $e');
      return null;
    }
  }

  /// Stream للاستماع لتحديثات Progress
  Stream<UserProgress?> watchUserProgress() {
    final userId = _currentUserId;
    if (userId == null) return Stream.value(null);

    return _firestore
        .collection('user_progress')
        .doc(userId)
        .snapshots()
        .asyncMap((snapshot) async {
      // ⭐ إذا مفيش Progress، اعمله وارجعه
      if (!snapshot.exists) {
        print('📝 Auto-creating progress in stream for: $userId');
        final newProgress = UserProgress.initial(userId);
        await _firestore
            .collection('user_progress')
            .doc(userId)
            .set(newProgress.toFirestore());
        return newProgress;
      }
      return UserProgress.fromFirestore(snapshot);
    });
  }

  // ==================== UPDATE Progress ====================

  /// حفظ نتيجة Quiz
  Future<bool> saveQuizScore(int levelIndex, int score) async {
    try {
      final userId = _currentUserId;
      if (userId == null) return false;

      // ⭐ تأكد من وجود Progress قبل الـ Update
      await _ensureProgressExists();

      await _firestore.collection('user_progress').doc(userId).update({
        'quizScores.$levelIndex': score,
        'lastPlayedAt': FieldValue.serverTimestamp(),
      });

      print('✅ Quiz score saved: Level $levelIndex = $score');
      return true;
    } catch (e) {
      print('❌ Error saving quiz score: $e');
      return false;
    }
  }

  /// إتمام Level معين
  Future<bool> completeLevel(int levelIndex) async {
    try {
      final userId = _currentUserId;
      if (userId == null) return false;

      // ⭐ تأكد من وجود Progress
      await _ensureProgressExists();

      final progress = await getUserProgress();
      if (progress == null) return false;

      // تأكد إن الـ Level مش مكرر في completedLevels
      if (!progress.completedLevels.contains(levelIndex)) {
        await _firestore.collection('user_progress').doc(userId).update({
          'completedLevels': FieldValue.arrayUnion([levelIndex]),
          'currentLevel': levelIndex + 1, // الانتقال للـ Level الجديد
          'lastPlayedAt': FieldValue.serverTimestamp(),
        });

        print('✅ Level $levelIndex completed!');
      }

      return true;
    } catch (e) {
      print('❌ Error completing level: $e');
      return false;
    }
  }

  /// تحديث الـ Current Level
  Future<bool> updateCurrentLevel(int newLevel) async {
    try {
      final userId = _currentUserId;
      if (userId == null) return false;

      await _ensureProgressExists();

      await _firestore.collection('user_progress').doc(userId).update({
        'currentLevel': newLevel,
        'lastPlayedAt': FieldValue.serverTimestamp(),
      });

      print('✅ Current level updated to: $newLevel');
      return true;
    } catch (e) {
      print('❌ Error updating current level: $e');
      return false;
    }
  }

  // ==================== Helper Methods ====================

  /// ⭐ التأكد من وجود Progress قبل أي Update
  Future<void> _ensureProgressExists() async {
    final userId = _currentUserId;
    if (userId == null) return;

    final doc = await _firestore
        .collection('user_progress')
        .doc(userId)
        .get();

    if (!doc.exists) {
      print('📝 Creating missing progress for: $userId');
      final newProgress = UserProgress.initial(userId);
      await _firestore
          .collection('user_progress')
          .doc(userId)
          .set(newProgress.toFirestore());
    }
  }

  // ==================== RESET Progress ====================

  /// إعادة تعيين Progress (للـ Testing أو Reset)
  Future<bool> resetProgress() async {
    try {
      final userId = _currentUserId;
      if (userId == null) return false;

      final newProgress = UserProgress.initial(userId);
      await _firestore
          .collection('user_progress')
          .doc(userId)
          .set(newProgress.toFirestore());

      print('✅ Progress reset successfully');
      return true;
    } catch (e) {
      print('❌ Error resetting progress: $e');
      return false;
    }
  }

  // ==================== STATS & INFO ====================

  /// الحصول على إحصائيات سريعة
  Future<Map<String, dynamic>> getProgressStats() async {
    try {
      final progress = await getUserProgress();
      if (progress == null) {
        return {
          'totalLevels': 7,
          'completedLevels': 0,
          'currentLevel': 0,
          'overallProgress': 0.0,
          'totalQuizScore': 0,
        };
      }

      int totalQuizScore = 0;
      progress.quizScores.forEach((key, value) {
        totalQuizScore += value;
      });

      return {
        'totalLevels': 7,
        'completedLevels': progress.completedLevels.length,
        'currentLevel': progress.currentLevel,
        'overallProgress': progress.overallProgress,
        'totalQuizScore': totalQuizScore,
      };
    } catch (e) {
      print('❌ Error getting stats: $e');
      return {};
    }
  }

  /// هل الـ Level مفتوح (unlocked)؟
  Future<bool> isLevelUnlocked(int levelIndex) async {
    try {
      final progress = await getUserProgress();
      if (progress == null) return levelIndex == 0; // أول Level دايمًا مفتوح

      return levelIndex <= progress.currentLevel ||
          progress.completedLevels.contains(levelIndex);
    } catch (e) {
      print('❌ Error checking level unlock: $e');
      return false;
    }
  }
}