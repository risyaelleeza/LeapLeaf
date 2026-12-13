import 'package:flutter/material.dart';
import 'phase_library_page.dart';
import 'main_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SubPlantPage extends StatefulWidget {
  final String categoryTitle;

  const SubPlantPage({super.key, required this.categoryTitle});

  @override
  State<SubPlantPage> createState() => _SubPlantPageState();
}

class _SubPlantPageState extends State<SubPlantPage> {
  // 1. STATE VARIABLE
  late String selectedCategory;
  final List<String> categories = ["Desert", "Tropical", "Low Light", "Herb"];

  @override
  void initState() {
    super.initState();
    // Initialize with the title passed from the previous screen
    selectedCategory = widget.categoryTitle;
  }

  // --- YOUR PLANT DATABASE ---
  final Map<String, Map<String, List<String>>> plantData = {
    "Desert": {
      "Cacti": ["Golden Barrel", "Bunny Ear Cactus", "Oldman Cactus", "Fairy Castle", "Star Cactus"],
      "Succulent": ["Aloe Vera", "Echeveria", "Jade Plant", "Zebra Haworthia", "Panda Plant"],
    },
    "Tropical": {
      "Climbers": ["Money Plant", "Monstera Adansonii", "Heartleaf Philo", "English Ivy", "Betel Leaf"],
      "Drama Queen": ["Peace Lily", "Fittonia", "Calathea", "Croton", "Maidenhair Fern"],
    },
    "Low Light": {
      "Slow Grower": ["ZZ Plant", "Lucky Bamboo", "Rubber Plant", "Cast Iron Plant", "Sago Palm"],
      "Air Purifiers": ["Snake Plant", "Spider Plant", "Boston Fern", "Dragon Tree", "Areca Palm"],
    },
    "Herb": {
      "Soft Herb": ["Mint", "Sweet Basil", "Coriander", "Thai Basil", "Parsley"],
      "Microgreen": ["Pea Shoots", "Radish", "Sunflower Shoots", "Wheatgrass", "Red Amaranth"],
    },
  };

  @override
  Widget build(BuildContext context) {
    final subCategories = plantData[selectedCategory] ?? {};

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Navigator.pop(context),
                ),
                const Center(
                  child: Text(
                    'Library',
                    style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
                  ),
                ),
                const SizedBox(height: 25),

                // --- 2. UPDATED HEADER WITH DROPDOWN ---
                _buildDropdownHeader(),
                const SizedBox(height: 30),

                // Dynamically build sections (Cacti, Succulent, etc.)
                for (var entry in subCategories.entries) ...[
                  _buildSubCategorySection(context, entry.key, entry.value),
                  const SizedBox(height: 40),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget for Dropdown
  Widget _buildDropdownHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFC4C4C4),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCategory,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.black, size: 35),
          dropdownColor: const Color(0xFFC4C4C4),
          style: const TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
          onChanged: (String? newValue) {
            setState(() {
              selectedCategory = newValue!;
            });
          },
          items: categories.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSubCategorySection(BuildContext context, String title, List<String> plants) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Serif')),
        const SizedBox(height: 15),
        SizedBox(
          height: 170,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: plants.length,
            itemBuilder: (context, index) {
              return _buildPlantCard(plants[index]);
            },
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: ElevatedButton(
            onPressed: () async {
              final user = FirebaseAuth.instance.currentUser;
              final String safeTitle = title.trim(); // Cleans hidden whitespace anomalies

              // 1. PRE-INITIALIZE SAFETY SCHEMA VARIABLES
              if (user != null) {
                try {
                  final docRef = FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .collection('progress')
                      .doc(safeTitle);

                  final doc = await docRef.get();

                  // If document does not exist, initialize structural keys immediately
                  if (!doc.exists) {
                    await docRef.set({
                      'unlockedPhase': 1,
                      'p1_progress': 0.0,
                      'p2_progress': 0.0,
                      'p3_progress': 0.0,
                      'initializedAt': FieldValue.serverTimestamp(),
                    });

                    // Trigger non-blocking microtransaction award loop
                    try {
                      await MainPage.addXp(20);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("New Discovery! +20 XP Earned ✨"),
                            backgroundColor: Color(0xFF23331D),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    } catch (xpError) {
                      debugPrint("Background XP allocation paused: $xpError");
                    }
                  }
                } catch (firestoreError) {
                  debugPrint("Critical database preparation aborted: $firestoreError");
                }
              }

              // 2. ROUTE TO TARGET MODULE AFTER CORES CONFIRMED
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PhaseLibraryPage(plantName: safeTitle),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF23331D),
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: const Text("Let's Explore", style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ),
      ],
    );
  }

  Widget _buildPlantCard(String name) {
    // --- 📂 DYNAMIC ASSET FILE FORMATTER ENGINE ---
    // Converts e.g., "Aloe Vera" -> "icon aloe vera"
    String cleanName = name.toLowerCase().trim();
    String basePath = 'assets/images/icon $cleanName';

    // Handle file type exceptions based on your actual file directory structure
    String assetPath = '$basePath.jpg'; // Default extension type for most icons

    if (cleanName == 'peace lily' || cleanName == 'bunny ear cactus' || cleanName == 'radish') {
      assetPath = '$basePath.png';
    } else if (cleanName == 'heartleaf philo' || cleanName == 'parsley') {
      assetPath = '$basePath.jpeg';
    }

    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF4A6741),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 10),

          // --- UPGRADED ASSET AVATAR FRAME ---
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white24,
            child: ClipOval(
              child: Image.asset(
                assetPath,
                width: 62,
                height: 62,
                fit: BoxFit.cover,
                // Elegant fallback logic just in case an extension mismatches during testing
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.local_florist,
                  color: Colors.white70,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}