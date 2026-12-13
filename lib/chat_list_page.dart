import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'chat_room_page.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // Unique ID maker: merges UIDs alphabetically so both users share the exact same room reference
  String _getChatRoomId(String id1, String id2) {
    return id1.compareTo(id2) < 0 ? '${id1}_$id2' : '${id2}_$id1';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Gardener Community',
          style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif', fontSize: 26),
        ),
      ),
      body: Column(
        children: [
          // 1. GLOBAL SEARCH INPUT BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.trim().toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search community by username...',
                  border: InputBorder.none,
                  icon: const Icon(Icons.search, color: Color(0xFF23331D)),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, color: Color(0xFF23331D), size: 18),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = "";
                      });
                    },
                  )
                      : null,
                ),
              ),
            ),
          ),

          // 2. DYNAMIC VIEW SWITCHER (Active Inbox vs Global Search Results)
          Expanded(
            child: _searchQuery.isNotEmpty
                ? _buildGlobalSearchResults(currentUserId)
                : _buildActiveInbox(currentUserId),
          ),
        ],
      ),
    );
  }

  // --- VIEW A: ACTIVE INBOX (Only rooms that already exist and have chatted before) ---
  // --- UPDATED ACTIVE INBOX STREAM ---
  // --- UPDATED ACTIVE INBOX WITH AUTOMATIC COMMUNITY FALLBACK ---
  Widget _buildActiveInbox(String? currentUserId) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .where('users', arrayContains: currentUserId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
        }

        // --- FALLBACK GATING: IF NO EXISTING CHATS, SHOW ALL AVAILABLE COMMUNITY USERS ---
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('users').snapshots(),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
              }
              if (!userSnapshot.hasData || userSnapshot.data!.docs.isEmpty) {
                return const Center(child: Text("No community members found."));
              }

              // Filter out yourself from the list
              final allUsers = userSnapshot.data!.docs.where((doc) => doc.id != currentUserId).toList();

              if (allUsers.isEmpty) {
                return const Center(child: Text("No other community members found."));
              }

              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: allUsers.length,
                itemBuilder: (context, idx) {
                  var peerData = allUsers[idx].data() as Map<String, dynamic>;
                  String peerUid = allUsers[idx].id;
                  String peerName = peerData['username'] ?? "Active User";
                  String peerPic = peerData['profilePic'] ?? "";
                  String roomID = _getChatRoomId(currentUserId ?? "", peerUid);

                  // --- FIXED: ADDED STREAMBUILDER TO FETCH REAL METADATA ---
                  return StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance.collection('chats').doc(roomID).snapshots(),
                    builder: (context, chatRoomSnapshot) {
                      String dynamicSubtitle = "Tap to view conversation thread";
                      bool displayUnread = false;

                      if (chatRoomSnapshot.hasData && chatRoomSnapshot.data!.exists) {
                        var roomMeta = chatRoomSnapshot.data!.data() as Map<String, dynamic>;
                        dynamicSubtitle = roomMeta['lastMessage'] ?? "Tap to view conversation thread";

                        List<dynamic> unreadList = roomMeta['unreadBy'] ?? [];
                        displayUnread = unreadList.contains(currentUserId);
                      }

                      return _buildChatCard(
                        context: context,
                        peerName: peerName,
                        peerPic: peerPic,
                        subtitle: dynamicSubtitle,
                        isUnread: displayUnread,
                        roomID: roomID,
                      );
                    },
                  );
                },
              );
            },
          );
        }

        // --- NORMAL INBOX STATE: IF ACTIVE CHATS EXIST, SHOW ONLY THOSE ---
        final chatRooms = snapshot.data!.docs;
        chatRooms.sort((a, b) {
          var aData = a.data() as Map<String, dynamic>;
          var bData = b.data() as Map<String, dynamic>;
          var aTime = aData['lastUpdated'] as Timestamp?;
          var bTime = bData['lastUpdated'] as Timestamp?;
          if (aTime == null && bTime == null) return 0;
          if (aTime == null) return 1;
          if (bTime == null) return -1;
          return bTime.compareTo(aTime);
        });

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: chatRooms.length,
          itemBuilder: (context, index) {
            var roomData = chatRooms[index].data() as Map<String, dynamic>;
            String roomID = chatRooms[index].id;

            List<dynamic> roomUsers = roomData['users'] ?? [];
            String peerUid = roomUsers.firstWhere((id) => id != currentUserId, orElse: () => "");

            if (peerUid.isEmpty) return const SizedBox.shrink();

            return StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance.collection('users').doc(peerUid).snapshots(),
              builder: (context, userSnapshot) {
                if (!userSnapshot.hasData || !userSnapshot.data!.exists) return const SizedBox.shrink();

                var userData = userSnapshot.data!.data() as Map<String, dynamic>;
                String peerName = userData['username'] ?? "Active User";
                String peerPic = userData['profilePic'] ?? "";

                String lastMsg = roomData['lastMessage'] ?? "Tap to view conversation thread";
                List<dynamic> unreadByList = roomData['unreadBy'] ?? [];
                bool isUnread = unreadByList.contains(currentUserId);

                return _buildChatCard(
                  context: context,
                  peerName: peerName,
                  peerPic: peerPic,
                  subtitle: lastMsg,
                  isUnread: isUnread,
                  roomID: roomID,
                );
              },
            );
          },
        );
      },
    );
  }

  // --- VIEW B: GLOBAL SEARCH DIRECTORY (Finds any user who hasn't chatted yet) ---
  Widget _buildGlobalSearchResults(String? currentUserId) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No users found."));
        }

        // Filters: 1. Exclude self | 2. Username starts with or contains query string
        final matches = snapshot.data!.docs.where((doc) {
          if (doc.id == currentUserId) return false;
          String name = (doc.data() as Map<String, dynamic>)['username']?.toString().toLowerCase() ?? "";
          return name.contains(_searchQuery);
        }).toList();

        if (matches.isEmpty) {
          return const Center(
            child: Text("No users found matching that username.", style: TextStyle(color: Colors.black54)),
          );
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: matches.length,
          itemBuilder: (context, index) {
            var peerData = matches[index].data() as Map<String, dynamic>;
            String peerUid = matches[index].id;
            String peerName = peerData['username'] ?? "Active User";
            String peerPic = peerData['profilePic'] ?? "";

            String roomID = _getChatRoomId(currentUserId ?? "", peerUid);

            return _buildChatCard(
              context: context,
              peerName: peerName,
              peerPic: peerPic,
              subtitle: "Start a brand new conversation 🌿",
              isUnread: false,
              roomID: roomID,
            );
          },
        );
      },
    );
  }

  // --- UNIVERSAL PROFILE LAYOUT COMPONENT CARDS ---
  Widget _buildChatCard({
    required BuildContext context,
    required String peerName,
    required String peerPic,
    required String subtitle,
    required bool isUnread,
    required String roomID,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white.withOpacity(0.5),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: Colors.white70,
          backgroundImage: peerPic.isNotEmpty ? NetworkImage(peerPic) : null,
          child: peerPic.isEmpty ? const Icon(Icons.person, color: Colors.grey) : null,
        ),
        title: Text(
          peerName,
          style: TextStyle(
            fontWeight: isUnread ? FontWeight.w800 : FontWeight.bold,
            fontSize: 16,
            color: const Color(0xFF23331D),
          ),
        ),
        subtitle: Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: isUnread ? const Color(0xFF23331D) : Colors.black54,
            fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: isUnread
            ? const CircleAvatar(radius: 8, backgroundColor: Colors.redAccent)
            : const Icon(Icons.arrow_forward_ios, color: Color(0xFF23331D), size: 14),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatRoomPage(
                chatRoomId: roomID,
                peerNickname: peerName,
              ),
            ),
          );
        },
      ),
    );
  }
}