import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'main_page.dart';

class NarrativePage extends StatefulWidget {
  final String plantName;
  const NarrativePage({super.key, required this.plantName});

  @override
  State<NarrativePage> createState() => _NarrativePageState();
}

class _NarrativePageState extends State<NarrativePage> {
  int currentPanel = 1;
  final int totalPanels = 6;
  int viewStep = 0; // 0: Narrative, 1: Flashcard, 2: Reward Selection
  String? selectedReward;

  // --- REWARD PLANTS DATABASE ---
  final Map<String, List<String>> rewardPlants = {
    "Cacti": [
      "Golden Barrel",
      "Bunny Ear Cactus",
      "Oldman Cactus",
      "Fairy Castle",
      "Star Cactus"
    ],
    "Succulent": [
      "Aloe Vera",
      "Echeveria",
      "Jade Plant",
      "Zebra Haworthia",
      "Panda Plant"
    ],
    "Climbers": [
      "Money Plant",
      "Monstera Adansonii",
      "Heartleaf Philodendron",
      "English Ivy",
      "Betel Leaf"
    ],
    "Drama Queen": [
      "Peace Lily",
      "Fittonia",
      "Calathea",
      "Croton",
      "Maidenhair Fern"
    ],
    "Slow Grower": [
      "ZZ Plant",
      "Lucky Bamboo",
      "Rubber Plant",
      "Cast Iron Plant",
      "Sago Palm"
    ],
    "Air Purifiers": [
      "Snake Plant",
      "Spider Plant",
      "Boston Fern",
      "Dragon Tree",
      "Areca Palm"
    ],
    "Soft Herb": ["Mint", "Sweet Basil", "Coriander", "Thai Basil", "Parsley"],
    "Microgreen": [
      "Pea Shoots",
      "Radish Microgreens",
      "Sunflower Shoots",
      "Wheatgrass",
      "Red Amaranth"
    ],
  };

  // --- FLASHCARD CONTENT DATABASE ---
  final Map<String, Map<String, String>> plantSummaries = {
    "Cacti": {
      "Leaf": "Protective spines replace leaves to stop water loss.",
      "Soil": "Use gritty, sandy soil to prevent root rot.",
      "Pot": "Breathable terracotta helps excess moisture evaporate fast.",
      "Sun": "Needs 6-8 hours of direct, intense sunlight.",
      "Humidity": "Thrives in very low humidity and dry air.",
      "Water": "Edge-water only when the soil is 100% bone-dry."
    },

    "Succulent": {
      "Leaf": "Thick, fleshy leaves store water for long droughts.",
      "Soil": "Requires porous potting mix with perlite or pumice.",
      "Pot": "Must have large drainage holes to avoid 'wet feet'.",
      "Sun": "Bright indirect light; direct sun can burn the leaves.",
      "Humidity": "Prefers dry environments; avoid misting.",
      "Water": "Soak the soil completely, then let it dry out totally."
    },

    "Climbers": {
      "Leaf": "Broad leaves capture sunlight in the dappled forest floor.",
      "Soil": "Rich, loamy soil that retains moisture but drains well.",
      "Pot": "Needs a tall pot and a moss pole for climbing support.",
      "Sun": "Prefers bright, dappled light similar to a rainforest.",
      "Humidity": "Loves high humidity; consider misting regularly.",
      "Water": "Keep the soil consistently moist but never soggy."
    },

    "Drama Queen": {
      "Leaf": "Thin, sensitive leaves that droop quickly when thirsty.",
      "Soil": "Peat-based mix that holds moisture without staying muddy.",
      "Pot": "Self-watering pots are great to avoid fainting spells.",
      "Sun": "Medium indirect light; harsh sun will scorch them.",
      "Humidity": "High humidity is a must; use a pebble tray or humidifier.",
      "Water": "Filtered water is preferred; they hate chlorine and salt."
    },

    "Slow Grower": {
      "Leaf": "Waxy, tough leaves built for survival, not speed.",
      "Soil": "Standard potting soil mixed with a bit of extra sand.",
      "Pot": "Prefers being slightly root-bound in a smaller pot.",
      "Sun": "Low to medium light; extremely tolerant of dark corners.",
      "Humidity": "Very adaptable; handles typical indoor air with ease.",
      "Water": "Wait for the top 50% of soil to dry before watering."
    },

    "Air Purifiers": {
      "Leaf": "Broad, porous leaves that filter toxins from the air.",
      "Soil": "General-purpose indoor potting mix with good drainage.",
      "Pot": "A medium-sized pot to allow for healthy root expansion.",
      "Sun": "Moderate, indirect sunlight is perfect for growth.",
      "Humidity": "Regular dusting of leaves helps them 'breathe' better.",
      "Water": "Water once a week; allow the surface to dry slightly."
    },

    "Soft Herb": {
      "Leaf": "Fragile, aromatic leaves used for culinary purposes.",
      "Soil": "Nutrient-rich soil with plenty of organic matter.",
      "Pot": "Requires a pot with excellent drainage on a windowsill.",
      "Sun": "Needs at least 6 hours of bright light to stay flavorful.",
      "Humidity": "Moderate humidity; avoid letting the leaves stay wet.",
      "Water": "Needs frequent, light watering to keep soil damp."
    },

    "Microgreen": {
      "Leaf": "Tiny 'cotyledon' leaves harvested at peak nutrition.",
      "Soil": "Sterile seed-starting mix or a simple damp paper towel.",
      "Pot": "Shallow trays or containers are best for dense sowing.",
      "Sun": "Very bright light or grow lights to prevent legginess.",
      "Humidity": "Keep covered until seeds sprout to maintain moisture.",
      "Water": "Mist gently or water from the bottom to avoid mold."
    },
  };

