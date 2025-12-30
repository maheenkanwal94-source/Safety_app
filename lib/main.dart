import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'splash_secreen.dart';
import 'login_secreen.dart';
import 'signup_secreen.dart';
import 'dashboard_secreen.dart';
import 'profile_secreen.dart';
import 'alerts_secreen.dart';
import 'sos_secreen.dart';
import 'incident_report_secreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp();

  //  Enable Firestore offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Community Safety',
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/alerts': (context) => const AlertsScreen(),
        '/sos': (context) => const SosScreen(),
        '/report': (context) => const IncidentReportScreen(),
      },
    );
  }
}
