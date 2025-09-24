import 'package:bmi_calculator/const/my_colors.dart';
import 'package:bmi_calculator/const/my_text.dart';
import 'package:flutter/material.dart';

class TitleBar extends StatelessWidget {
  const TitleBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          bmi,
          style: TextStyle(color: myYellow, fontWeight: FontWeight.w600),
        ),
        Text(
          calculator,
          style: TextStyle(color: myGreen, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
