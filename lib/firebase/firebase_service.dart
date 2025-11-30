import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service مركزي لكل عمليات Firebase
class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// الحصول على المستخدم الحالي
  User? get currentUser => _auth.currentUser;

  /// هل المستخدم مسجل دخول؟
  bool get isLoggedIn => currentUser != null;

  // ==================== Authentication ====================

  /// تسجيل مستخدم جديد
  Future<AuthResult> registerUser({
    required String username,
    required String age,
    required String password,
  }) async {
    try {
      // التحقق من طول Username
      if (username.trim().length < 3) {
        return AuthResult.error('Username must be at least 3 characters');
      }

      // التحقق من طول Password
      if (password.trim().length < 6) {
        return AuthResult.error('Password must be at least 6 characters');
      }

      // التحقق من توفر Username
      final usernameCheck = await _firestore
          .collection('usernames')
          .doc(username.trim().toLowerCase())
          .get();

      if (usernameCheck.exists) {
        return AuthResult.error('This username is already taken');
      }

      // إنشاء حساب Firebase
      final credential = await _auth.createUserWithEmailAndPassword(
        email: '${username.trim().toLowerCase()}@codenova.app',
        password: password.trim(),
      );

      final uid = credential.user!.uid;

      // حفظ Username في collection منفصلة
      await _firestore
          .collection('usernames')
          .doc(username.trim().toLowerCase())
          .set({
        'uid': uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // حفظ بيانات المستخدم
      await _firestore.collection('users').doc(uid).set({
        'username': username.trim().toLowerCase(),
        'age': age.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      // إنشاء Progress مبدئي
      await _firestore.collection('user_progress').doc(uid).set({
        'currentLevel': 0,
        'completedLevels': [],
        'quizScores': {},
        'lastPlayedAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      return AuthResult.success('Registration successful!', uid);
    } on FirebaseAuthException catch (e) {
      return AuthResult.error(_getAuthErrorMessage(e));
    } catch (e) {
      return AuthResult.error('An unexpected error occurred');
    }
  }

  /// تسجيل الدخول
  Future<AuthResult> loginUser({
    required String username,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: '${username.trim().toLowerCase()}@codenova.app',
        password: password.trim(),
      );

      return AuthResult.success('Login successful!', credential.user!.uid);
    } on FirebaseAuthException catch (e) {
      return AuthResult.error(_getAuthErrorMessage(e));
    } catch (e) {
      return AuthResult.error('An unexpected error occurred');
    }
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ==================== User Data ====================

  /// الحصول على بيانات المستخدم
  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final uid = currentUser?.uid;
      if (uid == null) return null;

      final doc = await _firestore.collection('users').doc(uid).get();
      return doc.data();
    } catch (e) {
      print('❌ Error getting user data: $e');
      return null;
    }
  }

  /// Stream لمراقبة بيانات المستخدم
  Stream<Map<String, dynamic>?> watchUserData() {
    final uid = currentUser?.uid;
    if (uid == null) return Stream.value(null);

    return _firestore
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((snapshot) => snapshot.data());
  }

  // ==================== Helper Methods ====================

  /// تحويل أخطاء Firebase إلى رسائل مفهومة
  String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Username not found';
      case 'wrong-password':
        return 'Wrong password. Try again!';
      case 'invalid-email':
        return 'Invalid username';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'email-already-in-use':
        return 'This username is already taken';
      case 'weak-password':
        return 'The password is too weak';
      case 'invalid-credential':
        return 'Invalid username or password';
      default:
        return e.message ?? 'An error occurred';
    }
  }
}

// ==================== Result Class ====================

/// نتيجة عملية Authentication
class AuthResult {
  final bool isSuccess;
  final String message;
  final String? userId;

  AuthResult._({
    required this.isSuccess,
    required this.message,
    this.userId,
  });

  factory AuthResult.success(String message, String userId) {
    return AuthResult._(
      isSuccess: true,
      message: message,
      userId: userId,
    );
  }

  factory AuthResult.error(String message) {
    return AuthResult._(
      isSuccess: false,
      message: message,
    );
  }
}