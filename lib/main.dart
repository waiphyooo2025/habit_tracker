// main.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'home_screen.dart';
import 'add_habit.dart';

// Helper functions from persistence lab for profile & action storage
Future<void> saveUserProfile(Map<String, dynamic> profile) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('userProfile', jsonEncode(profile));
}

Future? getUserProfile() async {
  final prefs = await SharedPreferences.getInstance();
  final profileString = prefs.getString('userProfile');
  return profileString != null
      ? Map<String, dynamic>.from(jsonDecode(profileString))
      : null;
}

Future<void> saveUserAction(String action) async {
  final prefs = await SharedPreferences.getInstance();
  final List<String> actions = prefs.getStringList('userActions') ?? [];
  actions.add(action);
  await prefs.setStringList('userActions', actions);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(HabitTrackerApp(initialRoute: isLoggedIn ? '/home' : '/login'));
}

class HabitTrackerApp extends StatelessWidget {
  final String initialRoute;

  const HabitTrackerApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habitt',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          primary: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      initialRoute: initialRoute,
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/add_habit': (context) => const AddHabitScreen(),
      },
    );
  }
}