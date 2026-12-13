import 'package:flutter/material.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D), // LeafLeap Green
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Help Center",
          style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // --- 1. SEARCH BAR ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search for help...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Color(0xFF23331D)),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              const Text(
                "Frequently Asked Questions",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
              ),
              const SizedBox(height: 15),

              // --- 2. FAQ TILES ---
              _buildFAQTile(
                  "What is Phase 2?",
                  "Phase 2 focuses on Maintenance & Monitoring. It teaches you how to keep your plant alive after the initial setup (Phase 1), including watering schedules and troubleshooting."
              ),
              _buildFAQTile(
                  "How do I unlock Phase 3?",
                  "Phase 3 (Evaluation) unlocks once you have completed all the chapters in Phase 1 and Phase 2 for a specific plant category."
              ),
              _buildFAQTile(
                  "What does 'Soak & Dry' mean?",
                  "This is a watering method where you water the soil thoroughly until it drains, then wait for the soil to be completely dry before watering again. Essential for Cacti!"
              ),
              _buildFAQTile(
                  "My progress isn't saving!",
                  "Ensure you have a stable internet connection. If the issue persists, try clearing the Learning Cache in Settings."
              ),

              const SizedBox(height: 30),

              // --- 3. CONTACT SUPPORT ---
              const Text(
                "Still need help?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
              ),
              const SizedBox(height: 15),

              _buildContactButton(
                icon: Icons.email_outlined,
                label: "Email Support",
                onTap: () {},
              ),
              _buildContactButton(
                icon: Icons.chat_bubble_outline,
                label: "Live Chat (Bot)",
                onTap: () {},
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for Expansion Tiles
  Widget _buildFAQTile(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFD9E0C7),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF23331D)),
        ),
        iconColor: const Color(0xFF23331D),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: const TextStyle(fontSize: 13, height: 1.4, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  // Helper for Contact Buttons
  Widget _buildContactButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF23331D)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF23331D)),
            const SizedBox(width: 15),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Color(0xFF23331D)),
          ],
        ),
      ),
    );
  }
}