  Widget _buildSmartImage(String plantName, int panel) {
    String basePath = 'assets/images/${plantName.toLowerCase()} $panel';

    return Image.asset(
      '$basePath.jpg', // 1. It tries .jpg first
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // If .jpg fails, this errorBuilder triggers:
        return Image.asset(
          '$basePath.png', // 2. It tries .png second
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // If .png also fails, this second errorBuilder triggers:
            return Image.asset(
              '$basePath.jpeg', // 3. It tries .jpeg last
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // 4. Final fallback: If all 3 fail, show an error icon
                return const Center(
                  child: Icon(
                      Icons.image_not_supported, size: 50, color: Colors.red),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: _buildCurrentView(),
        ),
      ),
    );
  }

  Widget _buildCurrentView() {
    if (viewStep == 0) return _buildNarrativeView();
    if (viewStep == 1) return _buildSummaryView();
    return _buildRewardView();
  }

  // --- VIEW 1: NARRATIVE ---
  Widget _buildNarrativeView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
      child: Column(
        children: [
          // 1. HEADER
          Text(
            widget.plantName,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
              color: Color(0xFF23331D),
            ),
          ),

          const SizedBox(height: 15),

          // 2. PROGRESS TRACKER
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalPanels, (index) {
              bool isPast = index + 1 < currentPanel;
              bool isCurrent = index + 1 == currentPanel;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 10,
                width: isCurrent ? 30 : 10,
                decoration: BoxDecoration(
                  color: isCurrent || isPast ? const Color(0xFF23331D) : Colors
                      .black12,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),

          const SizedBox(height: 8),

          // 3. INTERESTING TEXT PROGRESS
          Text(
            currentPanel == totalPanels
                ? "Almost a Master! 🌿"
                : "Sprouting... ($currentPanel of $totalPanels)",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 20),

          // 4. IMAGE FRAME
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    spreadRadius: 2,
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: _buildSmartImage(widget.plantName, currentPanel),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // 5. NAVIGATION BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Opacity(
                opacity: currentPanel > 1 ? 1.0 : 0.0,
                child: IconButton(
                  onPressed: currentPanel > 1 ? () =>
                      setState(() => currentPanel--) : null,
                  icon: const Icon(Icons.arrow_back_ios_new, size: 30),
                  color: const Color(0xFF23331D),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (currentPanel < totalPanels) {
                      currentPanel++;
                    } else {
                      viewStep = 1; // Move to Flashcard
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF23331D),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 60, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text(
                  currentPanel < totalPanels ? 'Next' : 'Finish',
                  style: const TextStyle(color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 48), // Spacer to keep button centered
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- VIEW 2: FLASHCARD ---
  Widget _buildSummaryView() {
    var data = plantSummaries[widget.plantName] ?? plantSummaries["Cacti"]!;
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text("${widget.plantName} Summary", style: const TextStyle(
              fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
              children: [
                _buildFlashCard("Leaf", data["Leaf"]!, Icons.eco),
                _buildFlashCard("Soil", data["Soil"]!, Icons.terrain),
                _buildFlashCard("Pot", data["Pot"]!, Icons.inventory_2),
                _buildFlashCard("Sun", data["Sun"]!, Icons.wb_sunny),
                _buildFlashCard("Humidity", data["Humidity"]!, Icons.cloud),
                _buildFlashCard("Water", data["Water"]!, Icons.water_drop),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => setState(() => viewStep = 2),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF23331D),
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text("Got It!", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // --- VIEW 3: REWARDS ---
  Widget _buildRewardView() {
    List<String> options = rewardPlants[widget.plantName] ??
        rewardPlants["Cacti"]!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Rewards!!",
            style: TextStyle(
                fontSize: 40, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF5D7A51),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Text(
              "Choose one to take care of in your garden",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // Vertical Selector List
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: options.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                bool isSelected = selectedReward == options[index];
                return GestureDetector(
                  onTap: () => setState(() => selectedReward = options[index]),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF23331D) : Colors.white
                          .withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: isSelected
                          ? [BoxShadow(color: Colors.black26,
                          blurRadius: 10,
                          offset: const Offset(0, 4))
                      ]
                          : [],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                              Icons.local_florist, color: Colors.white,
                              size: 30),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Text(
                            options[index],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: Colors
                              .greenAccent),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // --- FIX: UNBLOCKABLE REWARD ACTION BUTTON ---
          // --- FIXED SYNC ORDER EXECUTION BUTTON ---
          ElevatedButton(
            onPressed: selectedReward != null
                ? () async {
              final user = FirebaseAuth.instance.currentUser;

              if (user != null) {
                try {

                  String targetCategory = widget.plantName.trim();
                  if (targetCategory == "Herb") {
                    targetCategory = "Soft Herb"; // Re-aligns parent to target subcategory doc
                  }
                  // 1. CRITICAL WRITES MUST BE AWAITED FIRST
                  // This guarantees the document state shifts BEFORE we change screens
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .collection('progress')
                      .doc(targetCategory) // Use normalized tracking string
                      .set({
                    'p1_progress': 1.0,
                    'unlockedPhase': 2,
                    'lastCompleted': FieldValue.serverTimestamp(),
                  }, SetOptions(merge: true));

                  // 2. ROUTE BACK IMMEDIATELY AFTER THE LESSON PROGRESS IS SAVED
                  if (mounted) {
                    Navigator.pop(context, true);
                  }

                  // 3. RUN PERIPHERAL DATABASE OPERATIONS QUIETLY IN THE BACKGROUND
                  // These can finish on their own time while the user views their updated progress bar
                  FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .collection('my_garden')
                      .doc(selectedReward)
                      .set({
                    'name': selectedReward,
                    'type': selectedReward,
                    'category': widget.plantName.trim(),
                    'dateAdded': FieldValue.serverTimestamp(),
                    'progress': 0.1,
                    'stage': 1,
                  }).then((_) async {
                    // Safe XP transaction handler isolated after garden record creation
                    try {
                      await MainPage.addXp(50);

                      String groupKey = widget.plantName.trim();

                      // Dynamically converts category name matches to achievement map ids smoothly
                      String badgeId = "${groupKey.toLowerCase().replaceAll(' ', '_')}_collector";
                      if (groupKey == "Air Purifiers") badgeId = "low_light_collector";

                      // Fire the achievement checking engine to verify badge unlock criteria
                      await MainPage.checkAchievements(badgeId, plantGroup: groupKey);

                      debugPrint("Background gamified loop updates applied successfully.");
                    } catch (xpError) {
                      debugPrint("Background XP transaction dropped silently: $xpError");
                    }
                  }).catchError((gardenError) {
                    debugPrint("Background garden record entry failed: $gardenError");
                  });

                } catch (dbError) {
                  debugPrint("Main lesson document update stalled: $dbError");
                  // Fallback: If progress write completely fails, still dismiss view so UI isn't stuck
                  if (mounted) {
                    Navigator.pop(context, false);
                  }
                }
              }
            }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF23331D),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              disabledBackgroundColor: Colors.grey,
            ),
            child: Text(
              selectedReward != null
                  ? "Claim $selectedReward & 50 XP"
                  : "Select a Plant",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- STRUCTURAL CARD LAYOUT HELPER ---
  Widget _buildFlashCard(String title, String desc, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E7D8),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: const Color(0xFF5D7A51)),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 5),
          Text(desc, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}