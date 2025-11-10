class BMICalculator {
  static double calculateBMI(double weight, double height) {
    if (weight <= 0 || height <= 0) {
      throw ArgumentError('Peso e altura devem ser valores positivos');
    }

    final heightInMeters = height / 100;
    
    final bmi = weight / (heightInMeters * heightInMeters);
    
    return bmi;
  }

  static String getCategory(double bmi) {
    if (bmi < 18.5) {
      return 'Abaixo do peso';
    } else if (bmi >= 18.5 && bmi < 25) {
      return 'Normal';
    } else if (bmi >= 25 && bmi < 30) {
      return 'Sobrepeso';
    } else {
      return 'Obesidade';
    }
  }
}

