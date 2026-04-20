import 'package:flutter/material.dart';

// --- ALL SCREEN IMPORTS ---
import 'screens/splash.dart'; // Ensure this contains the SplashScreen class
import 'screens/login.dart';
import 'screens/student_dashboard.dart';
import 'screens/request_support.dart';
import 'screens/earn_credits.dart';
import 'screens/adopt_a_dream.dart';
import 'screens/earn_gigs.dart';

void main() {
  runApp(const ServeXApp());
}

class ServeXApp extends StatelessWidget {
  const ServeXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ServeX',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF000000),
        fontFamily: 'Poppins',
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF72011C), // Wine Red
          secondary: Color(0xFFFF007F), // Magenta Hot
          surface: Color(0xFF0D0D0D), // Card Grey
          onPrimary: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 14,
            letterSpacing: 2,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const ServeXLoginScreen(),
        '/dashboard': (context) => const StudentDashboardScreen(),
        '/earn': (context) => const EarnGigsScreen(),
        '/request': (context) => const RequestSupportScreen(),
        '/adopt': (context) => const AdoptADreamScreen(),
        '/earn_credits': (context) => const EarnCreditsScreen(),
      },
    );
  }
}
