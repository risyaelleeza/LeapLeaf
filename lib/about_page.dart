import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              // --- 1. APP LOGO & VERSION ---
              const SizedBox(height: 20),
              const Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Color(0xFF23331D),
                  child: Icon(Icons.eco, color: Colors.white, size: 60),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "LeapLeaf",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
              ),
              const Text(
                "Version 1.0.0",
                style: TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 40),

              // --- 2. MISSION STATEMENT ---
              const Text(
                "Our Mission",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
              ),
              const SizedBox(height: 10),
              const Text(
                "LeapLeaf was designed to simplify plant care education for the next generation. By blending narrative storytelling with practical maintenance monitoring, we help new plant parents grow their confidence and their greenery simultaneously.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
              ),

              const SizedBox(height: 40),

              // --- 3. THE THREE PHASES ---
              _buildFeatureRow(Icons.auto_stories, "Phase 1: Exploration", "Learn the origins and basic needs."),
              _buildFeatureRow(Icons.build_circle, "Phase 2: Maintenance", "Master the art of long-term care."),
              _buildFeatureRow(Icons.assignment_turned_in, "Phase 3: Evaluation", "Test your knowledge and earn badges."),

              const SizedBox(height: 40),

              // --- 4. DEVELOPER CREDITS ---
              const Divider(color: Color(0xFF23331D), thickness: 1),
              const SizedBox(height: 20),
              const Text("Developed By", style: TextStyle(fontSize: 14, color: Colors.black54)),
              const Text(
                "Nur Risya Elleeza",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF23331D)),
              ),
              const Text(
                "UiTM Shah Alam - CS251",
                style: TextStyle(fontSize: 12, color: Colors.black87),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for Phase descriptions
  Widget _buildFeatureRow(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF23331D), size: 30),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}