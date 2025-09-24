// Model class to store BMI calculation data
class BmiModel {
  String? gender;
  double height;
  int weight;
  int age;

  BmiModel({this.gender, this.height = 170, this.weight = 70, this.age = 25});

  // Method to calculate BMI
  double calculateBmi() {
    // BMI = weight(kg) / (height(m))²
    double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  // Get BMI status
  String getBmiStatus() {
    double bmi = calculateBmi();
    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return 'Normal';
    } else if (bmi >= 25 && bmi < 29.9) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  // Helper method to get BMI interpretation
  String getBmiInterpretation() {
    double bmi = calculateBmi();
    if (bmi < 18.5) {
      return 'You are underweight. Consider gaining some weight through a healthy diet.';
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return 'You have a normal body weight. Good job!';
    } else if (bmi >= 25 && bmi < 29.9) {
      return 'You are overweight. Consider losing some weight through diet and exercise.';
    } else {
      return 'You are obese. Please consult with a healthcare provider about weight management.';
    }
  }

  // Copy with method to create a new instance with some updated values
  BmiModel copyWith({String? gender, double? height, int? weight, int? age}) {
    return BmiModel(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}
