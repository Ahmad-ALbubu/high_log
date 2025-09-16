import 'package:flutter/material.dart';
import 'package:high_log/Authentication_Pages/Siwtch_signin_signup_function/Signin_page_siwtch.dart';
import 'package:high_log/Authentication_Pages/Siwtch_signin_signup_function/Signup_page_siwtch.dart';
import 'package:high_log/Custom_Widgets/Signin_Signup_two_buttons.dart';
import 'package:high_log/GV.dart';

class AuthPage extends StatefulWidget {
  const AuthPage();

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isSignIn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: My_backgroundColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            //****************************************** */
            //Ahmad-ALbubu
            //ahmadalbubu@gmail.com
            //0788297222
            //****************************************** */
            Signin_Signup_two_buttons(
              isSignIn: isSignIn,
              onTabSelected: (value) {
                setState(() {
                  isSignIn = value;
                });
              },
            ),

            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: isSignIn ? SignInPage() : const SignUpPage(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
