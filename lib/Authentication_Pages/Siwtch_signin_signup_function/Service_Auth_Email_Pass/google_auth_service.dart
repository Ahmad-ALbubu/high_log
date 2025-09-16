import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';

class GoogleAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  // دالة إنشاء حساب وتسجيل الدخول الفوري
  static Future<void> signUpAndSignIn(
      String email, String password, BuildContext context) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        _showMessage(context, 'Please fill all fields!', false);
        return;
      }
      if (password.length < 6) {
        _showMessage(context, 'Password must be at least 6 characters!', false);
        return;
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _showMessage(context, 'Invalid email format!', false);
        return;
      }

      // إنشاء الحساب
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user == null) {
        // ignore: use_build_context_synchronously
        _showMessage(context, 'Account creation failed!', false);
        return;
      }

      // تسجيل الدخول الفوري
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      // ignore: use_build_context_synchronously
      _showMessage(
          context, 'Account created and signed in successfully! ✔', true);
    } catch (e) {
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Sign-up failed: $e', false);
    }
  }

  // دالة تسجيل الدخول باستخدام بريد وكلمة مرور
  static Future<void> signIn(
      String email, String password, BuildContext context) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        _showMessage(context, 'Please fill all fields!', false);
        return;
      }
      if (password.length < 6) {
        _showMessage(context, 'Password must be at least 6 characters!', false);
        return;
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _showMessage(context, 'Invalid email format!', false);
        return;
      }

      await _auth.signInWithEmailAndPassword(email: email, password: password);
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Signed in successfully! ✔', true);
    } catch (e) {
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Sign-in failed: $e', false);
    }
  }

  // دالة تسجيل الدخول باستخدام Google
  static Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      if (userCredential.user != null) {
        // ignore: use_build_context_synchronously
        _showMessage(context, 'Signed in with Google successfully! ✔', true);
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Google Sign-In failed: $e', false);
    }
  }

  // دالة تسجيل الخروج
  static Future<void> signOut(BuildContext context) async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Signed out successfully! ✔', true);
    } catch (e) {
      // ignore: use_build_context_synchronously
      _showMessage(context, 'Sign-out failed: $e', false);
    }
  }

  // دالة عرض الرسائل بأسلوب جديد
  static void _showMessage(
      BuildContext context, String message, bool isSuccess) {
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
              ),
            ),
          ],
        ),
        backgroundColor: isSuccess ? Colors.green[100] : Colors.red[100],
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
