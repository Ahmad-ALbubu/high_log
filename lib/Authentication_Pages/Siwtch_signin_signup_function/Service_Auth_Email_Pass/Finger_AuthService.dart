import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class Finger_AuthService {
  static final LocalAuthentication _localAuth = LocalAuthentication();

  // دالة التحقق من توفر بصمة الإصبع
  static Future<bool> _canCheckBiometrics() async {
    return await _localAuth.canCheckBiometrics;
  }

  // دالة تسجيل الدخول باستخدام بصمة الإصبع
  static Future<void> signInWithFingerprint(BuildContext context) async {
    try {
      bool canCheckBiometrics = await _canCheckBiometrics();
      if (!canCheckBiometrics) {
        _showMessage(
            context, 'This device does not support fingerprint!', false);
        return;
      }

      bool authenticated = await _localAuth.authenticate(
        localizedReason: 'Please authenticate to sign in',
        options: const AuthenticationOptions(biometricOnly: true),
      );

      if (authenticated) {
        _showMessage(
            context, 'Signed in with Fingerprint successfully! ✔', true);
      } else {
        _showMessage(context, 'Authentication failed!', false);
      }
    } catch (e) {
      _showMessage(context, 'Error: $e', false);
    }
  }

  // دالة إنشاء حساب وتسجيل الدخول باستخدام بصمة الإصبع
  static Future<void> signUpAndSignInWithFingerprint(
      BuildContext context) async {
    try {
      bool canCheckBiometrics = await _canCheckBiometrics();
      if (!canCheckBiometrics) {
        _showMessage(
            context, 'This device does not support fingerprint!', false);
        return;
      }

      bool authenticated = await _localAuth.authenticate(
        localizedReason: 'Please authenticate to create and sign in',
        options: const AuthenticationOptions(biometricOnly: true),
      );

      if (authenticated) {
        _showMessage(
            context, 'Account created and signed in with Fingerprint! ✔', true);
      } else {
        _showMessage(context, 'Authentication failed!', false);
      }
    } catch (e) {
      _showMessage(context, 'Error: $e', false);
    }
  }

  // دالة عرض الرسائل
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
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isSuccess ? Colors.green[100] : Colors.red[100],
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
