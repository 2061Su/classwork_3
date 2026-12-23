import 'package:material_ui/material_ui.dart';
import 'package:classwork_3/models/arithmetic_model.dart';
import 'package:classwork_3/widgets/my_button_widget.dart';

class ArithmaticPage extends StatelessWidget {
  ArithmaticPage({super.key});

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final ValueNotifier<String> resultText = ValueNotifier("  ");

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }

  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    final model = ArithmeticModel(first: first, second: second);
    final answer = model.calculate(operator);

    if (answer == null) {
      resultText.value = "Cannot divide by zero";
    } else {
      resultText.value = "Result: ${answer.toStringAsFixed(2)}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _globalKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            TextFormField(
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter First Number",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Second Number",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            MyButtonWidget(text: "Add (+)", onPressed: () => calculate('+')),
            const SizedBox(height: 8),
            MyButtonWidget(text: "Subtract (-)", onPressed: () => calculate('-')),
            const SizedBox(height: 8),
            MyButtonWidget(text: "Multiply (*)", onPressed: () => calculate('*')),
            const SizedBox(height: 8),
            MyButtonWidget(text: "Divide (/)", onPressed: () => calculate('/')),
            const SizedBox(height: 8),
            ValueListenableBuilder<String>(
              valueListenable: resultText,
              builder: (context, value, child) {
                return Text(
                  value,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}