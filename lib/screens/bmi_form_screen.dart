import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/bmi_cubit.dart';
import '../cubit/bmi_state.dart';
import 'bmi_result_screen.dart';

class BmiFormScreen extends StatefulWidget {
  @override
  State<BmiFormScreen> createState() => _BmiFormScreenState();
}

class _BmiFormScreenState extends State<BmiFormScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  bool _agreement = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Федоров Антон Алексеевич"),
      ),
      body: BlocConsumer<BmiCubit, BmiState>(
        listener: (context, state) {
          
          if (state is BmiValidationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
          
          
          if (state is BmiCalculated) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BmiResultScreen(),
              ),
            );
          }
        },
        builder: (context, state) {
          return Center(
            child: Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text(
                    "Вес",
                    style: TextStyle(fontSize: 20.0),
                  ),
                  TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Введите вес",
                      
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  
                  const Text(
                    "Рост",
                    style: TextStyle(fontSize: 20.0),
                  ),
                  TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Введите рост",
                      
                    ),
                  ),
                  
                  CheckboxListTile(
                    value: _agreement,
                    title: const Text(
                      "Я согласен с условиями обработки персональных данных"
                    ),
                    onChanged: (bool? value) {
                      setState(() {
                        _agreement = value ?? false;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  
                  const SizedBox(height: 24.0),
                  
                  ElevatedButton(
                    onPressed: () {
                      context.read<BmiCubit>().calculateBmi(
                        weightText: _weightController.text,
                        heightText: _heightController.text,
                        isAgreed: _agreement,
                      );
                    },
                    child: const Text("Отправить"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
