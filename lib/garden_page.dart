import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'growth_animator.dart';
import 'smart_quiz_page.dart';
import 'plant_detail_page.dart';
import 'main_page.dart';

class GardenPage extends StatelessWidget {
  const GardenPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Extended Garden',
          style: TextStyle(
            color: Color(0xFF23331D),
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            fontSize: 24,
          ),
        ),
      ),
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user?.uid)
              .collection('my_garden')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF23331D)),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return _buildEmptyState();
            }

            final gardenPlants = snapshot.data!.docs;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: gardenPlants.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  // Grab the raw data map to pass down to the tile builder
                  var plantMap = gardenPlants[index].data() as Map<String, dynamic>;
                  String name = plantMap['name'] ?? "Unknown";
                  String type = plantMap['type'] ?? "Plant";
                  double progress = (plantMap['progress'] ?? 0.0).toDouble();
                  int stage = (plantMap['stage'] ?? 1).toInt();

                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (stage >= 2) {
                      MainPage.checkAchievements("first_sprout", value: stage);
                    }
                  });

                  // Pass plantMap as the final parameter slot
                  return _buildGardenGridTile(context, name, type, progress, stage, plantMap);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  // --- UPDATED GRID CARD DESIGN WITH SYSTEM INTEROPERABILITY OVERRIDES ---
  Widget _buildGardenGridTile(BuildContext context, String name, String type, double progress, int stage, Map<String, dynamic> plant) {
    bool isProgressMaxed = progress >= 1.0;
    bool isQuizRequiredGate = isProgressMaxed && (stage == 3 || stage == 6 || stage == 9);

    return GestureDetector(
      onTap: () {
        if (isQuizRequiredGate) {
          // 🌿 EXHAUSTIVE SPECIFIC SPECIES TO GLOBAL CATEGORY MATRIX RESOLVER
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

          // Route straight to Quiz Gate Challenge
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SmartQuizPage(
                plantType: resolvedCategory,
                plantName: name,
                stage: stage,
              ),
            ),
          );
        } else {
          // Regular detail view
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlantDetailPage(name: name, type: type, progress: progress, stage: stage),
            ),
          );
        }
      },

      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isQuizRequiredGate ? const Color(0xFF162213) : const Color(0xFF23331D),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6, offset: const Offset(0, 3))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Opacity(
              opacity: isQuizRequiredGate ? 0.3 : 1.0,
              child: SizedBox(
                height: 75,
                child: GrowthAnimator(
                  plantType: name,
                  targetStage: stage,
                ),
              ),
            ),
            const SizedBox(height: 10),

            Text(
              name,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  fontFamily: 'Serif'
              ),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),

            const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        "No plants collected yet.\nComplete narrative modules to grow your garden!",
        textAlign: TextAlign.center,
        style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black54),
      ),
    );
  }
