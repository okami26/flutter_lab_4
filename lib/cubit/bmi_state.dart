abstract class BmiState {
  const BmiState();
}

class BmiInitial extends BmiState {
  const BmiInitial();
}

class BmiValidationError extends BmiState {
  final String message;
  const BmiValidationError(this.message);
}

class BmiCalculated extends BmiState {
  final double weight;
  final double height;
  final double bmi;
  final String category;
  
  const BmiCalculated({
    required this.weight,
    required this.height,
    required this.bmi,
    required this.category,
  });
}
