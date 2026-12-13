import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AchievementPage extends StatelessWidget {
  const AchievementPage({super.key});

  final List<Map<String, String>> staticBadges = const [
    {"id": "first_sprout", "title": "First Sprout 🌱", "desc": "Evolve any plant to Stage 2."},
    {"id": "quiz_master", "title": "Quiz Master 🏆", "desc": "Get a perfect score on any milestone quiz."},
    {"id": "unstoppable_scholar", "title": "Unstoppable Scholar 🔥", "desc": "Get 3 perfect quiz scores (3/3) in a row!"},
    {"id": "elite_gardener", "title": "Elite Gardener ⚡", "desc": "Reach User Profile Level 5."},
    {"id": "cactus_collector", "title": "Cacti Collector 🌵", "desc": "Adopt any species of Cactus."},
    {"id": "succulent_collector", "title": "Succulent Master 🍀", "desc": "Adopt any species of Succulent."},
    {"id": "slow_grower_collector", "title": "Patient Observer ⏳", "desc": "Adopt any Slow Grower plant variety."},
    {"id": "soft_herb_collector", "title": "Herbalist Apprentice 🌿", "desc": "Adopt any Soft Herb plant variety."},
    {"id": "microgreen_collector", "title": "Micro Farmer 🍃", "desc": "Adopt any fast-growing Microgreen species."},
    {"id": "climbers_collector", "title": "Skyward Trainer 🧗", "desc": "Adopt any Climbing plant variety."},
    {"id": "drama_queen_collector", "title": "The Drama Whisperer 🎭", "desc": "Adopt a hyper-sensitive Drama Queen plant!"},
    {"id": "low_light_collector", "title": "Fresh Air Advocate 💨", "desc": "Adopt any Air Purifier plant variety."},
  ];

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
          'My Achievements',
          style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif', fontSize: 22),
        ),
      ),
      body: SafeArea(
        // --- 1. OUTER STREAMBUILDER: LISTEN TO CORE PROFILE FIELDS (STREAK VALUES) ---
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
          builder: (context, userSnapshot) {
            int liveStreak = 0;
            if (userSnapshot.hasData && userSnapshot.data!.exists) {
              var userData = userSnapshot.data!.data() as Map<String, dynamic>?;
              liveStreak = userData?['quizStreak'] ?? 0;
            }

            // --- 2. INNER STREAMBUILDER: LISTEN TO UNLOCKED SUB-COLLECTION BADGES ---
            return StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(user?.uid)
                  .collection('achievements')
                  .snapshots(),
              builder: (context, snapshot) {
                Map<String, bool> unlockedMap = {};
                if (snapshot.hasData) {
                  for (var doc in snapshot.data!.docs) {
                    unlockedMap[doc.id] = doc['unlocked'] ?? false;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: staticBadges.length,
                    itemBuilder: (context, index) {
                      var badge = staticBadges[index];
                      bool isUnlocked = unlockedMap[badge['id']] ?? false;
                      bool isStreakBadge = badge['id'] == "unstoppable_scholar";

                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: isUnlocked ? const Color(0xFF23331D) : Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isUnlocked ? Colors.greenAccent.withOpacity(0.4) : Colors.black12,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isUnlocked ? Colors.white10 : Colors.black12,
                                shape: BoxShape.circle,
                              ),
                              child: Opacity(
                                opacity: isUnlocked ? 1.0 : 0.4,
                                child: Text(
                                  // Live dynamic check: Displays flame counter string if streak is running
                                  isStreakBadge && liveStreak > 0
                                      ? "🔥 $liveStreak"
                                      : badge['title']!.split(' ').last,
                                  style: TextStyle(
                                      fontSize: isStreakBadge && liveStreak > 0 ? 20 : 28,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isStreakBadge && liveStreak > 0
                                        ? "Active Quiz Streak! 🔥"
                                        : badge['title']!,
                                    style: TextStyle(
                                        color: isUnlocked ? Colors.white : const Color(0xFF23331D).withOpacity(0.7),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        fontFamily: 'Serif'
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    isStreakBadge && liveStreak > 0
                                        ? "Keep getting perfect scores to protect your streak score!"
                                        : badge['desc']!,
                                    style: TextStyle(
                                      color: isUnlocked ? Colors.white70 : Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              isUnlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
                              color: isUnlocked ? Colors.greenAccent : const Color(0xFF23331D).withOpacity(0.4),
                              size: 22,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}