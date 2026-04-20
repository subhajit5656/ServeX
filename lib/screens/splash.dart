import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool showLogo = false;

  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);

  @override
  void initState() {
    super.initState();

    // Step 1: Start the reveal after a short pause
    // We wait 800ms so the user first sees the dark gradient "booting"
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => showLogo = true);
    });

    // Step 2: Extended stay on Splash for a "Heavy" feel
    // Total wait is 5 seconds now for a slower transition
    Future.delayed(const Duration(milliseconds: 5000), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5B0F1A), // Deepest Wine
              Colors.black, // Pure Black
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // THE CINEMATIC LOGO REVEAL
              AnimatedScale(
                scale: showLogo ? 1.0 : 0.6, // Starts small, expands slowly
                duration:
                    const Duration(milliseconds: 2500), // SLOW: 2.5 seconds
                curve: Curves.easeOutQuint, // A smooth, premium-feeling curve
                child: AnimatedOpacity(
                  opacity: showLogo ? 1.0 : 0.0,
                  duration:
                      const Duration(milliseconds: 2000), // SLOW: 2 seconds
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Text(
                        'SERVE',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 6,
                        ),
                      ),
                      Text(
                        'X',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 62,
                          fontWeight: FontWeight.w900,
                          color: magentaHot,
                          shadows: [
                            Shadow(
                              color: magentaHot.withOpacity(0.4),
                              blurRadius: 25,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 80),

              // THE TACTICAL LOADER
              // We make this fade in even later for a "System Loaded" effect
              AnimatedOpacity(
                opacity: showLogo ? 0.3 : 0.0,
                duration: const Duration(seconds: 3),
                child: Column(
                  children: [
                    SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(
                        color: wineRed,
                        strokeWidth: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "ESTABLISHING ENCRYPTED CONNECTION",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 7,
                        letterSpacing: 3,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
