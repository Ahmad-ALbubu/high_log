import 'package:flutter/material.dart';
import 'package:high_log/GV.dart';

// ignore: must_be_immutable
class ButtonCustom extends StatelessWidget {
  ButtonCustom(
    this.labelText,
    this.onTap,
    this.width,
  );
  void Function()? onTap; // دالة اختيارية يتم تمريرها
  String? labelText;
  double? width;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 80,
      child: ElevatedButton(
        onPressed: onTap, // تمرير الدالة مباشرة إلى onPressed
        style: ElevatedButton.styleFrom(
          backgroundColor: My_color,
          //padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        child: Text(
          labelText!,
          style: const TextStyle(fontSize: 18, color: Colors.black),
        ),
      ),
    );
  }
}
