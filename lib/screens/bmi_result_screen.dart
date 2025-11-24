import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/bmi_cubit.dart';
import '../cubit/bmi_state.dart';

class BmiResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<BmiCubit, BmiState>(
        builder: (context, state) {
          if (state is BmiCalculated) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Вес: ${state.weight.toStringAsFixed(1)}",
                    style: const TextStyle(fontSize: 20.0),
                  ),
                  Text(
                    "Рост: ${state.height.toStringAsFixed(1)}",
                    style: const TextStyle(fontSize: 20.0),
                  ),
                  Text(
                    "ИМТ: ${state.bmi.toStringAsFixed(1)}",
                    style: const TextStyle(fontSize: 20.0),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Данное значение ИМТ соответствует: ${state.category}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20.0),
                  ),
                ],
              ),
            );
          }
          
          return const Center(
            child: Text("Нет данных"),
          );
        },
      ),
    );
  }
}
