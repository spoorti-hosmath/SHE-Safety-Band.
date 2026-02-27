import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:audioplayers/audioplayers.dart';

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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final AudioPlayer player = AudioPlayer();

  // 🔥 Open Google Maps
  void openMaps() async {
    final Uri googleUrl = Uri.parse(
        "https://www.google.com/maps/search/?api=1&query=12.9716,77.5946");

    if (!await launchUrl(
      googleUrl,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not open map');
    }
  }

  // 🔥 Play Loud Alarm
  void playAlarm() async {
    await player.play(UrlSource(
        'https://actions.google.com/sounds/v1/alarms/alarm_clock.ogg'));
  }

  Widget actionButton(
      Color color,
      IconData icon,
      String text,
      VoidCallback onTap) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton.icon(
        icon: Icon(icon, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 6,
        ),
        onPressed: onTap,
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

            const SizedBox(height: 30),

            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple.shade100,
              ),
              padding: const EdgeInsets.all(30),
              child: const Icon(
                Icons.shield,
                size: 70,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "AI Women Safety System",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "AI Monitoring Active...",
              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 35),

            // SOS
            actionButton(
              Colors.red,
              Icons.warning,
              "Send SOS Alert",
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("SOS Sent!")),
                );
              },
            ),

            // 🔥 Share Location
            actionButton(
              Colors.indigo,
              Icons.location_on,
              "Share Live Location",
              openMaps,
            ),

            // 🔥 Alarm
            actionButton(
              Colors.orange,
              Icons.volume_up,
              "Emergency Alarm",
              playAlarm,
            ),
          ],
        ),
      ),
    );
  }
}