import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'providers/project_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCT6gDEW4p8oI6WDtvPYHCMzVD_Zsm4qK8",
        authDomain: "skillrank-c0a3c.firebaseapp.com",
        databaseURL: "https://skillrank-c0a3c-default-rtdb.firebaseio.com",
        projectId: "skillrank-c0a3c",
        storageBucket: "skillrank-c0a3c.firebasestorage.app",
        messagingSenderId: "437507903041",
        appId: "1:437507903041:web:8995b59d8b12f2eba180c0",
        measurementId: "G-9GQXBYZ6NM",
      ),
    );
  } catch(e) {
    debugPrint("Firebase ya inicializado o error de opciones: $e");
  }
  
  runApp(const SkillRankApp());
}

class SkillRankApp extends StatelessWidget {
  const SkillRankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectProvider()),
      ],
      child: MaterialApp(
        title: 'SkillRank',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
