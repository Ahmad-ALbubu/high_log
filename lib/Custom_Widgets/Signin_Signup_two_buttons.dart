import 'package:flutter/material.dart';

// ignore: camel_case_types
class Signin_Signup_two_buttons extends StatelessWidget {
  final bool isSignIn;
  final Function(bool) onTabSelected;

  const Signin_Signup_two_buttons({
    required this.isSignIn,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildTab(
            title: 'Sign In',
            isActive: isSignIn,
            onTap: () => onTabSelected(true),
          ),
          _buildTab(
            title: 'Sign Up',
            isActive: !isSignIn,
            onTap: () => onTabSelected(false),
          ),
        ],
      ),
    );
  }

  Expanded _buildTab({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isActive ? Colors.green[400] : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
