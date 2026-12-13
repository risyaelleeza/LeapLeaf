import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'main_page.dart';
import 'quiz_repository.dart';

class SmartQuizPage extends StatefulWidget {
  final String plantType;
  final String plantName;
  final int stage;

  const SmartQuizPage({
    super.key,
    required this.plantType,
    required this.plantName,
    required this.stage,
  });

  @override
  State<SmartQuizPage> createState() => _SmartQuizPageState();
}

class _SmartQuizPageState extends State<SmartQuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isAnswering = false;
  int? _selectedOptionIndex;
  late List<Map<String, dynamic>> _questions;
  late int _xpReward; // Tracks dynamic reward value profile

  @override
  void initState() {
    super.initState();

    // --- NEW: DYNAMIC GATE EXP REWARD EVALUATOR ---
    _xpReward = 10; // Default Beginner Gate (Stage 3)
    if (widget.stage == 6) {
      _xpReward = 20; // Intermediate Gate (Stage 6)
    } else if (widget.stage == 9) {
      _xpReward = 30; // Advanced Gate (Stage 9)
    }

    // Fetch filtered tier questions directly from repository data layer
    List<Map<String, dynamic>> rawPool = QuizRepository.getQuestionsForStage(
        widget.plantType,
        widget.stage
    );

    // Shuffle and pick a selection for the evaluation event
    rawPool.shuffle();
    _questions = rawPool.take(3).toList(); // Pulls up to 3 fresh questions
  }

  void _answerQuestion(int selectedIndex) async {
    if (_isAnswering) return;

    setState(() {
      _isAnswering = true;
      _selectedOptionIndex = selectedIndex;
    });

    bool isCorrect = selectedIndex == _questions[_currentQuestionIndex]['answer'];
    if (isCorrect) _score++;

    await Future.delayed(const Duration(milliseconds: 1000));

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswering = false;
        _selectedOptionIndex = null;
      });
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    bool passed = _score == _questions.length;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFD9E0C7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: Text(
          passed ? "Evolution Success! 🌿" : "Growth Stunted 🥀",
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Color(0xFF23331D), fontFamily: 'Serif'),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
                passed ? Icons.stars_rounded : Icons.heart_broken_outlined,
                size: 60,
                color: const Color(0xFF23331D)
            ),
            const SizedBox(height: 15),
            Text("Score: $_score / ${_questions.length}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF23331D))),
            const SizedBox(height: 10),
            Text(
              passed
                  ? "Great job! ${widget.plantName} is growing to Stage ${widget.stage + 1}.\nYou earned +$_xpReward XP! ✨"
                  : "A perfect score is required to unlock evolution. Re-read the phases and try again!",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black87),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () async {
                if (passed) {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    final userRef = FirebaseFirestore.instance.collection('users').doc(user.uid);
                    final plantRef = FirebaseFirestore.instance
                        .collection('users').doc(user.uid)
                        .collection('my_garden').doc(widget.plantName);

                    // --- DECLARE STREAK IN AN OUTER SCOPERS VALUE PROFILE LAYER ---
                    int finalStreak = 0;

                    await FirebaseFirestore.instance.runTransaction((transaction) async {
                      DocumentSnapshot userSnap = await transaction.get(userRef);
                      int currentStreak = 0;

                      if (userSnap.exists) {
                        currentStreak = (userSnap.data() as Map<String, dynamic>?)?['quizStreak'] ?? 0;
                      }

                      currentStreak++; // Increment active perfect score streak
                      finalStreak = currentStreak; // Assign value to the outer variable loop

                      // Update user stats
                      transaction.update(userRef, {'quizStreak': currentStreak});

                      // Update plant stage progression fields inside transaction context safely
                      transaction.update(plantRef, {
                        'progress': 0.1,
                        'stage': widget.stage + 1,
                        'lastEvolved': FieldValue.serverTimestamp(),
                      });
                    });

                    // --- ACCESSIBLE ENGINE CHECKS USING THE ACCESSIBLE SYNTAX MATRIX ---
                    await MainPage.addXp(_xpReward);
                    MainPage.checkAchievements("quiz_master", value: _score);
                    MainPage.checkAchievements("unstoppable_scholar", value: finalStreak);
                  }
                } else {
                  // If they failed the perfect score, reset their quiz streak field back to zero!
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    await FirebaseFirestore.instance.collection('users').doc(user.uid).update({'quizStreak': 0});
                  }
                }

                if (mounted) {
                  Navigator.of(context).pop(); // Pops the success alert dialog modal
                  Navigator.of(context).pop(); // Pops the quiz screen view back to detail page!
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF23331D),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text(passed ? "Evolve!" : "Try Again", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Future<void> _evolvePlantLogic() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // ALLOCATES DYNAMIC XP REWARD TRACKS
    await MainPage.addXp(_xpReward);

    await FirebaseFirestore.instance
        .collection('users').doc(user.uid)
        .collection('my_garden').doc(widget.plantName)
        .update({
      'progress': 0.1,
      'stage': FieldValue.increment(1),
      'lastEvolved': FieldValue.serverTimestamp(),
    });
  }

  Color _getButtonColor(int index) {
    if (!_isAnswering) return Colors.white;
    if (index == _questions[_currentQuestionIndex]['answer']) return Colors.greenAccent;
    if (index == _selectedOptionIndex) return Colors.redAccent;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    var currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFA6B38D),
      appBar: AppBar(
        title: Text("${widget.plantType} Challenge"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF23331D)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF23331D)),
            ),
            const SizedBox(height: 40),
            Text(
              currentQ['question'],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF23331D)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: (currentQ['options'] as List).length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      child: ElevatedButton(
                        onPressed: () => _answerQuestion(index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _getButtonColor(index),
                          foregroundColor: const Color(0xFF23331D),
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 0,
                        ),
                        child: Text(
                          currentQ['options'][index],
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}