import 'package:flutter/material.dart';

class TweenAnimationPage extends StatefulWidget {
  const TweenAnimationPage({super.key});

  @override
  State<TweenAnimationPage> createState() => _TweenAnimationPageState();
}

class _TweenAnimationPageState extends State<TweenAnimationPage> {

  bool changeColor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TweenAnimationBuilder Demo"),
      ),

      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              changeColor = !changeColor;
            });
          },

          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(
              begin: Colors.blue,
              end: changeColor ? Colors.red : Colors.blue,
            ),
            duration: const Duration(seconds: 1),

            builder: (context, color, child) {
              return Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}