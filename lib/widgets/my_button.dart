import 'package:bmi_calculator/const/my_colors.dart';
import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.size,
  });
  final void Function()? onPressed;
  final String text;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final Size sizeOf = MediaQuery.sizeOf(context);
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 8,
        visualDensity: VisualDensity.compact,
        fixedSize: sizeOf.width < 400
            ? Size(sizeOf.width * 0.9, 60)
            : Size(350, 60),
        backgroundColor: myGreen,
        padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: size ?? 24,
        ),
      ),
    );
  }
}
