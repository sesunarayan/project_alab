import 'package:flutter/material.dart';
import '../utils/local_storage.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String username = "User";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    final phone = await LocalStorage.getPhone();
    setState(() {
      username = "User $phone"; // mock display
    });
  }

  void logout() async {
    await LocalStorage.clear();
    Navigator.pushReplacementNamed(context, '/login');
  }

  Widget menuCard(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 8,
              spreadRadius: 1.5,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, size: 28, color: Colors.blue),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome, $username",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Menu Cards
            menuCard("Posts", Icons.article, () {
              Navigator.pushNamed(context, '/posts');
            }),
            const SizedBox(height: 16),

            menuCard("Profile", Icons.person, () {
              Navigator.pushNamed(context, '/profile');
            }),
            const SizedBox(height: 16),

            menuCard("Settings", Icons.settings, () {
              Navigator.pushNamed(context, '/setting');
            }),
          ],
        ),
      ),
    );
  }
}
