import 'package:flutter/material.dart';

class RewardScreen extends StatelessWidget {
  const RewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rewards")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.emoji_events, size: 80, color: Colors.amber),
            SizedBox(height: 15),
            Text("Total Points: 120", style: TextStyle(fontSize: 22)),
            Text("Level: Gold 🌟"),
          ],
        ),
      ),
    );
  }
}
