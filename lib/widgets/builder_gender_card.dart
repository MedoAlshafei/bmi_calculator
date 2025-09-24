import 'package:flutter/material.dart';

class BuilderGenderCard extends StatelessWidget {
  const BuilderGenderCard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.genderBuilder,
  });

  final double screenWidth;
  final double screenHeight;
  final WidgetBuilder genderBuilder;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      // padding: EdgeInsets.all(16),
      width: screenWidth * 1,
      // decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
      child: genderBuilder(context),
    );
  }
}
