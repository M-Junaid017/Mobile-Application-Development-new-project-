import 'package:flutter/material.dart';

class DonationScreen extends StatelessWidget {
  const DonationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Donate Food")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(decoration: _dec("Food Details")),
            const SizedBox(height: 15),
            TextField(decoration: _dec("Quantity")),
            const SizedBox(height: 15),
            TextField(decoration: _dec("Pickup Address")),
            const SizedBox(height: 30),
            ElevatedButton(onPressed: () {}, child: const Text("Donate")),
          ],
        ),
      ),
    );
  }

  InputDecoration _dec(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
