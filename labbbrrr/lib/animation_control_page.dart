import 'package:flutter/material.dart';
import 'dart:math';

class AnimationControlPage extends StatefulWidget {
  const AnimationControlPage({super.key});

  @override
  State<AnimationControlPage> createState() => _AnimationControlPageState();
}

class _AnimationControlPageState extends State<AnimationControlPage>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  int mode = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  void changeMode(int newMode) {
    setState(() {
      mode = newMode;

      if (mode == 0) {
        _controller.stop();
      } else {
        _controller.repeat();
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Animation Control"),
      ),

      body: Column(
        children: [

          /// Animation area
          Expanded(
            child: Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {

                  double rotate = 0;
                  double scale = 1;
                  double moveX = 0;
                  double moveY = 0;

                  /// Rotate
                  if (mode == 1) {
                    rotate = _controller.value * 2 * pi;
                  }

                  /// Grow
                  if (mode == 2) {
                    scale = 1 + _controller.value;
                  }

                  /// Move left right
                  if (mode == 3) {
                    moveX = sin(_controller.value * 2 * pi) * 120;
                  }

                  /// Fast spin
                  if (mode == 4) {
                    rotate = _controller.value * 8 * pi;
                  }

                  /// Pulse
                  if (mode == 5) {
                    scale = 0.8 + sin(_controller.value * 2 * pi) * 0.3;
                  }

                  /// Wave up down
                  if (mode == 6) {
                    moveY = sin(_controller.value * 2 * pi) * 80;
                  }

                  /// Dance (combo)
                  if (mode == 7) {
                    rotate = _controller.value * 4 * pi;
                    moveX = sin(_controller.value * 2 * pi) * 100;
                    scale = 0.8 + sin(_controller.value * 2 * pi) * 0.3;
                  }

                  return Transform.translate(
                    offset: Offset(moveX, moveY),
                    child: Transform.rotate(
                      angle: rotate,
                      child: Transform.scale(
                        scale: scale,
                        child: const Icon(
                          Icons.adb_sharp,
                          size: 120,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          /// Buttons
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [

              ElevatedButton(
                onPressed: () => changeMode(0),
                child: const Text("Stop"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(1),
                child: const Text("Rotate"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(2),
                child: const Text("Grow"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(3),
                child: const Text("Move"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(4),
                child: const Text("Spin"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(5),
                child: const Text("Pulse"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(6),
                child: const Text("Wave"),
              ),

              ElevatedButton(
                onPressed: () => changeMode(7),
                child: const Text("Dance"),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}