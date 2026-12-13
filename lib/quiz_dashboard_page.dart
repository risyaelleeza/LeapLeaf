import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'smart_quiz_page.dart';

class QuizDashboardPage extends StatelessWidget {
  const QuizDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF23331D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Phase Evaluations',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // Query the user's garden for plants that are ready to grow (progress >= 1.0)
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .collection('my_garden')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF23331D)));
          }

          // Filter documents locally where progress is >= 1.0
          final readyPlants = snapshot.data?.docs.where((doc) {
            var data = doc.data() as Map<String, dynamic>;
            double progress = (data['progress'] ?? 0.0).toDouble();
            return progress >= 1.0;
          }).toList() ?? [];

          // --- EMPTY STATE: NO EVALUATIONS PENDING ---
          if (readyPlants.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_stories_outlined, size: 80, color: const Color(0xFF23331D).withOpacity(0.4)),
                    const SizedBox(height: 20),
                    const Text(
                      "Your Garden is Flourishing!",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF23331D), fontFamily: 'Serif'),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "You don't have any evaluations pending right now. Keep reviewing your plant lessons in the Library and tracking your updates to unlock the next phase changes!",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
                    ),
                  ],
                ),
              ),
            );
          }

          // --- ACTIVE STATE: LIST PENDING EVALUATIONS ---
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: const Color(0xFF23331D), borderRadius: BorderRadius.circular(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pending Exam Tickets: ${readyPlants.length}",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Achieve a perfect 100% score to trigger your plant's next evolutionary stage change.",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  physics: const BouncingScrollPhysics(),
                  itemCount: readyPlants.length,
                  itemBuilder: (context, index) {
                    var plantData = readyPlants[index].data() as Map<String, dynamic>;
                    String name = plantData['name'] ?? "Unknown Plant";
                    String type = plantData['type'] ?? "Plant";
                    int currentStage = plantData['stage'] ?? 1;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      color: const Color(0xFFD9E0C7),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: Colors.white.withOpacity(0.5), width: 1),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFF23331D),
                          child: Icon(Icons.assignment_outlined, color: Colors.greenAccent),
                        ),
                        title: Text(
                          name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF23331D)),
                        ),
                        subtitle: Text(
                          "Category: $type • Stage $currentStage Evaluation",
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SmartQuizPage(plantType: type, plantName: name, stage: currentStage),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF23331D),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Start", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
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
}