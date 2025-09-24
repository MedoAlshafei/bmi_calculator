import 'package:bmi_calculator/const/my_colors.dart';
import 'package:bmi_calculator/const/my_text.dart';
import 'package:bmi_calculator/views/second_view.dart';
import 'package:bmi_calculator/models/bmi_model.dart';
import 'package:bmi_calculator/widgets/title_bar.dart';
import 'package:bmi_calculator/widgets/builder_choose_gender.dart';
import 'package:bmi_calculator/widgets/builder_gender_card.dart';
import 'package:bmi_calculator/widgets/my_button.dart';
import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  String? selectedGender;
  final BmiModel _bmiModel = BmiModel();

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.heightOf(context);
    final double screenWidth = MediaQuery.widthOf(context);

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: true,
        title: TitleBar(),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: screenHeight * 0.02),
            Align(
              alignment: Alignment.center,
              child: Text(
                pleaseChooseYourGender,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Column(
              children: [
                BuilderGenderCard(
                  screenWidth: screenWidth,
                  screenHeight: screenHeight,
                  genderBuilder: (context) {
                    return BuilderChooseGender(
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      onTap: () {
                        setState(() {
                          selectedGender = male;
                          _bmiModel.gender = male;
                        });
                      },
                      gender: male,
                      iconPath: maleIconPath,
                      textColor: myGreen,
                      color: selectedGender == male
                          ? genderMaleColorCardSelected
                          : genderMaleColorCard,
                    );
                  },
                ),
                BuilderGenderCard(
                  screenHeight: screenWidth,
                  screenWidth: screenHeight,
                  genderBuilder: (context) {
                    return BuilderChooseGender(
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      onTap: () {
                        setState(() {
                          selectedGender = female;
                          _bmiModel.gender = female;
                        });
                      },
                      gender: female,
                      iconPath: femaleIconPath,
                      textColor: myYellow,
                      color: selectedGender == female
                          ? genderFemaleColorCardSelected
                          : genderFemaleColorCard,
                    );
                  },
                ),
                SizedBox(height: screenHeight * 0.09),
                MyButton(
                  text: continueText,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SecondView(initialModel: _bmiModel),
                      ),
                    );
                  },
                ),
                SizedBox(height: screenHeight * 0.03),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
