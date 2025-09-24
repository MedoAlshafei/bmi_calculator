import 'package:bmi_calculator/const/my_colors.dart';
import 'package:bmi_calculator/widgets/my_icon_button.dart';
import 'package:flutter/material.dart';

class BodyCardBuilder extends StatelessWidget {
  const BodyCardBuilder({
    super.key,
    required this.title,
    this.initialValue,
    this.minValue,
    this.maxValue,
    this.onChanged,
  });

  final String title;
  final int? initialValue;
  final int? minValue;
  final int? maxValue;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    return BuilderBodyCard(
      title: title,
      initialValue: initialValue ?? 20,
      minValue: minValue ?? 1,
      maxValue: maxValue ?? 100,
      onChanged: onChanged,
    );
  }
}

class BuilderBodyCard extends StatefulWidget {
  final String title;
  final int initialValue;
  final int minValue;
  final int maxValue;
  final ValueChanged<int>? onChanged;

  const BuilderBodyCard({
    super.key,
    required this.title,
    this.initialValue = 20,
    this.minValue = 1,
    this.maxValue = 100,
    this.onChanged,
  });

  @override
  State<BuilderBodyCard> createState() => _BuilderBodyCardState();
}

class _BuilderBodyCardState extends State<BuilderBodyCard> {
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: cardColor,
      margin: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.grey[400],
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              '$_value',
              style: TextStyle(
                color: Color(0xffCE922A),
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyIconButton(
                  icon: Icons.remove,
                  onTap: () {
                    if (_value > widget.minValue) {
                      setState(() {
                        _value--;
                        if (widget.onChanged != null) widget.onChanged!(_value);
                      });
                    }
                  },
                ),
                const SizedBox(width: 20),
                MyIconButton(
                  icon: Icons.add,
                  onTap: () {
                    if (_value < widget.maxValue) {
                      setState(() {
                        _value++;
                        if (widget.onChanged != null) widget.onChanged!(_value);
                      });
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
