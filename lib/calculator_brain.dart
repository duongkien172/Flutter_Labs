import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height; // cm
  final int weight; // kg

  double _bmi = 0;

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Thừa cân';
    } else if (_bmi > 18.5) {
      return 'Bình thường';
    } else {
      return 'Thiếu cân';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return 'Cân nặng của bạn cao hơn mức bình thường. Hãy thử tập thể dục nhiều hơn.';
    } else if (_bmi > 18.5) {
      return 'Cân nặng của bạn bình thường. Làm tốt lắm!';
    } else {
      return 'Cân nặng của bạn thấp hơn mức bình thường. Hãy ăn uống đủ chất hơn.';
    }
  }
}