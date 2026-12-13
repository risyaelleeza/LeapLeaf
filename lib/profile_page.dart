import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  final String nickname;
  final String username;
  final String profilePic;
  final int level;
  final double levelProgress;
  final List<String> collection;

  const ProfilePage({
    super.key,
    required this.nickname,
    required this.username,
    required this.profilePic,
    required this.level,
    required this.levelProgress,
    required this.collection,
  });

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
      builder: (context, userSnapshot) {
        String displayNickname = nickname;
        String displayUsername = username;
        String displayProfilePic = profilePic;

        if (userSnapshot.hasData && userSnapshot.data!.exists) {
          var userData = userSnapshot.data!.data() as Map<String, dynamic>;
          displayNickname = userData['nickname'] ?? userData['username'] ?? nickname;
          displayUsername = userData['username'] ?? username;
          displayProfilePic = userData['profilePic'] ?? profilePic;
        }

        return Scaffold(
          backgroundColor: const Color(0xFFA6B38D),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: IconButton(
                  icon: const Icon(Icons.settings, color: Color(0xFF23331D), size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SettingsPage(
                          nickname: displayNickname,
                          username: displayUsername,
                          profilePic: displayProfilePic,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // --- 1. PROFILE HEADER ---
                Center(
                  child: CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: const Color(0xFF23331D),
                      child: Icon(
                        displayProfilePic == "person" || displayProfilePic.isEmpty
                            ? Icons.person
                            : getProfileIcon(displayProfilePic),
                        size: 50,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  displayNickname,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D)),
                ),
                Text(
                  "@$displayUsername",
                  style: const TextStyle(fontSize: 16, color: Colors.black54, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 30),

                // --- 2. PROGRESS TRACK ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Level $level", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
                          Text("${(levelProgress * 100).toInt()}% to Level ${level + 1}",
                              style: const TextStyle(color: Colors.black54, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: levelProgress,
                        backgroundColor: Colors.white.withOpacity(0.3),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF23331D)),
                        borderRadius: BorderRadius.circular(10),
                        minHeight: 10,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // --- 3. STATS DASHBOARD ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: [
                      _buildStatCard(
                          "Total Plants",
                          Icons.eco,
                          FirebaseFirestore.instance.collection('users').doc(user?.uid).collection('my_garden').snapshots()
                      ),
                      _buildStatCard(
                          "Badges Earned",
                          Icons.emoji_events,
                          FirebaseFirestore.instance.collection('users').doc(user?.uid).collection('achievements').snapshots()
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // --- 4. DYNAMIC PLANT COLLECTION ---
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("My Plant Collection",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D))),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 110,
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(user?.uid)
                        .collection('my_garden')
                        .snapshots(),
                    builder: (context, snapshot) {
                      Set<String> uniqueTypes = {};
                      if (snapshot.hasData) {
                        for (var doc in snapshot.data!.docs) {
                          var data = doc.data() as Map<String, dynamic>;
                          if (data['type'] != null) uniqueTypes.add(data['type']);
                        }
                      }

                      if (uniqueTypes.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.only(left: 25, top: 10),
                          child: Text("No plants collected yet.", style: TextStyle(color: Colors.black45, fontStyle: FontStyle.italic)),
                        );
                      }

                      List<String> collectionList = uniqueTypes.toList();

                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 20),
                        itemCount: collectionList.length,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 110,
                            margin: const EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                              color: const Color(0xFF23331D),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.local_florist_outlined, color: Colors.greenAccent, size: 28),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                    collectionList[index],
                                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String label, IconData icon, Stream<QuerySnapshot> stream) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFD9E0C7),
          borderRadius: BorderRadius.circular(20),
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: stream,
          builder: (context, snapshot) {
            String count = snapshot.hasData ? snapshot.data!.docs.length.toString() : "0";
            return Column(
              children: [
                Icon(icon, color: const Color(0xFF23331D), size: 28),
                const SizedBox(height: 10),
                Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            );
          },
        ),
      ),
    );
  }
}

IconData getProfileIcon(String iconName) {
  switch (iconName) {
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