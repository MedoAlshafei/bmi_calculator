import 'package:bmi_calculator/const/my_colors.dart';
import 'package:bmi_calculator/const/my_text.dart';
import 'package:flutter_unit_ruler/flutter_unit_ruler.dart';
import 'package:flutter/material.dart';

class BuilderHeightSelector extends StatefulWidget {
  const BuilderHeightSelector({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    this.initialHeight,
    this.onHeightChanged,
  });

  final double screenHeight;
  final double screenWidth;
  final double? initialHeight;
  final ValueChanged<double>? onHeightChanged;

  @override
  State<BuilderHeightSelector> createState() => _BuilderHeightSelectorState();
}

class _BuilderHeightSelectorState extends State<BuilderHeightSelector> {
  double _height = 170;
  late final ScaleController _scaleController;

  @override
  void initState() {
    _height = widget.initialHeight ?? _height;
    _scaleController = ScaleController(value: _height);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: cardColor,
      margin: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: widget.screenHeight * 0.02,
          horizontal: widget.screenWidth * 0.1,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              height,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              '${_height.toInt()} cm',
              style: const TextStyle(
                color: Color(0xffCE922A),
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 80,
              width: double.infinity,
              child: UnitRuler(
                height: 40,
                width: widget.screenWidth,
                controller: _scaleController,
                scrollDirection: Axis.horizontal,
                scalePadding: const EdgeInsets.only(
                  left: 150,
                  right: 150,
                  top: 10,
                ),
                scaleUnit: UnitType.length.centimeter,
                scaleIntervalTextPosition: 80,
                onValueChanged: (value) {
                  setState(() {
                    _height = value.toDouble();
                    if (widget.onHeightChanged != null) {
                      widget.onHeightChanged!(_height);
                    }
                  });
                },
                backgroundColor: Colors.transparent,
                scaleAlignment: Alignment.bottomCenter,
                scaleIntervalText: (index, value) => value.toInt().toString(),
                scaleIntervalTextStyle: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                scaleMarker: Container(
                  height: 80,
                  width: 4,
                  color: const Color(0xffCE922A),
                ),
                scaleMarkerPositionTop: 40,
                scaleMarkerPositionLeft: 150,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
