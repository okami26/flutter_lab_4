import 'package:flutter_bloc/flutter_bloc.dart';
import 'bmi_state.dart';

class BmiCubit extends Cubit<BmiState> {
  BmiCubit() : super(const BmiInitial());

  
  void calculateBmi({
    required String weightText,
    required String heightText,
    required bool isAgreed,
  }) {
    
    if (!isAgreed) {
      emit(const BmiValidationError('Пожалуйста, согласитесь с условиями.'));
      return;
    }

    
    if (weightText.isEmpty) {
      emit(const BmiValidationError('Пожалуйста введите свой вес'));
      return;
    }
    
    final weight = double.tryParse(weightText);
    if (weight == null) {
      emit(const BmiValidationError('Вес должен быть числом'));
      return;
    }
    
    if (weight <= 0) {
      emit(const BmiValidationError('Вес должен быть больше 0'));
      return;
    }

    
    if (heightText.isEmpty) {
      emit(const BmiValidationError('Пожалуйста введите свой рост'));
      return;
    }
    
    final height = double.tryParse(heightText);
    if (height == null) {
      emit(const BmiValidationError('Рост должен быть числом'));
      return;
    }
    
    if (height <= 0) {
      emit(const BmiValidationError('Рост должен быть больше 0'));
      return;
    }

    
    final bmi = weight / ((height / 100) * (height / 100));
    final category = _getCategory(bmi);
    
    emit(BmiCalculated(
      weight: weight,
      height: height,
      bmi: bmi,
      category: category,
    ));
  }

  
  String _getCategory(double bmi) {
    if (bmi < 16) {
      return "Выраженный дефицит массы тела";
    } else if (bmi >= 16 && bmi < 18.5) {
      return "Недостаточная масса тела";
    } else if (bmi >= 18.5 && bmi < 25) {
      return "Норма (здоровый вес)";
    } else if (bmi >= 25 && bmi < 30) {
      return "Избыточная масса тела";
    } else if (bmi >= 30 && bmi < 35) {
      return "Ожирение I степени";
    } else if (bmi >= 35 && bmi < 40) {
      return "Ожирение II степени";
    } else {
      return "Ожирение III степени";
    }
  }

  
  void reset() {
    emit(const BmiInitial());
  }
}
