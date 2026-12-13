import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'profile_page.dart';
import 'smart_quiz_page.dart';
import 'leaderboard_page.dart';
import 'library_page.dart';
import 'achievement_page.dart';
import 'journal_page.dart';
import 'growth_animator.dart';
import 'garden_page.dart';
import 'chat_list_page.dart';
import 'quiz_dashboard_page.dart';
import 'plant_detail_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();

  // --- RESILIENT XP TRANSACTION LOGIC ---
  static Future<void> addXp(int amount) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final docRef = FirebaseFirestore.instance.collection('users').doc(user.uid);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot snapshot = await transaction.get(docRef);

      if (!snapshot.exists) return;

      final data = snapshot.data() as Map<String, dynamic>?;

      int currentXp = (data?['xp'] ?? 0).toInt();
      int currentLevel = (data?['level'] ?? 1).toInt();
      int xpRequired = (data?['xpRequired'] ?? 100).toInt();

      if (xpRequired <= 0) xpRequired = 100;

      int newXp = currentXp + amount;

      while (newXp >= xpRequired) {
        newXp -= xpRequired;
        currentLevel++;
        xpRequired = currentLevel * 100;

        // --- CHECK LEVEL MILESTONE ACHIEVEMENTS ---
        MainPage.checkAchievements("elite_gardener", value: currentLevel);
      }

      transaction.update(docRef, {
        'xp': newXp,
        'level': currentLevel,
        'xpRequired': xpRequired,
        'lastXpUpdate': FieldValue.serverTimestamp(),
      });

      print("Transaction Complete: New XP is $newXp, Level is $currentLevel");
    });
  }

  // --- MASTER ACHIEVEMENT VERIFICATION ENGINE (LIVE STREAK FRIENDLY) ---
  static Future<void> checkAchievements(String type, {int? value, String? plantGroup}) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final baseRef = FirebaseFirestore.instance.collection('users').doc(user.uid);
    final achievementDoc = baseRef.collection('achievements').doc(type);

    DocumentSnapshot achCheck = await achievementDoc.get();
    bool alreadyUnlocked = achCheck.exists && (achCheck.data() as Map<String, dynamic>?)?['unlocked'] == true;

    if (alreadyUnlocked && type != "unstoppable_scholar") {
      return;
    }

    bool shouldUnlock = false;
    String title = "";
    String description = "";
    int xpBonus = 0;

    if (type == "first_sprout" && value != null && value >= 2) {
      shouldUnlock = true;
      title = "First Sprout 🌱";
      description = "Successfully evolved your first plant to Stage 2!";
      xpBonus = 50;
    } else if (type == "elite_gardener" && value != null && value >= 5) {
      shouldUnlock = true;
      title = "Elite Gardener ⚡";
      description = "Reached profile level 5 through continuous learning!";
      xpBonus = 150;
    } else if (type == "quiz_master" && value != null && value == 3) {
      shouldUnlock = true;
      title = "Quiz Master 🏆";
      description = "Achieved a perfect score on an evolution gate challenge!";
      xpBonus = 100;
    } else if (type == "unstoppable_scholar" && value != null && value >= 3) {
      shouldUnlock = true;
      title = "Unstoppable Scholar 🔥";
      description = "You are currently on a live streak of $value perfect quizzes in a row!";
      xpBonus = 50;
    } else if (plantGroup != null) {
      final groupBadges = {
        "Cacti": {"id": "cactus_collector", "title": "Cacti Collector 🌵", "desc": "Adopted and cultivated a member of the Cactus family!"},
        "Succulent": {"id": "succulent_collector", "title": "Succulent Master 🍀", "desc": "Began cultivating a fleshy, water-retaining Succulent!"},
        "Slow Grower": {"id": "slow_grower_collector", "title": "Patient Observer ⏳", "desc": "Adopted a Slow Grower plant. Patience is a virtue!"},
        "Soft Herb": {"id": "soft_herb_collector", "title": "Herbalist Apprentice 🌿", "desc": "Began growing a useful, fragrant Soft Herb!"},
        "Microgreen": {"id": "microgreen_collector", "title": "Micro Farmer 🍃", "desc": "Successfully added a fast-growing Microgreen to your collection!"},
        "Climbers": {"id": "climbers_collector", "title": "Skyward Trainer 🧗", "desc": "Adopted a Climbing plant variety that loves to grow tall!"},
        "Drama Queen": {"id": "drama_queen_collector", "title": "The Drama Whisperer 🎭", "desc": "Dared to adopt a sensitive, expressive Drama Queen plant!"},
        "Air Purifiers": {"id": "low_light_collector", "title": "Fresh Air Advocate 💨", "desc": "Started growing a Low Light Air Purifier plant!"},
      };

      if (groupBadges.containsKey(plantGroup) && type == groupBadges[plantGroup]!["id"]) {
        shouldUnlock = true;
        title = groupBadges[plantGroup]!["title"]!;
        description = groupBadges[plantGroup]!["desc"]!;
        xpBonus = 75;
      }
    }

    if (shouldUnlock) {
      await achievementDoc.set({
        'title': title,
        'description': description,
        'unlocked': true,
        'unlockedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await addXp(xpBonus);
    }
  }
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  List<Widget> _getPages(String nickname, String username, String profilePic, int level, double progress) {
    return [
      HomeContent(nickname: nickname, profilePic: profilePic, userLevel: level, progress: progress),
      const LibraryPage(),
      const ChatListPage(),
      ProfilePage(
        nickname: nickname,
        username: username,
        profilePic: profilePic,
        level: level,
        levelProgress: progress,
        collection: const ["Cacti", "Succulent", "Herbs", "Tropical"],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFF23331D))),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
      builder: (context, snapshot) {
        String nickname = "Latte";
        String username = "user";
        String profilePic = "";
        int userLevel = 1;
        double levelProgress = 0.0;

        if (snapshot.hasData && snapshot.data!.exists) {
          var data = snapshot.data!.data() as Map<String, dynamic>;
          nickname = data['nickname'] ?? data['username'] ?? "Latte";
          username = data['username'] ?? "user";
          profilePic = data['profilePic'] ?? "";
          userLevel = data['level'] ?? 1;

          int currentXp = data['xp'] ?? 0;
          int requiredXp = data['xpRequired'] ?? 100;

          levelProgress = requiredXp > 0 ? (currentXp / requiredXp).clamp(0.0, 1.0) : 0.0;
        }

        return Scaffold(
          backgroundColor: const Color(0xFFA6B38D),
          body: IndexedStack(
            index: _selectedIndex,
            children: _getPages(nickname, username, profilePic, userLevel, levelProgress),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF23331D),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white54,
            onTap: (index) => setState(() => _selectedIndex = index),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.library_books), label: 'Library'),
              BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Social'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        );
      },
    );
  }
} // 👈 --- 🔄 FIXED: DISCARDED EXTRA BACKSLASH ARTIFACT AND SYNTAX FLUSHED CLEAN HERE ---

