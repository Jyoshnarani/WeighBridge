import 'dart:async';

import 'package:flutter/material.dart';

import 'HomeScreen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  Timer? _timer;
  static const int _loadingDurationSeconds = 10; // Define loading duration

  @override
  void initState() {
    super.initState();
    // Start a timer for the specified duration, then navigate to the home screen
    _timer = Timer(const Duration(seconds: _loadingDurationSeconds), _navigateToHome);
  }

  void _navigateToHome() {
    // Ensure the widget is still mounted before attempting to navigate
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer to prevent memory leaks and unnecessary callbacks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weighbridge Operations'),
        backgroundColor: const Color(0xFF0D47A1), // Dark blue/indigo
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRi59JCzUinYxl2liQmqRTY87y2s5W7XC0FuQ&s', // Placeholder image URL for a truck
              fit: BoxFit.contain, // Adjust image to fit within the bounds while maintaining aspect ratio
              height: 200, // Example height
            ),
            const SizedBox(height: 32), // Spacing between image and indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D47A1)), // Match app bar color
            ),
            const SizedBox(height: 16),
            const Text(
              'Loading weighbridge data...',
              style: TextStyle(fontSize: 16, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const Text(
              'This may take a moment to load all necessary data.', // Changed text
              style: TextStyle(fontSize: 14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}