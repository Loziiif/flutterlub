import 'package:flutter/material.dart';

class DayNightAnimation extends StatefulWidget {
  const DayNightAnimation({super.key});

  @override
  State<DayNightAnimation> createState() => _DayNightAnimationState();
}

class _DayNightAnimationState extends State<DayNightAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  void toggleMode() {
    if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {

        bool isNight = _controller.value > 0.5;

        return Scaffold(

          /// 🔙 Back button
          appBar: AppBar(
            title: const Text("Day Night Animation"),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          body: GestureDetector(
            onTap: toggleMode,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isNight
                      ? [Colors.black, Colors.indigo]
                      : [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Stack(
                children: [

                  /// ⭐ Stars (night only)
                  ...List.generate(
                    30,
                    (index) => Positioned(
                      top: (index * 30) % 600,
                      left: (index * 50) % 350,
                      child: Opacity(
                        opacity: _controller.value,
                        child: const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 8,
                        ),
                      ),
                    ),
                  ),

                  /// ☁️ Clouds (day only)
                if (!isNight)
  ...List.generate(
    8,
    (index) => Positioned(
      top: 80 + (index * 40),
      left: (index * 60) % 300,
      child: Opacity(
        opacity: 1 - _controller.value,
        child: const Icon(
          Icons.cloud,
          size: 70,
          color: Colors.white,
        ),
      ),
    ),
  ),  
                    

                  /// ☀️ Sun
                 /// ☀️ Sun (rotate animation)
if (!isNight)
  Center(
    child: Transform.rotate(
      angle: _controller.value * 3.14, // 180° эргэнэ
      child: Transform.scale(
        scale: 1 + (_controller.value * 0.3),
        child: const Icon(
          Icons.wb_sunny,
          size: 120,
          color: Colors.yellow,
        ),
      ),
    ),
  ),

                  /// 🌙 Moon
                  if (isNight)
                    Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [

                          const Icon(
                            Icons.circle,
                            size: 120,
                            color: Color.fromARGB(161,161,156,156),
                          ),

                          Positioned(
                            left: 60 * (1 - _controller.value),
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(255, 206, 199, 177),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  /// Text
                  Positioned(
                    bottom: 80,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        isNight ? "Night Mode" : "Day Mode",
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  /// Instruction
                  const Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        "Tap to change mode",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}