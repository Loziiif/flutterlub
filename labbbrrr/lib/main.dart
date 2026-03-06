import 'package:flutter/material.dart';
import 'day_night_animation.dart';
import 'scroll_percent_page.dart';
import 'tween_animation_page.dart';
import 'animation_control_page.dart';
import 'tarot_page.dart'; // ✅ Hero page import

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Demo"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// Day Night Animation
            ElevatedButton(
              child: const Text("Day Night Animation"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DayNightAnimation(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// Scroll Percent Demo
            ElevatedButton(
              child: const Text("Scroll Percent Demo"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ScrollPercentPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// Tween Animation Demo
            ElevatedButton(
              child: const Text("Tween Animation Demo"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TweenAnimationPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// Animation Controller Demo
            ElevatedButton(
              child: const Text("Animation Controller Demo"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AnimationControlPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// ⭐ Hero Animation Demo
            ElevatedButton(
              child: const Text("Hero Animation Demo"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TarotPage(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}