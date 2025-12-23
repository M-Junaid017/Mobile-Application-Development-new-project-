import 'package:flutter/material.dart';

class AddFoodScreen extends StatelessWidget {
  const AddFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Log Food")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(decoration: _inputDecoration("Food Name")),
            const SizedBox(height: 15),
            TextField(decoration: _inputDecoration("Quantity (kg)")),
            const SizedBox(height: 15),
            DropdownButtonFormField(
              decoration: _inputDecoration("Status"),
              items: const [
                DropdownMenuItem(value: "Consumed", child: Text("Consumed")),
                DropdownMenuItem(value: "Wasted", child: Text("Wasted")),
                DropdownMenuItem(value: "Donated", child: Text("Donated")),
              ],
              onChanged: (value) {},
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Food Logged Successfully")),
                  );
                },
                child: const Text("Save"),
              ),
            )
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
