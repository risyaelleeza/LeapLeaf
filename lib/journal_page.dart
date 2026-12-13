import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  final user = FirebaseAuth.instance.currentUser;

  // --- SHOW DIALOG TO ADD OR EDIT JOURNAL ENTRY WITH PLANT NAME ---
  void _showJournalDialog({String? docId, String? currentCategory, String? currentPlantName, String? currentNote}) {
    final TextEditingController nameController = TextEditingController(text: currentPlantName);
    final TextEditingController noteController = TextEditingController(text: currentNote);
    String selectedCategory = currentCategory ?? "Cacti";

    final List<String> categories = [
      "Cacti", "Succulent", "Climbers", "Drama Queen",
      "Slow Grower", "Air Purifiers", "Soft Herb", "Microgreen"
    ];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFFD9E0C7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          title: Text(
            docId == null ? "New Journal Entry 📝" : "Edit Journal Entry ✏️",
            style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Serif', color: Color(0xFF23331D)),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. CATEGORY DROPDOWN
                const Text("Plant Group Category:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF23331D))),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(15)),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedCategory,
                      isExpanded: true,
                      dropdownColor: const Color(0xFFD9E0C7),
                      items: categories.map((String category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: docId != null ? null : (value) {
                        if (value != null) {
                          setDialogState(() => selectedCategory = value);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // 2. PLANT NAME SECTION (STRING TYPE)
                const Text("Plant Name:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF23331D))),
                const SizedBox(height: 5),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "e.g., Golden Barrel, Peace Lily...",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.5),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                ),
                const SizedBox(height: 15),

                // 3. NOTES LOG
                const Text("Notes / Maintenance log:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF23331D))),
                const SizedBox(height: 5),
                TextField(
                  controller: noteController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "How's your plant doing? (e.g., Watered, fertilized, repotted...)",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.black54)),
            ),
            ElevatedButton(
              onPressed: () async {
                if (noteController.text.trim().isEmpty || user == null) return;

                final journalCollection = FirebaseFirestore.instance
                    .collection('users')
                    .doc(user!.uid)
                    .collection('journal');

                if (docId == null) {
                  // CREATE WITH PLANT NAME
                  await journalCollection.add({
                    'category': selectedCategory,
                    'plantName': nameController.text.trim().isEmpty ? "My Plant" : nameController.text.trim(),
                    'note': noteController.text.trim(),
                    'timestamp': FieldValue.serverTimestamp(),
                  });
                } else {
                  // UPDATE WITH PLANT NAME
                  await journalCollection.doc(docId).update({
                    'plantName': nameController.text.trim().isEmpty ? "My Plant" : nameController.text.trim(),
                    'note': noteController.text.trim(),
                    'lastEdited': FieldValue.serverTimestamp(),
                  });
                }

                if (context.mounted) Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF23331D),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text(docId == null ? "Save" : "Update", style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // --- CONFIRM DELETION TRANSACTION SHEET ---
  void _deleteEntry(String docId) async {
    if (user == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFD9E0C7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Delete Entry? 🗑️", style: TextStyle(fontFamily: 'Serif', fontWeight: FontWeight.bold)),
        content: const Text("Are you sure you want to permanently remove this log from your plant journal? This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.black54)),
          ),
          ElevatedButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(user!.uid)
                  .collection('journal')
                  .doc(docId)
                  .delete();

              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade800),
            child: const Text("Delete", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
          'Plant Journal',
          style: TextStyle(color: Color(0xFF23331D), fontWeight: FontWeight.bold, fontFamily: 'Serif', fontSize: 22),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF23331D),
        onPressed: () => _showJournalDialog(),
        child: const Icon(Icons.edit_note, color: Colors.white, size: 28),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER CARD INFORMATION DISPLAY
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF23331D),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Keep Track of Your Progress",
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Recording your maintenance helps you master the phases faster.",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // DATABASE LOG ENTRIES STREAM
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(user?.uid)
                      .collection('journal')
                      .orderBy('timestamp', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text(
                          "Your journal is empty.\nTap the button below to log your progress! 📝",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black54, height: 1.4),
                        ),
                      );
                    }

                    return ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        var doc = snapshot.data!.docs[index];
                        String docId = doc.id;
                        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

                        String category = data['category'] ?? "Unknown Group";
                        String plantName = data['plantName'] ?? "My Plant";
                        String note = data['note'] ?? "";

                        String formattedDate = "Recent Log";
                        if (data['timestamp'] != null) {
                          DateTime dt = (data['timestamp'] as Timestamp).toDate();
                          formattedDate = DateFormat('dd MMMM yyyy').format(dt);
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 15),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      formattedDate,
                                      style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(height: 4),
                                    // --- SHOWING USER DESIGNATED PLANT NAME STRING PROMINENTLY ---
                                    Text(
                                      plantName,
                                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF23331D), fontFamily: 'Serif'),
                                    ),
                                    // Subtle fallback group subtext display
                                    Text(
                                      "Category: $category",
                                      style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.black54),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      note,
                                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),

                              // --- CONTEXTUAL ACTIONS DROPDOWN POPUP MENU ---
                              PopupMenuButton<String>(
                                icon: const Icon(Icons.more_vert, color: Color(0xFF23331D)),
                                color: const Color(0xFFD9E0C7),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                onSelected: (action) {
                                  if (action == 'edit') {
                                    // Fixed parameters to include newly initialized custom string fields
                                    _showJournalDialog(docId: docId, currentCategory: category, currentPlantName: plantName, currentNote: note);
                                  } else if (action == 'delete') {
                                    _deleteEntry(docId);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit_outlined, size: 18, color: Color(0xFF23331D)),
                                        SizedBox(width: 8),
                                        Text("Edit Log"),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete_sweep_outlined, size: 18, color: Colors.red.shade800),
                                        SizedBox(width: 8),
                                        Text("Delete", style: TextStyle(color: Colors.red.shade800, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}