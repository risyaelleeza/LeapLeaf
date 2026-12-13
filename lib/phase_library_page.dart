import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'narrative_page.dart';
import 'phase_2_page.dart';
import 'phase_3_page.dart';

class PhaseLibraryPage extends StatefulWidget {
  final String plantName;

  const PhaseLibraryPage({super.key, required this.plantName});

  @override
  State<PhaseLibraryPage> createState() => _PhaseLibraryPageState();
}

class _PhaseLibraryPageState extends State<PhaseLibraryPage> {
  // Keeping your narrative titles
  final Map<String, List<String>> plantStories = {
    "Cacti": ["The Desert Guardian", "Water Hoarding Secrets", "The Spiky Bloom"],
    "Succulent": ["The Plump Survivor", "Resilient Leaves", "The Sun Seeker"],
    "Climbers": ["The Sky Reacher", "Tangled Ambition", "The Green Canopy"],
    "Drama Queen": ["The Thirsty Royal", "The Fainting Spell", "Perfectionist Petals"],
    "Slow Grower": ["The Patient Soul", "Decades of Green", "Steady Roots"],
    "Air Purifiers": ["The Oxygen Factory", "Dust Hunter", "Fresh Breath"],
    "Soft Herb": ["The Kitchen Aroma", "Culinary Magic", "Tender Sprigs"],
    "Microgreen": ["The Tiny Giant", "Nutrient Explosion", "The 7-Day Harvest"],
  };

  // --- FIXED: ENSURE ENTIRE NAVIGATION CHAIN USES CLEANED STRINGS ---
  void _startNarrative(int phaseNumber) {
    final String cleanPlantName = widget.plantName.trim();
    Widget nextStep;

    if (phaseNumber == 1) {
      nextStep = NarrativePage(plantName: cleanPlantName);
    } else if (phaseNumber == 2) {
      nextStep = Phase2Page(plantName: cleanPlantName);
    } else if (phaseNumber == 3) {
      nextStep = Phase3Page(plantName: cleanPlantName);
    } else {
      return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => nextStep));
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    String cleanPlantName = widget.plantName.trim();
    if (cleanPlantName == "Herb") {
      cleanPlantName = "Soft Herb"; // Normalizes incoming string structure
    }

    List<String> currentStories = plantStories[cleanPlantName] ?? ["Introduction", "Maintenance Guide", "Expert Analysis"];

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
      body: StreamBuilder<DocumentSnapshot>(
        // Listen to progress for this specific plant category safely
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .collection('progress')
            .doc(cleanPlantName)
            .snapshots(),
        builder: (context, snapshot) {
          // Default values if no progress exists yet
          int currentUnlockedPhase = 1;
          double p1Progress = 0.0;
          double p2Progress = 0.0;
          double p3Progress = 0.0;

          if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
            var data = snapshot.data!.data() as Map<String, dynamic>?;
            if (data != null) {
              currentUnlockedPhase = data['unlockedPhase'] ?? 1;
              p1Progress = ((data['p1_progress'] ?? 0.0) as num).toDouble();
              p2Progress = ((data['p2_progress'] ?? 0.0) as num).toDouble();
              p3Progress = ((data['p3_progress'] ?? 0.0) as num).toDouble();
            }
          }

          // Quiet debugger console print so you can verify live data in logcat
          debugPrint("🌿 UI Stream Sync -> Category: ${widget.plantName.trim()} | P1: $p1Progress | Unlocked Phase: $currentUnlockedPhase");

          return SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  children: [
                    Text(
                      cleanPlantName,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
                    ),
                    const Text("Narrative Progress", style: TextStyle(fontStyle: FontStyle.italic)),
                    const SizedBox(height: 30),

                    _buildPhaseCard(
                      phaseNumber: 1,
                      title: 'Phase I: ${currentStories[0]}',
                      progress: p1Progress,
                      activeColor: const Color(0xFF5D7A51),
                      isLocked: false,
                    ),
                    const SizedBox(height: 25),

                    _buildPhaseCard(
                      phaseNumber: 2,
                      title: 'Phase II: ${currentStories[1]}',
                      progress: p2Progress,
                      activeColor: const Color(0xFF23331D),
                      isLocked: currentUnlockedPhase < 2,
                    ),
                    const SizedBox(height: 25),

                    _buildPhaseCard(
                      phaseNumber: 3,
                      title: 'Phase III: Evaluation',
                      progress: p3Progress,
                      activeColor: const Color(0xFF1B2618),
                      isLocked: currentUnlockedPhase < 3,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhaseCard({
    required int phaseNumber,
    required String title,
    required double progress,
    required Color activeColor,
    required bool isLocked,
  }) {
    Color cardColor = isLocked ? Colors.black.withOpacity(0.3) : activeColor;

    return GestureDetector(
      onTap: () => isLocked ? null : _startNarrative(phaseNumber),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLocked) const Icon(Icons.lock, color: Colors.white38, size: 20),
                if (isLocked) const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isLocked ? Colors.white38 : Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              height: 12,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Stack(
                children: [
                  if (!isLocked)
                    FractionallySizedBox(
                      widthFactor: progress.clamp(0.0, 1.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: progress >= 1.0 ? Colors.greenAccent : Colors.orangeAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (!isLocked)
              Text(
                progress >= 1.0 ? "COMPLETED" : "${(progress * 100).toInt()}% EXPLORED",
                style: TextStyle(
                  color: progress >= 1.0 ? Colors.amber : Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}