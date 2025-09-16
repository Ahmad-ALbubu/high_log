import 'package:flutter/material.dart';
import 'package:high_log/GV.dart';

class TextfieldCustom extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextInputType textInputType;
  final Function(String)? onChanged;
  final TextEditingController? controller;

  TextfieldCustom(
    this.labelText,
    this.hintText, {
    this.textInputType = TextInputType.text,
    this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller ?? TextEditingController(),
      onChanged: onChanged,
      keyboardType: textInputType,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: My_color, fontWeight: FontWeight.w500),
        hintText: hintText,
        hintStyle: TextStyle(color: My_color, fontStyle: FontStyle.italic),
        prefixIcon: Icon(Icons.edit, color: Colors.black, size: 20),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: My_color, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red[400]!, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red[400]!, width: 2),
        ),
      ),
      style: TextStyle(
        fontSize: 18,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
      ),
      cursorColor: Colors.blueAccent,
    );
  }
}
