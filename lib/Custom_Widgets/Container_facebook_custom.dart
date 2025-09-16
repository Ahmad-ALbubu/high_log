import 'package:flutter/material.dart';

class ContainerFacebookCustom extends StatelessWidget {
  final Widget icon;
  final String text;
  final Color iconColor;
  final VoidCallback? onTap;

  ContainerFacebookCustom(this.icon, this.text,
      {this.iconColor = Colors.blue, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300,
        height: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 5)
          ],
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconTheme(
                    data: IconThemeData(color: iconColor, size: 42),
                    child: icon),
                Text(text,
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
