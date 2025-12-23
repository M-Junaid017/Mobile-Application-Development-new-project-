import 'package:flutter/material.dart';
import 'add_food_screen.dart';
import 'weekly_report_screen.dart';
import 'reward_screen.dart';
import 'donation_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            _dashboardCard(context, "Log Food", Icons.add, const AddFoodScreen()),
            _dashboardCard(context, "Weekly Report", Icons.bar_chart, const WeeklyReportScreen()),
            _dashboardCard(context, "Rewards", Icons.star, const RewardScreen()),
            _dashboardCard(context, "Donate Food", Icons.volunteer_activism, const DonationScreen()),
            _dashboardCard(context, "Profile", Icons.person, const ProfileScreen()),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: Colors.green),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
