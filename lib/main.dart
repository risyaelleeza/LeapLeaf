import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart'; // 1. Import Messaging
import 'login_page.dart';
import 'main_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // 2. REQUEST NOTIFICATION PERMISSIONS ON STARTUP
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // This triggers the system pop-up (Allow notifications?)
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    debugPrint('User granted permission: ${settings.authorizationStatus}');

  } catch (e) {
    debugPrint("Firebase Initialization Error: $e");
  }

  runApp(const LeapLeafApp());
}

class LeapLeafApp extends StatelessWidget {
  const LeapLeafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Leap Leaf',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3E6B34),
        fontFamily: 'Serif', // Setting your default FYP font here
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF3E6B34)),
            ),
          );
        }

        // Auto-navigate based on login status
        if (snapshot.hasData) {
          return const MainPage();
        }

        return const LoginPage();
      },
    );
  }
}