// lib/main.dart

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart'; // <-- flutterfire configure ile geldi
import 'screens/login_screen.dart';
import 'main_navigator.dart';
import 'package:water_tracker/theme/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // WEB dahil tüm platformlarda doğru options ile init:
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Water Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.iceBlue,
          background: AppColors.background,
          surface: AppColors.white,
          onPrimary: AppColors.white,
          onBackground: AppColors.navyBlue,
          onSurface: AppColors.navyBlue,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.navyBlue,
          titleTextStyle: TextStyle(
            color: AppColors.navyBlue,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(color: AppColors.navyBlue, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: AppColors.secondaryText, height: 1.5),
          bodySmall: TextStyle(color: AppColors.secondaryText),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.secondaryText,
          elevation: 5,
        ),
      ),
      home: const EntryGate(),
    );
  }
}

/// Firebase Auth durumunu dinler ve uygun ekrana yönlendirir.
class EntryGate extends StatelessWidget {
  const EntryGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // İlk bağlantı kurulurken basit bir splash/loader göstermek iyi olur
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user != null) {
          return const MainNavigator();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
