import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'main_page.dart';

class Phase3Page extends StatefulWidget {
  final String plantName;
  const Phase3Page({super.key, required this.plantName});

  @override
  State<Phase3Page> createState() => _Phase3PageState();
}

class _Phase3PageState extends State<Phase3Page> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;
  final int totalPanels = 3;

  // --- ANALYSIS DATA FOR EACH SLIDE ---
  // Use a 'get' here so it can access widget.plantName safely
  Map<int, Map<String, String>> get panelInfo {
    final Map<String, List<Map<String, String>>> fullDatabase = {
      "Cacti": [
        {"title": "The Spiky Suit of Armor", "desc": "The Gear: Use tongs or folded newspaper to protect your hands from spines. \n The Pot: Choose a pot with a large drainage hole."},
        {"title": "The Callus Clause", "desc": "Offsets (Pups): Most desert cacti grow clones on their sides. \n The Secret: Do not plant a fresh cutting immediately. If the wound is wet when it touches soil, it will rot. Wait for a callus (a dry scab) to form first."},
        {"title": "The Winter Fast", "desc": "From late November to February, stop watering completely."}
      ],
      "Succulent": [
        {"title": "The Gritty Migration", "desc": "The Signal: Repot when the plant is wider than the pot or roots are peeking out the bottom. \n The Mix: Use 50% potting soil and 50% grit (perlite or coarse sand)."},
        {"title": "The Solar Shield", "desc": "The Secret: Do not water the leaf until you see tiny roots appear. The leaf has enough water inside to feed the baby plant for weeks. \n Light: Keep your leaf babies in bright, indirect light—direct sun will cook them!"},
        {"title": "The Wrinkle Watch", "desc": "Winter Rule: Water once every 6–8 weeks, or not at all if the room is cold. \n The Sign: Only water in winter if the leaves look very wrinkled and thin. Otherwise, let the plant sleep!"}
      ],
      "Climbers": [
        {"title": "The Pole Position", "desc": "The Upgrade: Repot every 12–18 months. Always move the support pole with the plant to avoid breaking established roots. \n Aerial Roots: Don't cut them! Tuck them into the soil or toward the moss pole."},
        {"title": "NThe Stem's Blueprint", "desc": "The Node: This is the brain of the vine. Without a node, a leaf in water will stay alive but will never grow into a full plant. \n Water Propagation: Change the water once a week to keep it oxygen-rich for the new roots."},
        {"title": "The Solar Windows", "desc": "Dusting: Clean leaves once a month. Dust prevents photosynthesis and can hide tiny pests. \n Winter Growth: Growth will slow down in the off-season. Reduce watering and stop fertilizing until you see the first new leaf of Spring."}
      ],
      "Drama Queen": [
        {"title": "The Moisture Monopoly", "desc": "The Golden Rule: Never pull apart the roots. \n Pot Choice: Use plastic or glazed ceramic. Terracotta dries out too fast for me!"},
        {"title": "The Humidity Shield", "desc": "Division: This is the best way to propagate Calatheas and Peace Lilies. \n Aftercare: New divisions are extra sensitive. Keep them in a warm, high-humidity spot (like a prop-box or under a plastic dome) for the first two weeks."},
        {"title": "The Shiver Signal", "desc": " Leaf Curling: This is a defense mechanism against low humidity or heat stress. \n Seasonal Shift: In the Dry Season, you might need to mist the air (not the leaves!) several times a day or group your plants together to create a mini-jungle climate."}
      ],
      "Slow Grower": [
        {"title": "The Patient Pot", "desc": "The Signal: Only repot every 3–5 years. \n Pro-Tip: If the pot isn't bulging or cracking, I’m probably still happy where I am!"},
        {"title": "The Marathon method", "desc": "Patience is Key: Leaf cuttings can take 2–4 months to show results. \n Maintenance: Change the water every week to keep it fresh, but don't submerge the whole leaf—just the tip!"},
        {"title": "The Deep Sleep", "desc": "The Winter Rule: Water once every 2 months (or not at all) during the cold season. \n No Food: Never fertilize a slow grower in the winter; it can shock their resting system."}
      ],
      "Air Purifiers": [
        {"title": "The Thirsty Filter", "desc": "The Signal: Repot when water runs straight through the pot without soaking in, or if the plant wilts every 2 days. \n The Soil: Use a moisture-retaining mix. These plants love a comfy soil that stays damp but doesn't stay swampy."},
        {"title": "The Green Multiplication", "desc": "Spiderettes: For Spider Plants, wait until the baby has knobs on the bottom before snipping. \n Division: For Peace Lilies, gently pull the plant into two halves at the roots. Both halves will grow into full, lush plants!"},
        {"title": "The Light Migration", "desc": "The Winter Move: Move low-light plants 2–3 feet closer to a window during the darkest months of the year. \n Clean Air Hack: A dusty plant can't purify the air as well. Keep those filters (leaves) clean and shiny!"}
      ],
      "Soft Herb": [
        {"title": "The Compost Craving", "desc": "The Signal: If you see roots poking out the bottom or if the plant needs water every single day, it’s outgrown its home. \n The Soil: Use a high-quality potting mix with compost."},
        {"title": "The Pinch Point", "desc": "The Snip: Always cut just below a node (where the leaves grow). \n Water Care: Change the water every 2 days. Once roots are an inch long, transplant me into soil to start a brand new herb pot."},
        {"title": "The Heat Wave Hustle", "desc": "The Heat Check: Soft herbs hate extreme heat. If it’s too hot, move me to a shadier, cooler spot. \n Pinch to Save: Regularly pinching the top growth encourages the plant to grow bushier rather than tall and leggy."}
      ],
      "Microgreen": [
        {"title": "The Successional Snow", "desc": "The Cycle: Microgreens are a one-and-done crop. \n The Strategy: To have a constant supply, don't plant all your seeds at once. Spread your evolution across multiple small trays started at different times."},
        {"title": "The Root-Mat Recycler", "desc": "The Regrowers: Only certain microgreens (Peas, Wheatgrass) will regrow after cutting. \n The Nutrient Loop: Since microgreens use virgin soil, the leftover root-mats are perfect for composting to create super-soil for your other LeafLeap plants."},
        {"title": "The Ventilation Vault", "desc": "Expert analysis: Summer Survival: High heat and humidity cause microgreens to rot at the soil line. \n Airflow is Key: Always ensure your trays have ventilation. If the weather is very hot, move the trays to the coolest room in the house to prevent wilting."}
      ],
    };

    // Logic to pull the right text:
    // 1. Get the list for the current plant (Default to Cacti if not found)
    List<Map<String, String>> currentPlantList = fullDatabase[widget.plantName] ?? fullDatabase["Cacti"]!;

    // 2. Return the specific panel index (0, 1, or 2)
    return { 0: currentPlantList[_currentPage] };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D), // Matches Library background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context, false),
        ),
        title: Text("${widget.plantName}: Expert Analysis",
            style: const TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif')),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // --- 1. THE SLIDING PANELS (PageView) ---
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: PageView.builder(
              controller: _pageController,
              itemCount: totalPanels,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return _buildImageCard(index);
              },
            ),
          ),

          const SizedBox(height: 30),

          // --- 2. PROGRESS DOTS ---
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalPanels, (index) => _buildDot(index)),
          ),

          const SizedBox(height: 30),

          // --- 3. DYNAMIC INFO CARD ---
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              decoration: BoxDecoration(
                color: const Color(0xFF23331D),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text(
              panelInfo[0]!["title"]!,
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Serif')
              ),
                const SizedBox(height: 5),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Text(
                          panelInfo[0]!["desc"]!,
                          style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4)
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Center(
                    child: ElevatedButton(
                      // Inside Phase3Page "Finish Evaluation" button
                      // Inside your ElevatedButton onPressed in Phase3Page
                      onPressed: () async {
                        // 1. NAVIGATION LOGIC (Slides 1 and 2)
                        if (_currentPage < totalPanels - 1) {
                          _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut
                          );
                        }
                        // 2. COMPLETION LOGIC (Final Slide)
                        else {
                          final user = FirebaseAuth.instance.currentUser;

                          if (user != null) {
                            try {
                              // Mark Phase 3 complete for the user's learning path
                              await FirebaseFirestore.instance
                                  .collection('users')
                                  .doc(user.uid)
                                  .collection('progress')
                                  .doc(widget.plantName)
                                  .set({
                                'p3_progress': 1.0,
                                'lastCompleted': FieldValue.serverTimestamp(),
                              }, SetOptions(merge: true));

                              // CRITICAL: Update the specific plant in the garden
                              // Make sure widget.plantName matches your Firestore Doc ID exactly!
                              await FirebaseFirestore.instance
                                  .collection('users')
                                  .doc(user.uid)
                                  .collection('my_garden')
                                  .doc(widget.plantName)
                                  .update({
                                'progress': FieldValue.increment(0.35),
                              });

                              // 3. AWARD THE XP
                              // We MUST await this so the transaction finishes before navigation
                              await MainPage.addXp(50);

                              debugPrint("Phase 3 complete! XP added for ${widget.plantName}");

                            } catch (e) {
                              // If this prints "document not found", the plantName doesn't match Firestore
                              debugPrint("Phase 3 Database Error: $e");
                            }
                          }

                          // Finally, return to the library/home
                          if (mounted) {
                            Navigator.pop(context, true);
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA6B38D),
                        foregroundColor: const Color(0xFF23331D),
                        // --- SMALLER PADDING ---
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                        // --- SMALLER SHAPE ---
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 2,
                      ),
                      child: Text(
                        _currentPage < totalPanels - 1 ? "Next Slide" : "Finish Evaluation",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10, // Slightly smaller text to save space
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildImageCard(int index) {
    // Use the exact filename format from your folder
    String imagePath = 'assets/images/${widget.plantName.toLowerCase()} phase 3 panel ${index + 1}.png';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 5, vertical: _currentPage == index ? 0 : 20),
      child: AspectRatio(
        aspectRatio: 6 / 7, // <--- THIS FORCES THE 4:3 SHAPE
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF23331D), width: 2),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.fill, // Changed to contain so the whole 4:3 pic is visible
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    return Container(
      height: 8,
      // Remove 'const' from the margin below
      margin: EdgeInsets.only(right: 5),
      width: _currentPage == index ? 24 : 8,
      // Remove 'const' from the decoration below
      decoration: BoxDecoration(
        color: _currentPage == index ? const Color(0xFF23331D) : Colors.black26,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}