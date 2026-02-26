import 'package:flutter/material.dart';

void main() {
  runApp(const SHEApp());
}

class SHEApp extends StatelessWidget {
  const SHEApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SHE Safety Band',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEDE7F6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void showDemo(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }

  Widget actionButton(
      BuildContext context,
      Color color,
      IconData icon,
      String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton.icon(
        icon: Icon(icon, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: () {
          showDemo(context, "Demo Triggered: $text");
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SHE Safety Band"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // 🔥 Built-in Logo (No asset needed)
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple.shade100,
              ),
              padding: const EdgeInsets.all(25),
              child: const Icon(
                Icons.shield,
                size: 60,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "AI Women Safety System",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            const Text(
              "AI Monitoring Active...",
              style: TextStyle(color: Colors.deepPurple),
            ),

            const SizedBox(height: 30),

            actionButton(
                context,
                Colors.red,
                Icons.warning,
                "Send SOS Alert"),

            actionButton(
                context,
                Colors.deepPurple,
                Icons.location_on,
                "Share Live Location"),

            actionButton(
                context,
                Colors.purple,
                Icons.security,
                "AI Auto SOS"),

            actionButton(
                context,
                Colors.orange,
                Icons.directions_run,
                "Simulate Fall Detection"),
          ],
        ),
      ),
    );
  }
}