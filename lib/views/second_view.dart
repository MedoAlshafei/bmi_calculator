import 'package:bmi_calculator/const/my_text.dart';
import 'package:bmi_calculator/widgets/result_card.dart';
import 'package:bmi_calculator/widgets/title_bar.dart';
import 'package:bmi_calculator/widgets/body_card_builder.dart';
import 'package:bmi_calculator/widgets/builder_height_selector.dart';
import 'package:bmi_calculator/widgets/my_button.dart';
import 'package:flutter/material.dart';

import '../const/my_colors.dart';
import '../models/bmi_model.dart';

class SecondView extends StatefulWidget {
  const SecondView({super.key, this.initialModel});

  final BmiModel? initialModel;

  @override
  State<SecondView> createState() => _SecondViewState();
}

class _SecondViewState extends State<SecondView> {
  late BmiModel _bmiModel;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    _bmiModel = widget.initialModel ?? BmiModel();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.heightOf(context);
    final double screenWidth = MediaQuery.widthOf(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(right: 40.0),
          child: TitleBar(),
        ),
        leading: BackButton(color: myGreen),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: screenHeight * 0.05),
                _builderPleaseModifyTheValues(),
                SizedBox(height: screenHeight * 0.05),
                _builderWeightAndage(),
                SizedBox(height: screenHeight * 0.05),
                BuilderHeightSelector(
                  screenHeight: screenHeight,
                  screenWidth: screenWidth,
                  initialHeight: _bmiModel.height,
                  onHeightChanged: (h) {
                    setState(() {
                      _bmiModel = _bmiModel.copyWith(height: h);
                    });
                  },
                ),
                SizedBox(height: screenHeight * 0.09),
                MyButton(
                  onPressed: () {
                    setState(() {
                      _showResult = true;
                    });
                  },
                  text: calculate,
                ),
                SizedBox(height: screenHeight * 0.05),
              ],
            ),
            if (_showResult)
              Positioned(
                bottom: 250,
                left: 0,
                right: 0,
                child: ResultCard(bmiModel: _bmiModel),
              ),
          ],
        ),
      ),
    );
  }

  Widget _builderWeightAndage() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        BodyCardBuilder(
          title: weightKg,
          initialValue: _bmiModel.weight,
          minValue: 1,
          maxValue: 300,
          onChanged: (value) {
            setState(() {
              _bmiModel = _bmiModel.copyWith(weight: value);
            });
          },
        ),
        BodyCardBuilder(
          title: age,
          initialValue: _bmiModel.age,
          minValue: 1,
          maxValue: 120,
          onChanged: (value) {
            setState(() {
              _bmiModel = _bmiModel.copyWith(age: value);
            });
          },
        ),
      ],
    );
  }

  Widget _builderPleaseModifyTheValues() {
    return Center(
      child: Text(
        pleaseModifyTheValues,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }
}
