import 'package:bmi_calculator/const/my_colors.dart';
import 'package:bmi_calculator/const/my_text.dart';
import 'package:bmi_calculator/models/bmi_model.dart';
import 'package:bmi_calculator/widgets/my_button.dart';
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.bmiModel});
  final BmiModel bmiModel;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.heightOf(context);
    // final width = MediaQuery.widthOf(context);

    return Card(
      elevation: 4,
      color: myLightGreen,
      margin: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              yourBmiIs,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            _resultBmi(),
            _resultBmiStatus(),
            SizedBox(height: height * 0.02),
            Divider(color: Colors.grey[400]),
            SizedBox(height: height * 0.02),
            _bodyDetails(),
            SizedBox(height: height * 0.02),
            _bodyHealthy(height),
            SizedBox(height: height * 0.02),
            MyButton(
              onPressed: () {
                Navigator.pop(context);
              },
              text: close,
              size: 32,
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultBmi() {
    return Text(
      bmiModel.calculateBmi().toString().substring(0, 4),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: myDarkGreen,
      ),
    );
  }

  Widget _resultBmiStatus() {
    return Text(
      bmiModel.getBmiStatus(),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    );
  }

  Widget _bodyDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _builderDetails(bmiModel.weight.toString(), weight),
          _builderDetails(bmiModel.height.toString(), height),
          _builderDetails(bmiModel.age.toString(), age),
          _builderDetails(bmiModel.gender.toString(), gender),
        ],
      ),
    );
  }

  Column _builderDetails(data, text) {
    return Column(
      children: [
        Text(
          data,
          style: TextStyle(
            color: myDarkGreen,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _bodyHealthy(height) {
    return Column(
      children: [
        Text(
          healthyWeightForTheHeight,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: height * 0.02),
        Text(
          "53.5 kg - 72.3 kg",
          style: TextStyle(
            color: myGreen,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