// --- HOME CONTENT ---
class HomeContent extends StatelessWidget {
  final String nickname;
  final String profilePic;
  final int userLevel;
  final double progress;

  const HomeContent({
    super.key,
    required this.nickname,
    required this.profilePic,
    required this.userLevel,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(
                child: Text('LeapLeaf',
                    style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D))),
              ),
              const SizedBox(height: 25),

              Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: const Color(0xFF23331D),
                    child: Icon(
                      profilePic == "person" || profilePic.isEmpty
                          ? Icons.person
                          : _getHomeIconData(profilePic),
                      size: 32,
                      color: Colors.greenAccent,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome, $nickname!', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
                        Text('Level $userLevel | Advanced Gardener', style: const TextStyle(fontSize: 14, color: Colors.black87)),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Colors.black12,
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF23331D)),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'My Garden',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D)),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const GardenPage()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                        child: Row(
                          children: const [
                            Text(
                              "View All ",
                              style: TextStyle(color: Color(0xFF23331D), fontSize: 13, fontWeight: FontWeight.bold),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Color(0xFF23331D),
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              _buildFirebaseGarden(user?.uid),

              const SizedBox(height: 30),
              const Text('Quick Actions', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D))),
              const SizedBox(height: 15),
              _buildActionGrid(context),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getHomeIconData(String name) {
    switch (name) {
      case 'eco': return Icons.eco;
      case 'local_florist': return Icons.local_florist;
      case 'yard': return Icons.yard;
      case 'nature': return Icons.nature;
      case 'nature_people': return Icons.nature_people;
      case 'grass': return Icons.grass;
      case 'emoji_nature': return Icons.emoji_nature;
      case 'water_drop': return Icons.water_drop;
      case 'agriculture': return Icons.agriculture;
      case 'forest': return Icons.forest;
      case 'face': return Icons.face;
      case 'psychology': return Icons.psychology;
      case 'workspace_premium': return Icons.workspace_premium;
      case 'face_retouching_natural': return Icons.face_retouching_natural;
      case 'supervised_user_circle': return Icons.supervised_user_circle;
      case 'pets': return Icons.pets;
      case 'pest_control_rodent': return Icons.pest_control_rodent;
      case 'volunteer_activism': return Icons.volunteer_activism;
      case 'theater_comedy': return Icons.theater_comedy;
      case 'support_agent': return Icons.support_agent;
      case 'auto_stories': return Icons.auto_stories;
      case 'military_tech': return Icons.military_tech;
      case 'star': return Icons.star;
      case 'wb_sunny': return Icons.wb_sunny;
      case 'flash_on': return Icons.flash_on;
      case 'spa': return Icons.spa;
      case 'badge': return Icons.badge;
      case 'celebration': return Icons.celebration;
      case 'trophy': return Icons.emoji_events;
      default: return Icons.person;
    }
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.4), borderRadius: BorderRadius.circular(20)),
      child: const TextField(
          decoration: InputDecoration(hintText: 'Search plants or lessons...', border: InputBorder.none, icon: Icon(Icons.search))),
    );
  }

  Widget _buildFirebaseGarden(String? uid) {
    return SizedBox(
      height: 230,
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(uid).collection('my_garden').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return _buildEmptyGardenState();
          }

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var plantMap = snapshot.data!.docs[index].data() as Map<String, dynamic>;
              int currentStage = plantMap['stage'] ?? 1;
              String type = plantMap['type'] ?? "Plant";
              String name = plantMap['name'] ?? "Unknown";

              // --- ⚡ INSTANT COLLECTION BADGE CHECK ENGINE ---
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (name.contains("Golden Barrel") || type.contains("Cacti") || type.contains("Cactus")) {
                  MainPage.checkAchievements("cactus_collector", plantGroup: "Cacti");
                }
                if (name.contains("Aloe Vera") || type.contains("Succulent")) {
                  MainPage.checkAchievements("succulent_collector", plantGroup: "Succulent");
                }
                if (name.contains("Monstera") || type.contains("Climbers")) {
                  MainPage.checkAchievements("climbers_collector", plantGroup: "Climbers");
                }
                if (currentStage >= 2) {
                  MainPage.checkAchievements("first_sprout", value: currentStage);
                }
              });

              return _buildGardenPlantCard(
                context,
                plantMap['name'] ?? "Unknown",
                plantMap['type'] ?? "Plant",
                (plantMap['progress'] ?? 0.0).toDouble(),
                currentStage,
                plantMap,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildGardenPlantCard(BuildContext context, String name, String type, double progress, int stage, Map<String, dynamic> plant) {
    bool isProgressMaxed = progress >= 1.0;
    bool isQuizRequiredGate = isProgressMaxed && (stage == 3 || stage == 6 || stage == 9);

    return GestureDetector(
      onTap: () {
        if (isQuizRequiredGate) {

          String resolvedCategory = type;

          if (name.contains("Golden Barrel") || name.contains("Bunny Ear") || name.contains("Oldman Cactus") || name.contains("Fairy Castle") || name.contains("Star Cactus") || type.toLowerCase().contains("cacti") || type.toLowerCase().contains("cactus")) {
            resolvedCategory = "Desert Cacti";
          } else if (name.contains("Aloe Vera") || name.contains("Echevereria") || name.contains("Jade Plant") || name.contains("Zebra Haworthia") || name.contains("Panda Plant") || type.toLowerCase().contains("succulent")) {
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

          // 🔒 Route straight to Quiz Gate Challenge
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
          // 📖 Regular detail view when no gate is present
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlantDetailPage(
                name: name,
                type: type,
                progress: progress,
                stage: stage,
              ),
            ),
          );
        }
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isQuizRequiredGate ? const Color(0xFF162213) : const Color(0xFF23331D),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 80,
              child: Opacity(
                opacity: isQuizRequiredGate ? 0.3 : 1.0,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.95, end: 1.05),
                  duration: const Duration(seconds: 2),
                  curve: Curves.easeInOutSine,
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: GrowthAnimator(
                    plantType: name,
                    targetStage: stage,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13), overflow: TextOverflow.ellipsis),
            const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyGardenState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(30)),
      child: const Center(child: Text("Your garden is empty. Add plants from the library!")),
    );
  }

  Widget _buildActionGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 2.5,
      children: [
        _buildActionTile(Icons.quiz_outlined, 'Phase Quiz', onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizDashboardPage()));
        }),
        _buildActionTile(Icons.emoji_events_outlined, 'Achievement', onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AchievementPage()));
        }),
        _buildActionTile(Icons.leaderboard_outlined, 'Leaderboard', onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LeaderboardPage()));
        }),
        _buildActionTile(Icons.book_outlined, 'Plant Journal', onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const JournalPage()));
        }),
      ],
    );
  }

  Widget _buildActionTile(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.6), borderRadius: BorderRadius.circular(15)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 20, color: const Color(0xFF23331D)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF23331D)))
        ]),
      ),
    );
  }
}