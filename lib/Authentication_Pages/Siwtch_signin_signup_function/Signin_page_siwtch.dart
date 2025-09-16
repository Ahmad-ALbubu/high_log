import 'package:flutter/material.dart';
import 'package:high_log/Authentication_Pages/Siwtch_signin_signup_function/Service_Auth_Email_Pass/Service_Auth_Email_Pass.dart';
import 'package:high_log/Authentication_Pages/Siwtch_signin_signup_function/Service_Auth_Email_Pass/google_auth_service.dart';
import 'package:high_log/Authentication_Pages/Siwtch_signin_signup_function/Service_Auth_Email_Pass/Finger_AuthService.dart';
import 'package:high_log/Custom_Widgets/Button_custom.dart';
import 'package:high_log/Custom_Widgets/Container_facebook_custom.dart';
import 'package:high_log/Custom_Widgets/Textfield_custom.dart';
import 'package:high_log/GV.dart';

class SignInPage extends StatefulWidget {
  const SignInPage();

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthService authService = AuthService();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    authService.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    authService.signIn(
      emailController.text.trim(),
      passwordController.text.trim(),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const ValueKey('SignIn'),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0, left: 16),
            child: Text(
              "Sign In",
              style: TextStyle(
                fontSize: 42,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextfieldCustom(
              "Email",
              "Enter your Email",
              textInputType: TextInputType.emailAddress,
              controller: emailController,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextfieldCustom(
              "Password",
              "Enter your Password",
              textInputType: TextInputType.visiblePassword,
              controller: passwordController,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 8.0),
            child: Text(
              "Forget the password?",
              style: TextStyle(
                fontSize: 12,
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ButtonCustom("Sign in", _handleSignIn, 350),
          const SizedBox(height: 10),
          Center(
            child: Text(
              "Or Sign in with",
              style: TextStyle(fontSize: 18, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ContainerFacebookCustom(
                Icon(Icons.g_mobiledata),
                "Google",
                iconColor: Colors.red,
                onTap: () async {
                  await GoogleAuthService.signInWithGoogle(context);
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: SizedBox(
                width: 72,
                height: 72,
                child: GestureDetector(
                  onTap: () =>
                      Finger_AuthService.signInWithFingerprint(context),
                  child: Icon(Icons.fingerprint, color: My_color, size: 64),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
