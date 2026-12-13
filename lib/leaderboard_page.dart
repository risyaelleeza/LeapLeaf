import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Top Gardeners",
            style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif')),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        // --- THE QUERY: Sort by XP descending ---
        stream: FirebaseFirestore.instance
            .collection('users')
            .orderBy('xp', descending: true)
            .limit(20) // Top 20 for performance
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No gardeners found yet."));
          }

          final users = snapshot.data!.docs;

          return Column(
            children: [
              // Top 3 Podium (Optional: Visual flair)
              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    var userData = users[index].data() as Map<String, dynamic>;
                    bool isMe = users[index].id == currentUser?.uid;

                    return _buildLeaderboardTile(
                      rank: index + 1,
                      name: userData['username'] ?? "Gardener",
                      xp: userData['xp'] ?? 0,
                      isMe: isMe,
                      profilePic: userData['profilePic'] ?? "",
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLeaderboardTile({
    required int rank,
    required String name,
    required int xp,
    required bool isMe,
    required String profilePic
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        // Highlight the current user in the list
        color: isMe ? const Color(0xFF23331D) : Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: isMe ? Border.all(color: Colors.greenAccent, width: 2) : null,
      ),
      child: Row(
        children: [
          // Rank Number
          Text("#$rank", style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isMe ? Colors.white : const Color(0xFF23331D)
          )),
          const SizedBox(width: 15),

          // Profile Picture
          CircleAvatar(
            backgroundColor: Colors.white,
            backgroundImage: profilePic.isNotEmpty ? NetworkImage(profilePic) : null,
            child: profilePic.isEmpty ? const Icon(Icons.person) : null,
          ),
          const SizedBox(width: 15),

          // Name
          Expanded(
            child: Text(name, style: TextStyle(
                fontSize: 16,
                fontWeight: isMe ? FontWeight.bold : FontWeight.normal,
                color: isMe ? Colors.white : Colors.black87
            )),
          ),

          // XP Score
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("$xp XP", style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isMe ? Colors.greenAccent : const Color(0xFF23331D)
              )),
              const Text("Total Points", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}