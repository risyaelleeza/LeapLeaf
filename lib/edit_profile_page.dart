import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditProfilePage extends StatefulWidget {
  final String? currentNickname;
  final String? currentUsername;
  final String? currentProfilePic;
  final String? currentBio;

  const EditProfilePage({
    super.key,
    this.currentNickname,
    this.currentUsername,
    this.currentProfilePic,
    this.currentBio,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final user = FirebaseAuth.instance.currentUser;

  late TextEditingController nicknameController;
  late TextEditingController usernameController;
  late TextEditingController bioController;

  String? _selectedIconName;
  bool _isLoading = false;

  // --- 🌿 THE 30 SELECTABLE AVATAR ICONS ---
  final List<String> _availableIcons = [
    'eco', 'local_florist', 'yard', 'nature', 'nature_people',
    'grass', 'emoji_nature', 'water_drop', 'agriculture', 'forest',
    'face', 'psychology', 'workspace_premium', 'face_retouching_natural', 'supervised_user_circle',
    'pets', 'pest_control_rodent', 'volunteer_activism', 'theater_comedy', 'support_agent',
    'auto_stories', 'military_tech', 'star', 'wb_sunny', 'flash_on',
    'spa', 'badge', 'celebration', 'trophy', 'person'
  ];

  @override
  void initState() {
    super.initState();
    nicknameController = TextEditingController(text: widget.currentNickname ?? "");
    usernameController = TextEditingController(text: widget.currentUsername ?? "");
    bioController = TextEditingController(text: widget.currentBio ?? "Aspiring Plant Parent | Level 12");
    _selectedIconName = widget.currentProfilePic ?? "person";
    _loadExistingProfileData();
  }

  Future<void> _loadExistingProfileData() async {
    if (user == null) return;
    DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(user!.uid).get();
    if (doc.exists && doc.data() != null) {
      var data = doc.data() as Map<String, dynamic>;
      setState(() {
        if (widget.currentNickname == null) nicknameController.text = data['nickname'] ?? "";
        if (widget.currentUsername == null) usernameController.text = data['username'] ?? "";
        if (widget.currentBio == null) bioController.text = data['bio'] ?? "Aspiring Plant Parent | Level 12";
        if (widget.currentProfilePic == null) _selectedIconName = data['profilePic'] ?? "person";
      });
    }
  }

  void _showIconPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF23331D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select Profile Icon 🌿",
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: _availableIcons.length,
                  itemBuilder: (context, index) {
                    String iconName = _availableIcons[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIconName = iconName;
                        });
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _selectedIconName == iconName ? Colors.greenAccent : Colors.white12,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(
                          _getIconData(iconName),
                          color: _selectedIconName == iconName ? const Color(0xFF23331D) : Colors.white,
                          size: 28,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _saveProfileChanges() async {
    if (user == null) return;
    setState(() => _isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('users').doc(user!.uid).update({
        'nickname': nicknameController.text.trim(),
        'username': usernameController.text.trim(),
        'bio': bioController.text.trim(),
        'profilePic': _selectedIconName ?? "person",
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Profile updated successfully! ✨"),
            backgroundColor: Color(0xFF23331D),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      debugPrint("Database write failed: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Color(0xFF23331D), fontSize: 16, fontWeight: FontWeight.w500)),
            ),
            const Text("Edit Profile", style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif', fontSize: 22)),
            _isLoading
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF23331D)))
                : TextButton(
              onPressed: _saveProfileChanges,
              child: const Text("Done", style: TextStyle(color: Color(0xFF23331D), fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // --- 🔘 INTERACTIVE VECTOR ICON DISPLAY HUB ---
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _showIconPicker,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundColor: const Color(0xFF23331D),
                            child: Icon(
                              _getIconData(_selectedIconName ?? "person"),
                              size: 55,
                              color: Colors.greenAccent,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 4,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle),
                              child: const Icon(Icons.edit, color: Color(0xFF23331D), size: 18),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: _showIconPicker,
                      child: const Text("Tap to Choose Icon", style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              const Text("Nickname", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
              const SizedBox(height: 5),
              TextField(
                controller: nicknameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.3),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: const Color(0xFF23331D).withOpacity(0.5))),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF23331D), width: 2)),
                ),
              ),
              const SizedBox(height: 25),

              const Text("Username", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
              const SizedBox(height: 5),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.3),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: const Color(0xFF23331D).withOpacity(0.5))),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF23331D), width: 2)),
                ),
              ),
              const SizedBox(height: 25),

              const Text("Bio", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
              const SizedBox(height: 5),
              TextField(
                controller: bioController,
                maxLines: 2,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.3),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: const Color(0xFF23331D).withOpacity(0.5))),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF23331D), width: 2)),
                ),
              ),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconData(String name) {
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

  @override
  void dispose() {
    nicknameController.dispose();
    usernameController.dispose();
    bioController.dispose();
    super.dispose();
  }
}