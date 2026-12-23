import 'package:material_ui/material_ui.dart';
import 'package:classwork_3/widgets/my_button_widget.dart';

class SiPage extends StatelessWidget {
  SiPage({super.key});

  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final ValueNotifier<String> resultText = ValueNotifier(" ");

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }

  void calculateSI() {
    if (!_globalKey.currentState!.validate()) return;

    final p = double.parse(principalController.text.trim());
    final r = double.parse(rateController.text.trim());
    final t = double.parse(timeController.text.trim());

    final si = (p * r * t) / 100;
    resultText.value = "Simple Interest: ${si.toStringAsFixed(2)}";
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
              controller: principalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Principal",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Rate",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Time",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            MyButtonWidget(
              text: "Calculate SI",
              onPressed: calculateSI,
            ),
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