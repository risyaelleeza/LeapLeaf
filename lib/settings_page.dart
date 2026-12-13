import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'edit_profile_page.dart';
import 'help_center_page.dart';
import 'about_page.dart';

class SettingsPage extends StatefulWidget {
  final String nickname;
  final String username;
  final String profilePic;

  const SettingsPage({
    super.key,
    required this.nickname,
    required this.username,
    required this.profilePic,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isNotificationEnabled = true;
  bool isWateringReminderOn = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // --- 1. LOAD SETTINGS FROM FIREBASE ---
  Future<void> _loadSettings() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists && doc.data() != null) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        setState(() {
          // Fallback to true if the field doesn't exist yet
          isNotificationEnabled = data['pushEnabled'] ?? true;
          isWateringReminderOn = data['remindersEnabled'] ?? true;
        });
      }
    }
  }

  // --- 2. UPDATE SETTINGS IN FIREBASE ---
  Future<void> _updateNotificationPref(String field, bool value) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          field: value,
        });
      } catch (e) {
        debugPrint("Error updating settings: $e");
      }
    }
  }

  // --- 3. THE RESET PROGRESS LOGIC ---
  Future<void> _resetEverything() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      WriteBatch batch = FirebaseFirestore.instance.batch();

      // 1. RESET USER STATS (XP & Level)
      DocumentReference userRef = FirebaseFirestore.instance.collection('users').doc(user.uid);
      batch.update(userRef, {
        'xp': 0,
        'level': 1,
        'xpRequired': 100,
      });

      // 2. CLEAR LEARNING PROGRESS (Phases)
      var progressDocs = await userRef.collection('progress').get();
      for (var doc in progressDocs.docs) {
        batch.delete(doc.reference); // Deleting docs is cleaner for a full reset
      }

      // 3. WIPE THE GARDEN (Remove all plants)
      var gardenDocs = await userRef.collection('my_garden').get();
      for (var doc in gardenDocs.docs) {
        batch.delete(doc.reference);
      }

      // Commit all changes at once
      await batch.commit();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("App Factory Reset Complete! Everything is fresh. 🌿"),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      debugPrint("Full Reset Failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D), // LeafLeap Green
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Settings",
          style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // --- 1. PROFILE SETTINGS ---
              _buildSectionHeader("Account"),
              _buildSettingTile(
                icon: Icons.person_outline,
                title: "Edit Profile",
                subtitle: "Change nickname, username, and bio",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfilePage(
                        currentNickname: widget.nickname,
                        currentUsername: widget.username,
                        currentProfilePic: widget.profilePic,
                      ),
                    ),
                  ).then((_) {
                    _loadSettings();
                  });
                },
              ),

              const SizedBox(height: 30),

              // --- 2. NOTIFICATION SETTINGS (SYNCED) ---
              _buildSectionHeader("Notifications"),
              _buildSwitchTile(
                icon: Icons.notifications_active_outlined,
                title: "Push Notifications",
                value: isNotificationEnabled,
                onChanged: (val) {
                  setState(() => isNotificationEnabled = val);
                  _updateNotificationPref('pushEnabled', val);
                },
              ),
              _buildSwitchTile(
                icon: Icons.water_drop_outlined,
                title: "Care Reminders",
                subtitle: "Get alerts for watering and feeding",
                value: isWateringReminderOn,
                onChanged: (val) {
                  setState(() => isWateringReminderOn = val);
                  _updateNotificationPref('remindersEnabled', val);
                },
              ),

              const SizedBox(height: 30),

              // --- 3. APP PREFERENCES (LEARNING PACE REMOVED) ---
              _buildSectionHeader("App Preferences"),
              _buildSettingTile(
                icon: Icons.storage_outlined,
                title: "Clear Learning Cache",
                subtitle: "Reset Phase 1 & 2 progress for a fresh start",
                onTap: () => _showResetDialog(context),
              ),

              const SizedBox(height: 30),

              // --- 4. SUPPORT ---
              _buildSectionHeader("Support"),
              _buildSettingTile(
                  icon: Icons.help_outline,
                  title: "Help Center",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HelpCenterPage()),
                    );
                  }
              ),
              _buildSettingTile(
                  icon: Icons.info_outline,
                  title: "About LeapLeaf v1.0",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AboutPage()),
                    );
                  }
              ),

              const SizedBox(height: 40),

              // --- 5. LOGOUT ---
              Center(
                child: TextButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  label: const Text(
                    "Logout Account",
                    style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // --- DIALOGS ---

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFD9E0C7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text("Are you sure you want to logout from LeapLeaf?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.black54)),
            ),
            ElevatedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Logout", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFD9E0C7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Factory Reset?", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
          content: const Text(
              "WARNING: This will delete ALL plants in your garden, reset your XP to 0, and lock all lessons. This action cannot be undone."
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _resetEverything(); // Trigger the total wipe
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text("RESET ALL", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // --- UI HELPERS ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF23331D)),
      ),
    );
  }

  Widget _buildSettingTile({required IconData icon, required String title, String? subtitle, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: const Color(0xFFD9E0C7), borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF23331D)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile({required IconData icon, required String title, String? subtitle, required bool value, required Function(bool) onChanged}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: const Color(0xFFD9E0C7), borderRadius: BorderRadius.circular(15)),
      child: SwitchListTile(
        secondary: Icon(icon, color: const Color(0xFF23331D)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
        value: value,
        activeColor: const Color(0xFF23331D),
        onChanged: onChanged,
      ),
    );
  }
}