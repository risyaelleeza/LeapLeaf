import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'growth_animator.dart';
import 'smart_quiz_page.dart';

class PlantDetailPage extends StatelessWidget {
  final String name;
  final String type;
  final double progress;
  final int stage;

  const PlantDetailPage({
    super.key,
    required this.name,
    required this.type,
    required this.progress,
    required this.stage,
  });

  // --- ⚡ DIRECT DEV EVOLUTION TRICK ENGINE ---
  Future<void> _cheatGrowPlant(BuildContext context, int currentStage) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    bool isQuizGate = (currentStage == 3 || currentStage == 6 || currentStage == 9);

    if (isQuizGate) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("🔒 Quiz Gate Active! Opening Evolution Challenge..."),
            backgroundColor: Colors.amber,
            duration: Duration(seconds: 2),
          ),
        );

        // --- 🌿 ADD THE EXACT SAME EXHAUSTIVE MATRIX MAP HERE TO MATCH COHERENTLY ---
        String resolvedCategory = type;

        if (name.contains("Golden Barrel") || name.contains("Bunny Ear") || name.contains("Oldman Cactus") || name.contains("Fairy Castle") || name.contains("Star Cactus") || type.toLowerCase().contains("cacti") || type.toLowerCase().contains("cactus")) {
          resolvedCategory = "Desert Cacti";
        } else if (name.contains("Aloe Vera") || name.contains("Echeveria") || name.contains("Jade Plant") || name.contains("Zebra Haworthia") || name.contains("Panda Plant") || type.toLowerCase().contains("succulent")) {
          resolvedCategory = "Succulents";
        } else if (name.contains("Money Plant") || name.contains("Monstera Adansonii") || name.contains("Heartleaf Philo") || name.contains("English Ivy") || name.contains("Betel Leaf") || type.toLowerCase().contains("climber")) {
          resolvedCategory = "Climbers";
        } else if (name.contains("Maidenhair Fern") || name.contains("Croton") || name.contains("Calathea") || name.contains("Fittonia") || name.contains("Peace Lily") || type.toLowerCase().contains("drama queen")) {
          resolvedCategory = "Drama Queens";
        } else if (name.contains("ZZ Plant") || name.contains("Lucky Bamboo") || name.contains("Rubber Plant") || name.contains("Cast Iron Plant") || name.contains("Sago Palm") || type.toLowerCase().contains("slow grower")) {
          resolvedCategory = "Slow Growers";
        } else if (name.contains("Snake Plant") || name.contains("Spider Plant") || name.contains("Boston Fern") || name.contains("Dragon Tree") || name.contains("Areca Palm") || type.toLowerCase().contains("air purifier")) {
          resolvedCategory = "Air Purifiers";
        } else if (name.contains("Parsley") || name.contains("Thai Basil") || name.contains("Coriander") || name.contains("Sweet Basil") || name.contains("Mint") || type.toLowerCase().contains("herb")) {
          resolvedCategory = "Soft Herbs";
        } else if (name.contains("Red Amaranth") || name.contains("Wheatgrass") || name.contains("Sunflower Shoots") || name.contains("Radish") || name.contains("Pea Shoots") || type.toLowerCase().contains("microgreen")) {
          resolvedCategory = "Microgreens";
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SmartQuizPage(
              plantType: resolvedCategory, // 🔄 Passes the perfectly mapped category string!
              plantName: name,
              stage: currentStage,
            ),
          ),
        );
      }
      return;
    }

    try {
      int nextStage = currentStage + 1;

      if (nextStage > 10) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("🌿 This plant has already reached maximum mastery (Stage 10)!"),
              backgroundColor: Color(0xFF23331D),
            ),
          );
        }
        return;
      }

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('my_garden')
          .doc(name)
          .update({
        'progress': 0.1,
        'stage': nextStage,
      });

      debugPrint("🚀 DEV HACK: '$name' evolved directly to Stage $nextStage.");

    } catch (e) {
      debugPrint("Dev evolution failed to sync with Firestore: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // --- 🔄 INTEGRATED LIVE DATA STREAM BINDING LOOP ---
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user?.uid)
          .collection('my_garden')
          .doc(name)
          .snapshots(),
      builder: (context, snapshot) {
        // Fallback defaults while loading or checking constraints
        int liveStage = stage;
        double liveProgress = progress;

        if (snapshot.hasData && snapshot.data!.exists) {
          var data = snapshot.data!.data() as Map<String, dynamic>;
          liveStage = (data['stage'] ?? stage).toInt();
          liveProgress = (data['progress'] ?? progress).toDouble();
        }

        // --- 🧮 FIXED: SMART MASTER MILESTONE CALCULATION MATRIX ---
        double globalMaturityProgress;
        int globalMaturityPercent;

        if (liveStage >= 10) {
          // Force an absolute 100% complete bar state at Stage 10
          globalMaturityProgress = 1.0;
          globalMaturityPercent = 100;
        } else {
          // Standard incremental matrix calculation path for stages 1 to 9
          globalMaturityProgress = ((liveStage - 1) * 0.1) + (liveProgress * 0.1);
          globalMaturityPercent = (globalMaturityProgress * 100).toInt().clamp(0, 100);
        }

        return Scaffold(
          backgroundColor: const Color(0xFFA6B38D),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              name,
              style: const TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif'),
            ),
            actions: [
              TextButton.icon(
                onPressed: () => _cheatGrowPlant(context, liveStage),
                icon: const Icon(Icons.bolt, color: Colors.amber, size: 18),
                label: const Text(
                  "DEV: GROW",
                  style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: const Color(0xFF23331D).withOpacity(0.2), width: 1.5),
                      ),
                      child: Center(
                        child: SizedBox(
                          width: 250,
                          height: 250,
                          child: GrowthAnimator(
                            plantType: name,
                            targetStage: liveStage, // 🔄 Smoothly updates asset images live!
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  Text(
                    name,
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Variety: $type | Growth Stage: $liveStage/10",
                    style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF23331D),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Maturity Level", style: TextStyle(color: Colors.white70)),
                            Text(
                              "$globalMaturityPercent%",
                              style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: globalMaturityProgress.clamp(0.0, 1.0),
                            backgroundColor: Colors.white12,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}