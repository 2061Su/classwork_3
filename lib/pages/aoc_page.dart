
import 'package:material_ui/material_ui.dart';
import 'dart:math';
import 'package:classwork_3/widgets/my_button_widget.dart';


class AreaOfCirclePage extends StatelessWidget {
  AreaOfCirclePage({super.key});

  final TextEditingController radiusController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final ValueNotifier<String> resultText = ValueNotifier(" ");

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }

  void calculateArea() {
    if (!_globalKey.currentState!.validate()) return;

    final radius = double.parse(radiusController.text.trim());
    final area = (pi * radius * radius).toStringAsFixed(2);
    resultText.value = "Area: $area";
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
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Radius",
                border: OutlineInputBorder(),
              ),
              validator: validateNumber,
            ),
            const SizedBox(height: 8),
            MyButtonWidget(
              text: "Calculate Area",
              onPressed: calculateArea,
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