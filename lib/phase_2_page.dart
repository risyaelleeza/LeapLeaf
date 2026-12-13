import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'main_page.dart';

class MaintenanceSection {
  final int panelNumber;
  final List<MaintenanceCard> cards;
  final Map<String, String>? tableData;

  MaintenanceSection({
    required this.panelNumber,
    required this.cards,
    this.tableData,
  });
}

class MaintenanceCard {
  final String? title;
  final String description;
  MaintenanceCard({this.title, required this.description});
}

// CONVERTED TO STATEFULWIDGET
class Phase2Page extends StatefulWidget {
  final String plantName;

  const Phase2Page({super.key, required this.plantName});

  @override
  State<Phase2Page> createState() => _Phase2PageState();
}

class _Phase2PageState extends State<Phase2Page> {
  // --- THE MASTER CONTENT DATABASE ---
  // (Note: Keep this inside the State class to use widget.plantCategory)
  final Map<String, List<MaintenanceSection>> plantData = {

    "Cacti": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Moving a cactus from a nursery (often shaded/humid) to its permanent home"),
        MaintenanceCard(title: "Desert Way", description: "Don't blast a new cactus with direct afternoon sun immediately. Increase its sun exposure by 1 hour every few days"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Summer", description: "Water thoroughly until it drains out the bottom, then wait for the soil to be completely bone-dry before watering again (usually every 2–3 weeks)"),
        MaintenanceCard(title: "Winter", description: "Cacti go dormant; water very little or not at all (once a month or less)"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(description: "Use a low-nitrogen, high-phosphorus fertilizer (often labeled as Cactus Food)"),
        MaintenanceCard(description: "Only during the growing season (Spring/Summer). Never feed a dormant cactus in winter; it can’t process the nutrients and might rot"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(description: "Use a soft brush (like an old makeup brush or paintbrush) to remove dust from between the spines. Dust blocks sunlight and slows down photosynthesis"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your cactus!"),
      ],
        tableData: {
          "Yellow/Mushy Base": "Root Rot! Stop watering & repot",
          "Shriveled/Thin Body": "Underwatering. Give a deep soak",
          "Leaning/Thin": "Etiolation (Seeking sun). Move to brighter sun",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(description: "Most cacti don't need pruning unless they are branching types (like Prickly Pears). If a part is diseased or dead, cut it off with a sterile knife"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(description: "Repotting every 2–3 year"),
        MaintenanceCard(description: "Always wait one week after repotting before watering to let any damaged roots heal"),
        MaintenanceCard(title: "Pro-Tip", description: "Wrap the cactus in several layers of newspaper or use kitchen tongs to handle it so you don't get poked by spines!"),
      ]),
    ],

    "Succulent": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Helping the succulent adjust to its new environment without stress"),
        MaintenanceCard(title: "Succulent Way", description: "Many succulents (like Echeveria) can actually change color (stress coloring) when moved. Introduce them to sunlight gradually"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "Water the soil directly until it runs out of the drainage holes. Never water the leaves or the rosette center, as trapped water leads to rot"),
        MaintenanceCard(title: "Frequency", description: "Only water when the bottom leaves feel slightly soft or the soil is dry to the touch 2 inches deep"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(description: "Use a balanced, water-soluble fertilizer diluted to half-strength"),
        MaintenanceCard(title: "Timing", description: "Once a month during Spring and Summer. Stop during Winter when the plant rests"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(description: " Gently pull away these dried-up, crispy leaves. If left at the base, they can trap moisture and attract pests like mealybugs"),
        MaintenanceCard(description: "Don't wipe the dusty powder off the leaves! That’s Epicuticular Wax, which acts as the plant's natural sunscreen"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your succulent!"),
      ],
        tableData: {
          "Translucent/Mushy Base": "Overwatering. Stop watering & repot",
          "Wrinkled Body": "Thirsty. Give a deep soak",
          "Stretching": "Not enough light. Move to brighter sun",
          "White Cottony Tufts": "Mealybugs. Dab them with a cotton bud dipped in 70% rubbing alcohol",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(description: "Cut the top rosette off, let the stem callus (dry) for 3 days, and push it into new soil. A brand new plant will grow!"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(description: "Repot only when you see roots coming out of the bottom holes or if the plant has grown larger than the pot's diameter"),
        MaintenanceCard(title: "Soil Choice", description: "Always use a mix with Perlite or Pumice to ensure the roots can breathe"),
      ]),
    ],

    "Climbers": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Adjusting to indoor humidity and light levels"),
        MaintenanceCard(title: "Climbers Way", description: " Place them in a spot with bright, indirect light immediately. Do not put them in a dark corner or under a direct AC vent"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "They love consistency. Water when the top 1 inch of soil feels dry"),
        MaintenanceCard(title: "Pro-Tip", description: "If the leaves develop brown crispy edges, the air is too dry. If the leaves turn yellow and limp, the soil is too wet"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(description: "These are hungry plants because they grow fast"),
        MaintenanceCard(title: "Frequency", description: "Use a liquid foliage fertilizer once every 2 weeks during the growing season. This helps produce those large, iconic leaves"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "Cleaning", description: "Wipe them with a damp cloth every month"),
        MaintenanceCard(title: "Support", description: "Provide a moss pole or a trellis"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your climbers!"),
      ],
        tableData: {
          "Yellowing Bottom Leaves": "Overwatering. Check for root rot, let the soil dry out",
          "Small Leaves/Long Stems": "Low light. Move closer to a window",
          "Brown Crispy Tips": "Low humidity. Mist the leaves or use a pebble tray",
          "Roots Growing in Air": "Aerial roots. Normal! They are looking for moisture. Tuck them into the soil or moss pole",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(description: "Prune just above a node (the bump where a leaf meets the stem)"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(description: "Repotting every 12–18 months"),
        MaintenanceCard(title: "Aerial Check", description: "See roots circling the top of the soil or the plant stops growing despite being fed, it’s time for a bigger pot"),
      ]),
    ],

    "Drama Queen": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Handling the initial shock of a new environment"),
        MaintenanceCard(title: "Drama Queen Way", description: "Pick a spot and leave it there. They need a consistent temperature (avoid AC drafts or kitchen heat)"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "Keep soil moist just right, always moist like a wrung-out sponge, but never sitting in a pool of water"),
        MaintenanceCard(title: "The Faint", description: "A Peace Lily will literally collapse flat when thirsty. Water it, and it will resurrect in a few hours but don't do this too often"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(description: "Use a liquid fertilizer diluted to 1/4 strength"),
        MaintenanceCard(title: "Pro-Tip", description: "Always water the plant before fertilizing. Applying fertilizer to bone-dry soil can burn their delicate roots"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "Humidity", description: "These plants need 60%+ humidity. If you don't have a humidifier, use a pebble tray (a tray with stones and water that sits under the pot)"),
        MaintenanceCard(title: "Mist", description: "Mist the air around them, but don't let large droplets sit on the leaves of a Maidenhair Fern, as it can cause fungal spots"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your drama queen!"),
      ],
        tableData: {
          "Complete Collapse": "Dehydration. Deep soak immediately",
          "Crispy Brown Edges": "Low humidity/Tap water. Use filtered/rainwater; increase humidity",
          "Yellowing Leaves + Damp Soil": "Overwatering/Low Oxygen. Stop watering; check for root rot",
          "Leaves Curling Inward": "Too much light/heat. Move to a cooler, shadier spot",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(description: "This is sanitation. Snip off yellow or brown leaves at the very base of the stem"),
      ]),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(title: "Timing", description: "Repot only when they are truly root-bound"),
        MaintenanceCard(title: "The Trick", description: "When repotting, do not shake off the old soil or tease the roots. Just move the whole root ball into a slightly larger pot with fresh, peat-heavy soil"),
      ]),
    ],

    "Slow Grower": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Adjusting to the lowest energy levels of the house"),
        MaintenanceCard(title: "Slow Grower Way", description: "They don't mind a dark corner, but they still need some light to survive"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "The soil needs to dry out almost completely (top 2–3 inches) before you even think about the watering can"),
        MaintenanceCard(title: "Frequency", description: "In low light, this might be once every 3 to 4 weeks"),
        MaintenanceCard(title: "Pro-Tip", description: "If in doubt, don't water. A ZZ plant can survive a month of drought, but it won't survive a week of soggy feet"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(description: "They don't need much fuel because they aren't building new leaves quickly"),
        MaintenanceCard(title: "Frequency", description: "Fertilize only twice a year (once in Spring, once in Summer) at half-strength. In Winter, skip it entirely"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "Dusting", description: "they need every bit of sun they can get. Use a damp microfiber cloth to wipe the leaves clean every month"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your slow grower!"),
      ],
        tableData: {
          "Yellowing/Mushy Stems": "Overwatering. Danger! Stop watering immediately. Check for root rot",
          "Brown/Crispy Tips": "Extreme Dryness. Usually happens if ignored for 2+ months. Give a small drink",
          "Leaning/Growing Leggy": "Looking for light. Rotate the pot 90° every week so it grows straight",
          "No growth for 6 months": "Normal. Don't panic. They are Slow Growers for a reason!",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(description: "Rarely need to prune. Only remove leaves that have turned completely yellow or brown due to age. Use sterile shears and cut at the base"),
      ]),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(title: "Timing", description: "Repot every 3–5 year"),
        MaintenanceCard(title: "The Pot", description: "Always use a pot with excellent drainage, a terracotta pot"),
      ]),
    ],

    "Air Purifiers": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Transitioning to indoor air-scrubbing duty"),
        MaintenanceCard(title: "Air Purifier Way", description: "Don't move them from a high-oxygen nursery to a low-light indoor room can be a shock"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "Water when the top 50% of the soil is dry"),
        MaintenanceCard(title: "Frequency", description: "Usually every 2 weeks. Spider plants might need it weekly if the air is very dry"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(title: "Frequency", description: "Use a general-purpose liquid fertilizer once a month during Spring and Summer"),
        MaintenanceCard(title: "The Goal", description: "Fertilizer with a bit of Nitrogen"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "Vital Step", description: "Dust acts like a blindfold for these plants. If the leaves are dusty, they can't absorb toxins"),
        MaintenanceCard(title: "Wipe & Mist", description: "Wipe broad leaves (Snake Plant) with a damp clot"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your air purifiers!"),
      ],
        tableData: {
          "Brown Leaf Tips": "Fluoride in water/Low humidity. Use filtered water or let tap water sit out overnight",
          "Pale/Limp Leaves": "Too much water. Let the soil dry out completely before watering again",
          "Dropping Babies (Spider Plant)": "Stress/lack of light. Ensure it gets bright indirect light to support the pups",
          "Yellowing Inner Leaves": "Natural shedding. Normal if it's only 1 or 2 leaves; just snip them off",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(title: "Sanitation", description: "Snip off brown tips with sharp scissors"),
        MaintenanceCard(title: "Pro-Tip", description: "Remove any dead stems from the base to improve air circulation within the pot"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(title: "Timing", description: "Repot every 2 years"),
        MaintenanceCard(title: "The Pups", description: "The best time for propagation. You can separate the small baby plants and put them in their own pots"),
      ]),
    ],

    "Soft Herb": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Transitioning from the nursery/supermarket to a kitchen windowsill"),
        MaintenanceCard(title: "Herb Way", description: "Often wilt immediately because they are thirsty & cramped. Give them a deep drink and place them in bright, indirect light. Avoid the afternoon sun for the first 3 days"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "The soil should feel like a moist sponge at all times"),
        MaintenanceCard(title: "Frequency", description: "Usually every 1–2 days. If the pot feels light when you lift it, it’s thirsty!"),
        MaintenanceCard(title: "Pro-Tip", description: "Water at the base"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(title: "Frequency", description: "Use an organic liquid seaweed or fish emulsion fertilizer every 2 weeks"),
        MaintenanceCard(title: "Safety", description: "Only use organic fertilizers since you will be consuming these leaves!"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "Flowers = Enemy", description: "If you see a flower bud forming at the top, pinch it off immediately"),
        MaintenanceCard(title: "Cleaning", description: "Remove any yellowing leaves at the bottom to ensure air can circulate through the stems"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your soft herb!"),
      ],
        tableData: {
          "Sudden Wilting": "Extreme Thirst. Water immediately; they usually perk up in 30 minutes",
          "Yellowing leaves at Base": "Nutrient deficiency / Wet feet. Increase organic feed; ensure the pot has drainage",
          "Spotted/Blackened Leaves": "Fungal infection. Remove infected leaves; stop splashing water on foliage",
          "Tall/Skinny Stems": "Searching for light. Move to a sunnier window; herbs need 6+ hours of light",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(title: "Golden Rule", description: "Never harvest more than 1/3 of the plant at once"),
        MaintenanceCard(title: "Technique", description: "Prune just above a node (where two leaves grow out)"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(title: "Timing", description: "If you see roots circling the bottom or the plant wilts every single day, it’s root-bound"),
        MaintenanceCard(title: "The Fresh Start", description: "divide them during repotting"),
      ]),
    ],

    "Microgreen": [
      MaintenanceSection(panelNumber: 1, cards: [
        MaintenanceCard(title: "Concept", description: "Transitioning from the Blackout Phase to the Light Phase."),
        MaintenanceCard(title: "Microgreen Way", description: "Removing that lid and introducing them to light"),
        MaintenanceCard(title: "The Shock", description: " Do not put them in direct, scorching sun immediately. Let them sit in ambient room light for a few hours"),
      ]),

      MaintenanceSection(panelNumber: 2, cards: [
        MaintenanceCard(title: "Method", description: "Never water microgreens from the top"),
        MaintenanceCard(title: "Frequency", description: "Check twice a day.The grow medium should be moist like a sponge, but the stems must stay dry"),
      ]),

      MaintenanceSection(panelNumber: 3, cards: [
        MaintenanceCard(title: "The Rule", description: "Most microgreens do not need fertilizer"),
      ]),

      MaintenanceSection(panelNumber: 4, cards: [
        MaintenanceCard(title: "The Goal", description: "Prevention"),
        MaintenanceCard(title: "Action", description: "Use a small fan or keep them in a well-ventilated area"),
      ]),

      MaintenanceSection(panelNumber: 5, cards: [
        MaintenanceCard(title: "Red Flags", description: "Watch for these signs to save your microgreen!"),
      ],
        tableData: {
          "Falling Over": "Dehydration. Bottom-water immediately; they usually recover in 1 hour",
          "Yellow, Pale Leaves": "Not enough light. Move to a brighter window or closer to a grow light",
          "Patchy Mold Growth": "High humidity/Overcrowding. Increase airflow; remove the moldy patch carefully",
          "Smelly/Slimy Oil": "Stagnant water. Empty the bottom tray; let it breathe",
        },
      ),

      MaintenanceSection(panelNumber: 6, cards: [
        MaintenanceCard(title: "Timing", description: "Harvest when the first set of true leaves appears. Never wait too long"),
        MaintenanceCard(title: "The Cut", description: "Use sharp, clean scissors to snip the greens just above the soil line. Do not pull them out by the roots, as you'll get dirt in your food!"),
      ]),

      MaintenanceSection(panelNumber: 7, cards: [
        MaintenanceCard(title: "No Repotting", description: "Microgreens are never repotted"),
        MaintenanceCard(title: "The Rotation", description: "Start a new tray every 3 days"),
      ]),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final List<MaintenanceSection> currentSections =
        plantData[widget.plantName] ?? plantData["Cacti"]!;

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context, false),
        ),
        title: Text(
          "${widget.plantName}: Phase II",
          style: const TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif'),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            ...currentSections.map((section) => _buildMangaSection(section)).toList(),

            // --- THE UPDATED FINISH BUTTON ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 40.0),
              child: ElevatedButton(
                // ... inside your ElevatedButton onPressed ...
                onPressed: () async {
                  final user = FirebaseAuth.instance.currentUser;

                  if (user != null) {
                    try {
                      // 1. Update Phase Progress
                      // This is for the checklist/library view
                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid)
                          .collection('progress')
                          .doc(widget.plantName)
                          .set({
                        'p2_progress': 1.0,
                        'unlockedPhase': 3,
                        'lastCompleted': FieldValue.serverTimestamp(),
                      }, SetOptions(merge: true));

                      // 2. THE GROWTH BAR UPDATE
                      // CRITICAL: This doc(ID) must match the plant in your garden exactly.
                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid)
                          .collection('my_garden')
                          .doc(widget.plantName) // Ensure this is the same ID used in Phase 1
                          .update({
                        'progress': FieldValue.increment(0.35),
                      });

                      // 3. AWARD THE XP
                      // We 'await' this to make sure it finishes before we close the page
                      await MainPage.addXp(50);

                      debugPrint("Phase 2 Success: XP and Progress updated for ${widget.plantName}");

                    } catch (e) {
                      debugPrint("Database update failed: $e");
                      // Optional: Show a snackbar if it fails during testing
                    }
                  }

                  // 4. Close the page
                  if (mounted) {
                    Navigator.of(context).pop(true);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF23331D),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 5,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Finish Maintenance",
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(width: 10),
                    Icon(Icons.check_circle, color: Colors.greenAccent),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMangaSection(MaintenanceSection section) {
    String imageFileName = "${widget.plantName.toLowerCase()} phase 2 panel ${section.panelNumber}.png";

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/$imageFileName',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, size: 100),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (section.cards.isNotEmpty)
                    Expanded(child: _buildSingleCard(section.cards[0])),
                  if (section.cards.length >= 2) ...[
                    const SizedBox(width: 10),
                    Expanded(child: _buildSingleCard(section.cards[1])),
                  ],
                ],
              ),
              if (section.cards.length >= 3) ...[
                const SizedBox(height: 10),
                _buildSingleCard(section.cards[2], isFullWidth: true),
              ],
            ],
          ),
        ),

        if (section.tableData != null)
          _buildTroubleshootingTable(section.tableData!),

        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildTroubleshootingTable(Map<String, String> tableData) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 0),
      child: Table(
        border: TableBorder.all(color: Colors.black, width: 1.5),
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(1.2),
        },
        children: [
          const TableRow(
            decoration: BoxDecoration(color: Color(0xFF23331D)),
            children: [
              Padding(padding: EdgeInsets.all(10), child: Text("Symptom", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              Padding(padding: EdgeInsets.all(10), child: Text("Fix", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            ],
          ),
          ...tableData.entries.map((entry) => TableRow(
            children: [
              Padding(padding: const EdgeInsets.all(10), child: Text(entry.key, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
              Padding(padding: const EdgeInsets.all(10), child: Text(entry.value, style: const TextStyle(fontSize: 12))),
            ],
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildSingleCard(MaintenanceCard card, {bool isFullWidth = false}) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFD9E0C7),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
            color: card.title?.contains("Red Flags") == true ? Colors.red.withOpacity(0.5) : Colors.transparent,
            width: 1.5
        ),
      ),
      child: Column(
        children: [
          if (card.title != null && card.title!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (card.title!.contains("Red Flags"))
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: const Icon(Icons.priority_high, color: Colors.white, size: 12),
                    ),
                  Flexible(
                    child: Text(
                      card.title!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: card.title!.contains("Red Flags") ? Colors.red.shade900 : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Text(card.description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, height: 1.3)),
        ],
      ),
    );
  }
}