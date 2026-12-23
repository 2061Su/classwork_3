import 'package:material_ui/material_ui.dart';
import 'package:classwork_3/widgets/my_button_widget.dart';

class StudentDetailPage extends StatelessWidget {
  StudentDetailPage({super.key});

  final TextEditingController fnameController = TextEditingController();
  final TextEditingController lnameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final ValueNotifier<String> resultText = ValueNotifier("  ");

  String? validateField(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }

  void showDetails() {
    if (!_globalKey.currentState!.validate()) return;

    resultText.value =
        "Name: ${fnameController.text} ${lnameController.text}, Age: ${ageController.text}, Address: ${addressController.text}";
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _globalKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: fnameController,
                decoration: const InputDecoration(
                  labelText: "First Name",
                  border: OutlineInputBorder(),
                ),
                validator: validateField,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: lnameController,
                decoration: const InputDecoration(
                  labelText: "Last Name",
                  border: OutlineInputBorder(),
                ),
                validator: validateField,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Age",
                  border: OutlineInputBorder(),
                ),
                validator: validateField,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: "Address",
                  border: OutlineInputBorder(),
                ),
                validator: validateField,
              ),
              const SizedBox(height: 8),
              MyButtonWidget(
                text: "Save Details",
                onPressed: showDetails,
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
      ),
    );
  }
}