// auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// نموذج المستخدم
class User {
  final String email;
  final String password;

  User({required this.email, required this.password});

  @override
  String toString() => 'User(email: $email, password: $password)';
}

// خدمة المصادقة
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // تنظيف الموارد (يمكن استخدامها لإغلاق الاتصال إذا لزم الأمر)
  void dispose() {
    // ملاحظة: هنا يمكن إضافة تنظيف إذا كان هناك موارد مفتوحة (مثل الاشتراكات)
    print('AuthService disposed');
  }

  // إنشاء حساب وتسجيل الدخول تلقائيًا
  Future<bool> signUpAndSignIn(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        _showMessage(context, 'Please fill all fields!', false);
        return false;
      }
      if (password.length < 6) {
        _showMessage(context, 'Password must be at least 6 characters!', false);
        return false;
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _showMessage(context, 'Invalid email format!', false);
        return false;
      }

      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user == null) {
        _showMessage(context, 'Account creation failed!', false);
        return false;
      }

      await _auth.signInWithEmailAndPassword(email: email, password: password);
      _showMessage(
        context,
        'Account created and signed in successfully! ✔',
        true,
      );
      return true;
    } catch (e) {
      String errorMessage = _getErrorMessage(e);
      _showMessage(context, errorMessage, false);
      return false;
    }
  }

  // تسجيل الدخول
  Future<bool> signIn(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        _showMessage(context, 'Please fill all fields!', false);
        return false;
      }
      if (password.length < 6) {
        _showMessage(context, 'Password must be at least 6 characters!', false);
        return false;
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _showMessage(context, 'Invalid email format!', false);
        return false;
      }

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {
        _showMessage(context, 'Signed in successfully! ✔', true);
        return true;
      }
      return false;
    } catch (e) {
      String errorMessage = _getErrorMessage(e);
      _showMessage(context, errorMessage, false);
      return false;
    }
  }

  // تسجيل الخروج
  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
      _showMessage(context, 'Signed out successfully! ✔', true);
    } catch (e) {
      _showMessage(context, 'Sign out failed: ${e.toString()}', false);
    }
  }

  // الحصول على المستخدم الحالي
  User? getCurrentUser() {
    return _auth.currentUser != null
        ? User(email: _auth.currentUser!.email ?? '', password: '')
        : null;
  }

  // دالة مساعدة لعرض الرسائل
  void _showMessage(BuildContext context, String message, bool isSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.cancel,
              color: isSuccess ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 10),
            Expanded(
                child: Text(
              message,
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            )),
          ],
        ),
        backgroundColor: isSuccess ? Colors.green[100] : Colors.red[100],
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // دالة لتحويل أخطاء Firebase إلى رسائل واضحة
  String _getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'email-already-in-use':
          return 'Email already exists!';
        case 'weak-password':
          return 'Password must be at least 6 characters!';
        case 'invalid-email':
          return 'Invalid email format!';
        case 'wrong-password':
          return 'Incorrect password!';
        case 'user-not-found':
          return 'No account found with this email!';
        case 'too-many-requests':
          return 'Too many attempts, try again later!';
        default:
          return 'An error occurred: ${error.message}';
      }
    }
    return 'An unexpected error occurred!';
  }

  // دالة بسيطة للتعامل مع التسجيل
  Future<void> handleSignUp(
    String email,
    String password,
    BuildContext context,
  ) async {
    await signUpAndSignIn(email, password, context);
  }
}
