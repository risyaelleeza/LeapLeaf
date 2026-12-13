import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'sub_plant_page.dart';
import 'phase_library_page.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // --- 1. HEADER SECTION ---
                const Text(
                  'Library',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                    color: Color(0xFF23331D),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose your preferred plant type',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Serif',
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 40),

                // --- 2. CATEGORY BUTTONS ---
                _buildCategoryButton(context, 'Desert'),
                const SizedBox(height: 15),
                _buildCategoryButton(context, 'Tropical'),
                const SizedBox(height: 15),
                _buildCategoryButton(context, 'Low Light'),
                const SizedBox(height: 15),
                _buildCategoryButton(context, 'Herb'),

                const SizedBox(height: 50),

                // --- 3. DYNAMIC ONGOING SECTION (Now at the bottom) ---
                _buildOngoingSection(FirebaseAuth.instance.currentUser?.uid),

                const SizedBox(height: 40), // Extra space at bottom for scrolling
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- HELPER: ONGOING LESSONS CAROUSEL ---
  Widget _buildOngoingSection(String? uid) {
    if (uid == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Continue Learning",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            color: Color(0xFF23331D),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 150, // Height for the horizontal cards
          child: StreamBuilder<QuerySnapshot>(
            // We listen to all progress. You can add .where('p3_progress', isLessThan: 1.0)
            // once you have your index set up in Firebase.
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(uid)
                .collection('progress')
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    "No lessons in progress.",
                    style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black45),
                  ),
                );
              }

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  var doc = snapshot.data!.docs[index];
                  String plantName = doc.id;
                  Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

                  // Calculate average progress across 3 phases
                  double p1 = (data['p1_progress'] ?? 0.0).toDouble();
                  double p2 = (data['p2_progress'] ?? 0.0).toDouble();
                  double p3 = (data['p3_progress'] ?? 0.0).toDouble();
                  double avg = (p1 + p2 + p3) / 3;

                  return _buildChoiceCard(plantName, avg);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // --- HELPER: THE DYNAMIC CARD ---
  Widget _buildChoiceCard(String name, double progress) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PhaseLibraryPage(plantName: name)),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF23331D),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.play_circle_fill, color: Colors.greenAccent, size: 28),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                  minHeight: 6,
                ),
                const SizedBox(height: 8),
                Text(
                  "${(progress * 100).toInt()}% Explored",
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SubPlantPage(categoryTitle: title)),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: const Color(0xFFD9E0C7),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
                color: Color(0xFF23331D),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Color(0xFF23331D), size: 18),
          ],
        ),
      ),
    );
  }
}