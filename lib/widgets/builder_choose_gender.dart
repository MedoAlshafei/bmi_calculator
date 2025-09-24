import 'package:flutter/material.dart';

class BuilderChooseGender extends StatelessWidget {
  const BuilderChooseGender({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.gender,
    required this.iconPath,
    required this.textColor,
    required this.onTap,
    required this.color,
  });

  final double screenWidth;
  final double screenHeight;
  final String gender;
  final String iconPath;
  final Color textColor;
  final Color color;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: color,
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // SizedBox(width: screenWidth * 0.1),
            Text(
              gender,
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                // color: Color(color),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image(
                  image: AssetImage(iconPath),
                  height: screenHeight * 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
