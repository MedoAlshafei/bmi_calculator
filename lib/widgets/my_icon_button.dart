import 'package:flutter/material.dart';

class MyIconButton extends StatelessWidget {
  const MyIconButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onTap,
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xff9D6F1F),
        shadowColor: Colors.black54,
        shape: CircleBorder(),
        // padding: EdgeInsets.all(8),
        elevation: 5,
      ),
      icon: Icon(icon, size: 40),
    );
  }
}
